%%% @author Tony Rogvall <tony@rogvall.se>
%%% @copyright (C) 2026, Tony Rogvall
%%% @doc
%%%    ISA element definitions
%%% @end
%%% Created : 15 Apr 2026 by Tony Rogvall <tony@rogvall.se>

-ifndef(__ISA_HRL__).
-define(__ISA_HRL__, true).

-type bit_pattern() :: term().
-type type() :: term().
-type expr() :: term().
-type stmt() :: term().
-type opcode_stmt() :: term().
-type comment() :: undefined | string().

-type operator() :: '+'|'-'|'*'|'/'|'%'.

-record(op,
	{
	 line :: integer(),
	 op :: operator(),
	 args = [] :: [expr()]
	}).

-record(call,
	{
	 line :: integer(),
	 func :: expr(),
	 args = [] :: [expr()]
	}).

-record(id,
	{
	 line :: integer(),
	 name :: string() | atom()
	}).


%% unpacked string
-record(comment,
	{
	 line :: integer(),
	 comment :: comment()
	}).

%% isa description
-record(header,
	{
	 line :: integer(),
	 option :: string(),   %% machine, endian, ...
	 value  :: integer() | string(),
	 comment :: undefined | string()
	}).

%% isa override description
-record(set_header,
	{
	 line :: integer(),
	 option :: string(),   %% machine, endian, ...
	 value  :: integer() | string(),
	 comment :: undefined | string()
	}).

%% table entry
-record(entry,
	{
	 line :: integer(),
	 key  :: integer(),
	 value :: string() | number(),
	 expr  :: undefined | expr(),
	 comment :: undefined | string()
	}).

%% table defintion
-record(table,
	{
	 line :: integer(),
	 name :: string(),
	 entries = [] :: [#entry{} | #comment{}]
	}).

-record(extend_table,
	{
	 line :: integer(),
	 name :: string(),
	 entries = [] :: [#entry{} | #comment{}]
	}).

%% mode definition
-record(mode,
	{
	 line :: integer(),
	 name :: string(),
	 params = [] :: [string()],
	 pattern = [] :: [bit_pattern()],
	 body = [] :: [stmt()]
	}).

%% macro definition
-record(macro,
	{
	 line :: integer(),
	 name :: string(),
	 params :: [string()],
	 body :: [stmt()]
	}).

-record(override_macro,
	{
	 line :: integer(),
	 name :: string(),
	 params :: [string()],
	 body :: [stmt()]
	}).

-type prefix_stmt() :: term().

%% prefix def
-record(prefix,
	{
	 line :: integer(),
	 pattern :: [{integer(),integer()}],
	 body   :: [prefix_stmt()]
	}).

-record(pseudo,
	{
	 line :: integer(),
	 name   :: string(),
	 params = [] :: [{var,string()}],
	 constraint = [] :: [term()],
	 body = [] :: term()  %% single or multi
	}).

%% semantics defintion
-record(sem,
	{
	 line :: integer(),
	 body = [] :: [stmt()],
	 comment :: comment()
	}).

%% opcode definition
-record(opcode, 
	{
	 line :: integer(),
	 pattern :: [bit_pattern()],
	 constraint = [] :: [expr()],
	 body :: [opcode_stmt()]
	}).

-record(override_opcode,
	{
	 line :: integer(),
	 pattern :: [bit_pattern()],
	 body :: [opcode_stmt()]
	}).
	 

-record(alias,
	{
	 line :: integer(),
	 name :: string(),
	 value :: string()
	}).

-record(const,
	{
	 line :: integer(),
	 name :: string(),
	 expr :: expr()
	}).

-record(include,
	{
	 line :: integer(),
	 filename :: string()
	}).

%% CPU state definition
-record(cpu,
	{
	 line :: integer(),
	 name :: string(),
	 body = [] ::
	   [{reg, Line::integer(), string(), type()} |
	    {flags, Line::integer(), [string()]} |
	    #comment{}
	   ]
	}).

%% Operand specification - fully describes an instruction operand
%% Used for disassembly, assembly, and semantic analysis
-record(operand,
	{
	 line :: integer(),
	 %% Position in instruction: dst, src, src1, src2, or custom name
	 pos :: dst | src | src1 | src2 | atom(),
	 %% Data size: u8, s8, u16, s16, u32, s32, etc.
	 size :: atom(),
	 %% Operand kind: reg, mem, imm, addr, port, far, rel
	 kind :: reg | mem | imm | addr | port | far | rel | atom(),
	 %% Addressing mode (for complex CPUs like ARM, TMS9900):
	 %% direct      - Rx (register)
	 %% indirect    - [Rx] or *Rx (register indirect)
	 %% postinc     - [Rx]+ or *Rx+ (auto-increment)
	 %% predec      - -[Rx] (auto-decrement)
	 %% indexed     - [Rx + disp] or @ADDR(Rx)
	 %% symbolic    - @ADDR (direct memory)
	 %% immediate   - #value
	 mode :: direct | indirect | postinc | predec | indexed |
	         symbolic | immediate | undefined,
	 %% The value expression (register number, memory address, etc.)
	 value :: term(),
	 %% Optional: base register for indexed modes
	 base :: undefined | term(),
	 %% Optional: index register
	 index :: undefined | term(),
	 %% Optional: displacement
	 disp :: undefined | term(),
	 %% Optional: scale factor (for x86-32/64)
	 scale :: undefined | 1 | 2 | 4 | 8
	}).

%% Mode instance - when a mode is used multiple times in same opcode
%% modrm:a <<...>>, modrm:b <<...>> allows referencing a:operand, b:reg
-record(mode_instance,
	{
	 line :: integer(),
	 mode :: string(),       % mode name (modrm16, etc.)
	 instance :: atom(),     % instance name (a, b, etc.)
	 pattern :: [term()],    % bit pattern
	 exports :: [atom()]     % exported variables (operand, reg, etc.)
	}).

-endif.



