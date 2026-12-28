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
	 body :: [stmt()],
	 function = false :: boolean()   %% one function in the simulator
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
	 pattern :: [bit_pattern()],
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

-type overlay() :: {overlay, Line::integer(), string(),
		    {High::term(), Low::term()}, [Modifier::string()]} |
		   #comment{}.

%% CPU state definition
-record(cpu,
	{
	 line :: integer(),
	 name :: string(),
	 body = [] ::
	   [{reg, Line::integer(), string(), type()} |
	    {reg, Line::integer(), string(), type(), [overlay()]} |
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

%% A loaded description, see isa:load/1
-record(isa,
	{
	 machine = "unknown" :: string(),
	 endian = little :: little | big,
	 wordsize = 8 :: integer(),
	 addrsize = 16 :: integer(),
	 regs = [] :: [{string(), Bits::integer()}],
	 %% names for some bits of a register: flags and x86 al, ah ..
	 overlays = #{} :: #{ string() => {Reg::string(), High::integer(),
					   Low::integer()} },
	 modes = #{} :: #{ string() => #mode{} },
	 macros = #{} :: #{ string() => #macro{} },
	 tables = #{} :: #{ string() => #{ integer() => term() } },
	 consts = #{} :: #{ string() => expr() },
	 aliases = [] :: [{Name::string(), Value::string()}],
	 options = #{} :: #{ string() => integer() | string() },
	 pseudos = [] :: [#pseudo{}],
	 %% with prefixes isa_flex_generate is used, see there
	 prefixes = [] :: [#prefix{}],
	 sizes = #{} :: #{ string() => integer() },  %% bits in a field, the most
	 zero_extend = [] :: [string()],          %% overlays
	 insns = [] :: [term()],                  %% #insn{}
	 skipped = [] :: [{Line::integer(), Reason::term()}]
	}).

%% What names in a mode or an opcode are. Fields in mode instance m have m. in
%% front of the name in #insn.bits. A field with a known value is a number
-record(scope,
	{
	 fields = #{} :: #{ string() => string() | integer() },
	 defs = #{} :: #{ string() => expr() },
	 modes = #{} :: #{ Instance::string() => #scope{} }
	}).

%% One way to write an instruction. An opcode is many when a mode has when
%% clauses, or when the name is from a table.
%% bits: {fixed,Value,Size,Opts} | {var,Name,Size,Opts} |
%%       {ext,Name,Mode,[Field | integer()]}    isa_flex_generate
-record(insn,
	{
	 line :: integer(),
	 name :: string(),
	 bits = [] :: [term()],
	 size = 0 :: integer(),                   %% number of bits
	 %% the operands in the term, in order
	 args = [] :: [{lit,string()} |
		       {tag,string(),[string()|{const,integer()}]}],
	 modes = [] :: [{Instance::string(), #mode{}}], %% body for this insn
	 scope = #scope{} :: #scope{},
	 stmts = [] :: [stmt()],                  %% operands and variables
	 guards = [] :: [iodata()],               %% Erlang code
	 derived = [],         %% [{Field,{sum,N,[{Field,Weight}]}}]
	 known = #{} :: #{ string() => integer() },
	 template = [] :: [term()],               %% isa_flex_generate
	 %% {text,S}: S when the bit is set
	 suffix = [] :: [{string() | integer(), {table|text,string()}}],
	 fmt :: undefined | string(),
	 bind = [] :: [{dst|src|src1|src2|target, expr()}],
	 cycles :: undefined | expr(),
	 sem :: undefined | [stmt()]
	}).

-endif.
