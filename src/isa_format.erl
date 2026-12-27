%%% @author Tony Rogvall <tony@rogvall.se>
%%% @copyright (C) 2026, Tony Rogvall
%%% @doc
%%%    Format isa file (version 1)
%%% @end
%%% Created : 15 Apr 2026 by Tony Rogvall <tony@rogvall.se>

-module(isa_format).

-export([file/1, file/2]).

-include("../include/isa.hrl").

-define(NL, $\n).
-define(NLNL, [$\n,$\n]).
-define(BL, $\s).
-define(COMMA, $,).

indent(I) ->
    lists:duplicate(I*2, ?BL).

file(Filename) ->
    {ok, Defs} = isa_parse:file(Filename),
    format(user, Defs).

file(Filename, OutputFilename) ->
    {ok, Defs} = isa_parse:file(Filename),
    {ok, Fd} = file:open(OutputFilename, [write, exclusive]),
    try format(Fd, Defs) of
	Res ->
	    Res
    after
	file:close(Fd)
    end.

format(Fd, Defs) ->
    lists:foreach(
      fun(Def) ->
	      io:put_chars(Fd, def(Def))
      end, Defs).


def({comment,_,Comment}) ->
    ["//",Comment,?NL];
def(#include{filename=Filename}) ->
    ["include ", io_lib:format("~tp", [Filename]), ?NL];
def({version,_,Vsn}) ->
    ["version = ", value(Vsn), $;, ?NL];
def({revision,_,Rev}) ->
    ["revision = ", $\", Rev, $\", $;, ?NL];
def({machine,_,Mach}) ->
    ["machine = ", value(Mach), $;, ?NL];
def({endian,_,Endian}) ->
    ["endian = ", value(Endian), $;, ?NL];
def({wordsize,_,Size}) ->
    ["wordsize = ", value(Size), $;, ?NL];
def({addrsize,_,Size}) ->
    ["addrsize = ", value(Size), $;, ?NL];
def({option,_,Name,V}) ->
    [Name," = ",io_lib:format("~p", [V]),$;,?NL];
def(#alias{name=Name,value=Value}) ->
    ["alias ", id(Name), ?BL, id(Value), $;, ?NL];
def(T=#table{}) ->
    table("table", T#table.name, T#table.entries);
def(T=#extend_table{}) ->
    table("extend table", T#extend_table.name, T#extend_table.entries);
def(O=#opcode{}) ->
    opcode("opcode", O#opcode.pattern, O#opcode.constraint,
	   O#opcode.body);
def(O=#override_opcode{}) ->
    opcode("override opcode", O#override_opcode.pattern, [],
	   O#override_opcode.body);
def(M=#macro{}) ->
    macro("macro", M#macro.name, M#macro.params, M#macro.body);
def(M=#override_macro{}) ->
    macro("override macro", M#override_macro.name,
	  M#override_macro.params, M#override_macro.body);
def(M=#mode{}) ->
    mode("mode", M#mode.name, M#mode.pattern, M#mode.params, M#mode.body);
def(P=#pseudo{}) ->
    pseudo("pseudo", P#pseudo.name, P#pseudo.params, 
	   P#pseudo.constraint,
	   P#pseudo.body);
def(#prefix{pattern=[{N,8}], body=Body}) ->
    ["prefix ", num(N), " {", ?NL,
     prefix_body(Body),
     "}", ?NLNL];
def(#const{ name=Name, expr=Expr }) ->
    ["const ", id(Name), " = ", expr(Expr), $;, ?NL];
def(#cpu{ name=Name, body=Body}) ->
    ["cpu ", id(Name), ?BL, ${, ?NL,
     cpu_body(Body),
     $},?NL].

cpu_body([{comment,_,Comment}|Ds]) ->
    [comment("  ", Comment, "\n") | cpu_body(Ds)];
cpu_body([D, {comment,_,Comment}|Ds]) ->
    [cpu_stmt(D), comment("  ",Comment,"\n") | cpu_body(Ds)];
cpu_body([D|Ds]) ->
    [ [cpu_stmt(D),?NL] | cpu_body(Ds)];
cpu_body([]) ->
    [].

cpu_stmt({reg, _Line, Name, Type}) ->
    [indent(1), type(Type),?BL,"reg",?BL,id(Name),$;];
cpu_stmt({reg, _Line, Name, Type, Overlays}) ->
    [indent(1), "reg ",id(Name)," : ",type(Type)," {",?NL,
     [overlay(O) || O <- Overlays], indent(1), $}];
cpu_stmt({regs, _Line, Names, Type}) ->
    [indent(1), type(Type)," reg ",lists:join(", ",[id(N) || N <- Names]),$;];
cpu_stmt({flags, _Line, Flags}) ->
    [indent(1), "flag",?BL,cpu_flags(Flags),$;].

overlay({comment,_,Comment}) ->
    [indent(2), comment("", Comment, "\n")];
overlay({overlay,_,Name,{Hi,Lo},Mods}) ->
    [indent(2), id(Name), " : ",
     if Hi =:= Lo -> num(Hi); true -> [num(Hi),"..",num(Lo)] end,
     [[" [",id(M),"]"] || M <- Mods], $;, ?NL].

cpu_flags(Fs) ->
    lists:join(",", [id(F) || F <- Fs]).

type({signed,8}) -> "s8";
type({signed,16}) -> "s16";
type({signed,32}) -> "s32";
type({signed,64}) -> "s64";
type({signed,{num,N,_,_}}) -> "signed:"++integer_to_list(N);
type({unsigned,8}) -> "u8";
type({unsigned,16}) -> "u16";
type({unsigned,32}) -> "u32";
type({unsigned,64}) -> "u64";
type({unsigned,{num,N,_,_}}) -> "unsigned:"++integer_to_list(N).

prefix_body([{Id,Expr}|Parts]) ->
    [ ["  ", id(Id), " = ", expr(Expr), ";", ?NL] |
      prefix_body(Parts)];
prefix_body([{comment, _, Comment}|Parts]) ->
    [ comment("  ", Comment, "\n") |
      prefix_body(Parts) ];
prefix_body([]) ->
    [].

table(Type, Name, Entries) ->
    [Type, ?BL, Name, " {", ?NL,
     [ ["  ", entry(Ent)] || Ent <- Entries],
     "}", ?NLNL].

entry({comment,_,Comment}) ->
    comment("", Comment, "\n");
entry(E) ->
    [ num(E#entry.key), ?BL,
      id_or_num(E#entry.value),
      expr(E#entry.expr),
      ",", comment("  ", E#entry.comment, ""), ?NL].

macro(Type, Name, Params, Body) ->
    [Type, ?BL, id(Name), $(, params(Params), $), ?BL, ${, ?NL,
     [[stmt(Stmt,1),?NL] || Stmt <- Body],
     $}, ?NLNL].

mode(Type, Name, Pattern, _Params, Body) ->
    [Type, ?BL, id(Name), ?BL, "<<", mode_pattern(Pattern), ">>", ?BL, ${, ?NL,
     mode_body(Body),
     $}, ?NLNL].

mode_pattern([]) ->
    [];
mode_pattern([{Var, Size, Opts}]) when is_list(Var) ->
    [id(Var), $:, num(Size), mode_opts(Opts)];
mode_pattern([{Var, Size, Opts} | Rest]) when is_list(Var) ->
    [id(Var), $:, num(Size), mode_opts(Opts), ", " | mode_pattern(Rest)].

mode_opts([]) -> "";
mode_opts(Opts) ->
    ["/", lists:join("-", [atom_to_list(O) || O <- Opts])].

mode_body([]) ->
    [];
mode_body([{comment, _, Comment} | Rest]) ->
    [comment("  ", Comment, "\n") | mode_body(Rest)];
mode_body([{empty, _} | Rest]) ->
    %% Skip empty statements
    mode_body(Rest);
mode_body([{fmt, Fmt} | Rest]) ->
    [indent(1), "fmt = \"", Fmt, "\";", ?NL | mode_body(Rest)];
mode_body([{operand, reg, {id, Name}} | Rest]) ->
    [indent(1), "reg", ?BL, id(Name), $;, ?NL | mode_body(Rest)];
mode_body([{operand, Kind, Type, Expr} | Rest]) ->
    [indent(1), type(Type), ?BL, atom_to_list(Kind), ?BL,
     operand_expr(Expr), $;, ?NL | mode_body(Rest)];
mode_body([{operand, Kind, Type, Expr, {id, Extra}} | Rest]) ->
    [indent(1), type(Type), ?BL, atom_to_list(Kind), ?BL,
     operand_expr(Expr), $,, id(Extra), $;, ?NL | mode_body(Rest)];
mode_body([Stmt | Rest]) ->
    [stmt(Stmt, 1), ?NL | mode_body(Rest)].

operand_expr({id, Name}) ->
    id(Name);
operand_expr({ind, Components}) when is_list(Components) ->
    [$[, lists:join(",", [operand_expr(C) || C <- Components]), $]];
operand_expr({ind, Base}) ->
    [$[, operand_expr(Base), $]];
operand_expr(Expr) ->
    expr(Expr).

pseudo(Type, Name, Params, Constraint, Body) ->
    [Type, ?BL, id(Name)," ",pseudo_params(Params),?BL,${, ?NL,
     constraint(Constraint),
     pseudo_body(Body),
     $}, ?NLNL].

pseudo_params(Params) ->
    lists:join(",", [id(P) || {var,P} <- Params]).

pseudo_body({expand_single, Name, Exprs}) ->
    ["  ","expand ", id(Name), " ", exprs(Exprs), ?NL ];
pseudo_body({expand_multi, PseudoList}) ->
    ["  ","expand ", ${, ?NL,
     [["    ",id(Name), " ", exprs(Exprs), $;, ?NL] ||
	 {Name,Exprs} <- PseudoList ],
     "  ", $},?NL].

opcode(Type, Pattern, Constraint, Body) ->
    [Type, ?BL, "<<", opcode_pattern(Pattern), ">>", " {", ?NL,
     constraint(Constraint),
     opcode_body(Body),
     "}", ?NLNL].

opcode_pattern([]) ->
    [];
opcode_pattern([F]) ->
    bit_field(F);
opcode_pattern([F|Fs]) ->
    [bit_field(F), ", ", opcode_pattern(Fs)].

%% v1 bit field format: value:size or var:size/opts or mode_name
bit_field({{num,_,_,_}=N, {num,_,_,_}=Size, Opts}) ->
    [num(N), ":", num(Size), bit_opts(Opts)];
bit_field({Var, {num,_,_,_}=Size, Opts}) when is_list(Var) ->
    [id(Var), ":", num(Size), bit_opts(Opts)];
bit_field({mode, ModeName}) ->
    id(ModeName);
%% Legacy v0 formats (keep for compatibility)
bit_field({const,N,Size,Opts}) ->
    [num(N), ":", num(Size), bit_opts(Opts)];
bit_field({field,Id,Size,Opts}) ->
    [id(Id), ":", num(Size), bit_opts(Opts)].
    
bit_opts([]) -> "";
bit_opts(Opts) ->
    string:join([bit_opt(Opt) || Opt <- Opts], "-").

bit_opt(signed) -> "signed";
bit_opt(unsigned) -> "unsigned";
bit_opt(little) -> "little";
bit_opt(big) ->"big";
bit_opt(Id) -> id(Id).

constraint([]) ->
    "";
constraint(Expr) ->
    ["where ", expr(Expr), ?NL].

opcode_body(StmtList) ->
    [opcode_stmt_line(Stmt, 1) || Stmt <- StmtList].

%% sem blocks don't need trailing semicolon
opcode_stmt_line(Stmt = #sem{}, I) ->
    [opcode_stmt(Stmt, I), ?NL];
opcode_stmt_line({comment,_,Comment}, I) ->
    [indent(I), comment("", Comment, "\n")];
opcode_stmt_line(Stmt, I) ->
    [opcode_stmt(Stmt, I), $;, ?NL].

opcode_stmt({name, _Line, {lookup, Table, {var, Index}}},I) ->
    [indent(I), "name", ?BL, id(Table), $[, id(Index), $]];
opcode_stmt({name, _Line, Name},I) ->
    [indent(I),"name", ?BL, id(Name)];

opcode_stmt({property,_Line,Id,Expr},I) ->
    [indent(I),id(Id), " = ", expr(Expr)];

opcode_stmt({suffix,_Line,{var,Var}},I) ->
    [indent(I), "suffix", ?BL, id(Var)];
opcode_stmt({suffix,_Line,{lookup,{var,Id},{var,Var}}},I) ->
    [indent(I), "suffix", ?BL, id(Id), $[, id(Var), $]];
opcode_stmt({suffix, _Line, Suffix, {var,Var}},I) ->
    [indent(I), "suffix", $., id(Suffix), ?BL, id(Var)];
opcode_stmt({suffix, _Line, Suffix, {lookup,{var, Var},{expr,Index}}},I) ->
    [indent(I), "suffix", $., id(Suffix), ?BL, id(Var),
     $[, expr(Index), $]];

opcode_stmt({operand, reg, {id, Id}},I) ->
    [indent(I), "reg", ?BL, id(Id)];
opcode_stmt({operand, Kind, Type, Expr},I) ->
    [indent(I), type(Type), ?BL, atom_to_list(Kind), ?BL, operand_expr(Expr)];
opcode_stmt({operand, Kind, Type, Expr, Extra},I) ->
    [indent(I), type(Type), ?BL, atom_to_list(Kind), ?BL,
     operand_expr(Expr), $,, id(Extra)];

opcode_stmt(#sem{body=[]}, I) ->
    [indent(I), "sem", ?BL, "{ }"];
opcode_stmt(#sem{body=StmtList}, I) ->
    [indent(I), "sem", ?BL, "{",
     [[?NL, stmt(Stmt, I+1)] || Stmt <- StmtList],
     ?NL, indent(I), "}"].

%% K&R style block formatting
stmt({'if',_Line,Cond,Then,[]}, I) ->
    [indent(I), "if", ?BL, $(, expr(Cond), $), ctrl_body(Then, I)];
stmt({'if',_Line,Cond,Then,Else}, I) ->
    [indent(I), "if", ?BL, $(, expr(Cond), $), ctrl_body_with_else(Then, Else, I)];
stmt({'switch',_Line,Expr,Stmt}, I) ->
    [indent(I), "switch", ?BL, $(, expr(Expr), $), ctrl_body(Stmt, I)];
stmt({'case',_Line,Expr,Stmt}, I) ->
    [indent(I), "case", ?BL, expr(Expr), $:, case_body(Stmt, I)];
stmt({'default',_Line,Stmt}, I) ->
    [indent(I), "default", $:, case_body(Stmt, I)];
stmt({'while',_Line,Cond,Stmts}, I) ->
    [indent(I), "while", ?BL, $(, expr(Cond), $), ctrl_body(Stmts, I)];
stmt({'do',_Line,Stmts,Cond}, I) ->
    [indent(I), "do", ctrl_body_inline(Stmts, I), ?BL,
     "while", ?BL, $(, expr(Cond), $), $;];
stmt({'for',_Line,Init,Cond,Update,Stmts}, I) ->
    [indent(I), "for", ?BL, $(, expr(Init), $;, ?BL, expr(Cond), $;, ?BL,
     expr(Update), $), ctrl_body(Stmts, I)];
stmt({block,_Line,StmtList}, I) ->
    [indent(I), ${, block_stmts(StmtList, I+1), ?NL, indent(I), $}];
stmt({'return',_Line,undefined},I) ->
    [indent(I),"return",";"];
stmt({'return',_Line,Expr},I) ->
    [indent(I),"return ", expr(Expr),";"];
stmt({comment,_,Comment},I) ->
    [indent(I), comment("", Comment, "\n")];
stmt({empty,_Line},I) ->
    [indent(I),";"];
stmt(Expr,I) ->
    [indent(I),expr(Expr),";"].

%% K&R style: block body for control statements (if/while/for/switch)
%% Block: opening brace on same line, statements indented, closing on own line
ctrl_body({block,_Line,StmtList}, I) ->
    [?BL, ${, block_stmts(StmtList, I+1), ?NL, indent(I), $}];
%% Single statement: on new line, indented
ctrl_body(Stmt, I) ->
    [?NL, stmt(Stmt, I+1)].

%% K&R style: } else { on same line
ctrl_body_with_else({block,_Line,StmtList}, Else, I) ->
    [?BL, ${, block_stmts(StmtList, I+1), ?NL, indent(I), $},
     ?BL, "else", else_body(Else, I)];
ctrl_body_with_else(Stmt, Else, I) ->
    [?NL, stmt(Stmt, I+1), ?NL, indent(I), "else", else_body(Else, I)].

%% else body - handles else-if chains
else_body({'if',_Line,Cond,Then,[]}, I) ->
    [?BL, "if", ?BL, $(, expr(Cond), $), ctrl_body(Then, I)];
else_body({'if',_Line,Cond,Then,Else}, I) ->
    [?BL, "if", ?BL, $(, expr(Cond), $), ctrl_body_with_else(Then, Else, I)];
else_body({block,_Line,StmtList}, I) ->
    [?BL, ${, block_stmts(StmtList, I+1), ?NL, indent(I), $}];
else_body(Stmt, I) ->
    [?NL, stmt(Stmt, I+1)].

%% For do-while: need closing brace on same line as while
ctrl_body_inline({block,_Line,StmtList}, I) ->
    [?BL, ${, block_stmts(StmtList, I+1), ?NL, indent(I), $}];
ctrl_body_inline(Stmt, I) ->
    [?NL, stmt(Stmt, I+1), ?NL, indent(I)].


%% case/default body: statement(s) on new line, indented
case_body({block,_Line,StmtList}, I) ->
    block_stmts(StmtList, I+1);
case_body(Stmt, I) ->
    [?NL, stmt(Stmt, I+1)].

%% statements inside a block
block_stmts([], _I) ->
    [];
block_stmts(StmtList, I) ->
    [[?NL, stmt(Stmt, I)] || Stmt <- StmtList].

fmt_pattern([]) -> [];
fmt_pattern([E|Es]) -> [fmt_elem(E) | fmt_pattern(Es)].

fmt_elem({lit,L}) -> L;
fmt_elem({var,Var}) -> id(Var);
fmt_elem({id,Id})   -> id(Id);
fmt_elem({group,G}) -> [$(,fmt_pattern(G),$)];
fmt_elem({index,G}) -> [$[,fmt_pattern(G),$]].

-spec expr(Expr::expr()) -> string().

expr(undefined) -> "";
expr(true) -> "true";
expr(false) -> "false";
expr({string,_,S}) -> io_lib:format("~tp", [S]);
expr(Num={num,_,_,_}) -> num(Num);
expr(N) when is_integer(N) -> [integer_to_list(N)];
expr({fmt,Fmt}) -> ["fmt ", $\", Fmt, $\"];
expr({id,Name}) -> id(Name);
expr({var,Name}) -> id(Name);
expr({mem,Expr}) -> ["[",expr(Expr),"]"];
expr({index,Id,Index}) -> [expr(Id),"[",expr(Index),"]"];
expr({range,Expr1,Expr2}) -> [expr(Expr1),"..",expr(Expr2)];
expr({seg,Seg,Id}) when is_list(Id) -> [id(Seg),"::",id(Id)];
expr({seg,Seg,Expr}) -> [id(Seg),"::(",expr(Expr),")"];
expr({modifier, Name, Expr}) -> ["%",id(Name), $(, expr(Expr), $)];   
expr(X) when is_integer(X) -> integer_to_list(X);
expr(X) when is_float(X) -> io_lib_format:fwrite_g(X);
expr(#id{name=Name}) -> Name;
%%  expr(#op{op='=',args=[L={id,"enc"},R]}) ->
%%    [expr(L),atom_to_list('='),pattern(R)];
%%expr(#op{op='=',args=[L={id,"enc_extra"},R]}) ->
%%    [expr(L),atom_to_list('='),pattern(R)];

expr(#op{op=Op,args=[Arg]}) -> 
    case Op of
	'+++' ->
	    [expr(Arg),"++"];
	'---' ->
	    [expr(Arg),"--"];
	sizeof ->
	    %% fixme: Arg is either expression or type!
	    ["sizeof(", 
	     case is_expr(Arg) of
		 true -> expr(Arg)
		 %% false -> type(Arg)
	     end, ")"];
	_ ->
	    [atom_to_list(Op),expr(Arg)]
    end;
expr(O=#op{op=Op,args=[Arg1,Arg2]}) ->
    case Op of
	'[]' ->
	    [expr(Arg1),"[",expr(Arg2),"]"];
	cast ->
	    [$(,id(Arg1),$),expr(Arg2)];
	_ ->
	    P  = prio(O),
	    P1 = prio(Arg1),
	    P2 = prio(Arg2),
	    %% io:format("~w (~w ~s ~w)\n", [P,P1,Op,P2]),
	    %% io:format("(arg1=~p op=~s arg2=~p)\n", [Arg1, Op, Arg2]),
	    [if is_number(P),is_number(P1),P1 > P -> 
		     [$(,expr(Arg1), $)];
		true -> expr(Arg1)
	     end,
	     atom_to_list(Op),
	     if is_number(P),is_number(P2),P2 > P ->
		     [$(,expr(Arg2),$)];
		true ->
		     expr(Arg2)
	     end]
    end;
expr(#op{op='?',args=[C,T,E]}) ->
    [expr(C),"?",expr(T),":",expr(E)];
expr(#call{func=F, args=Exprs}) ->
    [expr(F),$(,exprs(Exprs),$)];
expr({comment, _, String}) ->
    comment("", String, "\n").

-spec exprs(ExprList::[expr()]) -> string().

exprs(Args) ->
    lists:join(",", [expr(A) || A <- Args]).

params(Params) ->
    lists:join(",", [id(P) || P <- Params]).

comment(_I, undefined, _E) ->
    "";
comment(I, Comment, E) when is_list(Comment) -> 
    [I, "//",Comment, E].

value(N) when is_integer(N) ->
    integer_to_list(N);
value(Str) when is_list(Str) ->
    io_lib:format("~tp", [Str]);
value(Atm) when is_atom(Atm) ->
    io_lib:format("~ts", [Atm]);
value(Num={num,_N,_Base,_Num}) ->
    num(Num).

id(Id) when is_list(Id) ->
    case is_id(Id) of
	true -> io_lib:format("~ts", [Id]);
	false -> io_lib:format("'~ts'", [Id])
    end;
id(Id) when is_atom(Id) ->
    case is_id(atom_to_list(Id)) of
	true -> io_lib:format("~ts", [Id]);
	false -> io_lib:format("'~ts'", [Id])
    end.

id_or_num(N) when is_integer(N) -> num(N);
id_or_num(Num={num,_N,_Base,_Num}) -> num(Num);
id_or_num(Id) -> id(Id).

num(N) when is_integer(N) -> integer_to_list(N);
%% num({num,_N,16,Num}) -> [$1,$6,$#|Num];
%% num({num,_N,2,Num}) -> [$2,$#|Num];
num({num,_N,16,Num}) -> [$0,$x|Num];
num({num,_N,2,Num}) -> [$0,$b|Num];
num({num,_N,8,Num}) -> Num;
num({num,_N,10,Num}) -> Num.

-define(L(C), ((((C) >= $a) andalso ((C) =< $z)) orelse
	       (((C) >= $A) andalso ((C) =< $Z)) orelse
	        ((C) =:= $_))).
-define(D(C), (((C) >= $0) andalso ((C) =< $9))).

-spec is_id(String::string()) -> boolean().

is_id([C|Cs]) when ?L(C) -> is_id_(Cs);
is_id(_) -> false.

is_id_([C|Cs]) when ?L(C); ?D(C) -> is_id_(Cs);
is_id_([]) -> true;
is_id_(_) -> false.

-spec prio(Expr::expr()|number()) -> integer();
	  (Other::term()) -> false.

%% check priority of expression
prio(#op{op=Op,args=[_]}) ->
    case Op of
	sizeof -> 0;
	typeof -> 0;
	'+++' -> 0;  %% postfix ++
	'---' -> 0;  %% postfix --
	'+' -> 5;
	'-' -> 5;
	'!' -> 5;
	'~' -> 5;
	'++' -> 6;   %% prefix
	'--' -> 6;   %% prefix
	'&' -> 7;
	'*' -> 7
    end;
prio(#op{op=Op,args=[_,_]}) ->
    case Op of
	cast -> 0;
	'[]' -> 0;
	'.'  -> 0;
	'->'  -> 0;
	'*' -> 10;
	'/' -> 10;
	'%' -> 10;
	'+' -> 20;
	'-' -> 20;
	'<<' -> 30;
	'>>' -> 30;
	'<' -> 40;
	'<=' -> 40;
	'>' -> 40;
	'>=' -> 40;
	'==' -> 50;
	'!=' -> 50;
	'&' -> 60;
	'^' -> 70;
	'|' -> 80;
	'&&' -> 90;
	'||' -> 100;
	'='  -> 120;
	'+='  -> 120;
	'-='  -> 120;
	'*='  -> 120;
	'/='  -> 120;
	'%='  -> 120;
	'>>='  -> 120;
	'<<='  -> 120;
	'&='  -> 120;
	'^='  -> 120;
	'|='  -> 120;
	','  -> 130
    end;
prio(#op{op='?',args=[_,_,_]}) ->
    110;
prio(_) ->
    false.

is_expr(#op{}) -> true;
is_expr(#call{}) -> true;
%%is_expr(#bic_assign{}) -> true;
is_expr(X) -> is_atomic(X).

is_atomic(Const) when is_number(Const) -> true; %% maybe remove
is_atomic(#id{}) -> true;
%% is_atomic(#bic_fid{}) -> true;
is_atomic({num,_,_,_}) -> true;
is_atomic(_) -> false.
