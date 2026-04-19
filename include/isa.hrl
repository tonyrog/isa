%%% @author Tony Rogvall <tony@rogvall.se>
%%% @copyright (C) 2026, Tony Rogvall
%%% @doc
%%%    ISA element definitions
%%% @end
%%% Created : 15 Apr 2026 by Tony Rogvall <tony@rogvall.se>

-ifndef(__ISA_HRL__).
-define(__ISA_HRL__, true).

-type bit_pattern() :: term().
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

-endif.



