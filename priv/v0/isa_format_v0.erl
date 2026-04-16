%%% @author Tony Rogvall <tony@rogvall.se>
%%% @copyright (C) 2026, Tony Rogvall
%%% @doc
%%%    Format isa file, mostly used to transform files
%%%    Read version 0, Write version 0 (TAB format)
%%% @end
%%% Created : 15 Apr 2026 by Tony Rogvall <tony@rogvall.se>

-module(isa_format_v0).

-export([file/1, file/2]).

-include("isa_v0.hrl").

-define(NL, $\n).
-define(NLNL, [$\n,$\n]).
-define(BL, $\s).

file(Filename) ->
    {ok, Defs} = isa_parse_v0:file(Filename),
    format(user, Defs).

file(Filename, OutputFilename) ->
    {ok, Defs} = isa_parse_v0:file(Filename),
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
    ["version = ", format_value(Vsn), $;, ?NL];
def({machine,_,Mach}) ->
    ["machine = ", format_value(Mach), $;, ?NL];
def({endian,_,Endian}) ->
    ["endian = ", format_value(Endian), $;, ?NL];
def({wordsize,_,Size}) ->
    ["wordsize = ", format_value(Size), $;, ?NL];
def({addrsize,_,Size}) ->
    ["addrsize = ", format_value(Size), $;, ?NL];
def(#alias{name=Name,value=Value}) ->
    ["alias ", format_id(Name), ?BL, format_id(Value), $;, ?NL];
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
    mode("mode", M#mode.name, M#mode.params, M#mode.body);
def(P=#pseudo{}) ->
    pseudo("pseudo", P#pseudo.name, P#pseudo.params, 
	   P#pseudo.constraint,
	   P#pseudo.body);
def(#prefix{pattern=[{N,8}], body=Body}) ->
    ["prefix ", format_number(N), " {", ?NL,
     prefix_body(Body),
     "}", ?NLNL];

def(#const{ name=Name, expr=Expr }) ->
    ["const ", format_id(Name), " = ", expr(Expr), $;, ?NL].

prefix_body([{Id,Expr}|Parts]) ->
    [ ["  ", format_id(Id), " = ", expr(Expr), ";", ?NL] |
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
    [ format_number(E#entry.key), ?BL,
      format_id_or_number(E#entry.value),
      expr(E#entry.expr),
      ",", comment("  ", E#entry.comment, ""), ?NL].

macro(Type, Name, Params, Body) ->
    [Type, ?BL, format_id(Name), "(", format_params(Params), ")", " {", ?NL,
     [["  ",stmt(Stmt),?NL] || Stmt <- Body],
     "}", ?NLNL].

mode(Type, Name, [], Body) ->
    [Type, ?BL, format_id(Name), " {", ?NL,
     [["  ",stmt(Stmt),?NL] || Stmt <- Body],
     "}", ?NLNL];
mode(Type, Name, Params, Body) ->
    [Type, ?BL, format_id(Name), "(", format_params(Params), ")", " {", ?NL,
     [["  ", stmt(Stmt),?NL] || Stmt <- Body],
     "}", ?NLNL].

pseudo(Type, Name, Params, Constraint, Body) ->
    [Type, ?BL, format_id(Name)," ",pseudo_params(Params)," {", ?NL,
     constraint(Constraint),
     pseudo_body(Body),
     "}", ?NLNL].

pseudo_params(Params) ->
    lists:join(",", [format_var_ref(P) || {var,P} <- Params]).

pseudo_body({expand_single, Name, Exprs}) ->
    ["  ","expand ", format_id(Name), " ", exprs(Exprs), ?NL ];
pseudo_body({expand_multi, PseudoList}) ->
    ["  ","expand ", "{", ?NL,
     [["    ",format_id(Name), " ", exprs(Exprs), ";", ?NL] ||
	 {Name,Exprs} <- PseudoList ],
     "  ", "}",?NL].

opcode(Type, Pattern, Constraint, Body) ->
    [Type, ?BL, pattern(Pattern), " {", ?NL,
     constraint(Constraint),
     opcode_body(Body),
     "}", ?NLNL].

pattern([F]) ->
    bit_field(F);
pattern([F|Fs]) ->
    [bit_field(F),$,,pattern(Fs)].

bit_field({const,N,Size,Opts}) ->
    [format_number(N), ":", format_number(Size), bit_opts(Opts)];
bit_field({field,Id,Size,Opts}) ->
    [format_id(Id), ":", format_number(Size), bit_opts(Opts)];
bit_field({table_field,Ref,Size,Opts}) ->
    [$@,format_id(Ref), ":", format_number(Size), bit_opts(Opts)];
bit_field({table_lookup,Ref,{var,V}}) ->
    [$@,format_id(Ref), "[", format_var_ref(V), "]"];
bit_field({table_lookup,Ref,I}) ->
    [$@,format_id(Ref), "[", format_id(I), "]"];
bit_field({table_lookup,Ref,I,J}) ->
    [$@,format_id(Ref), "[", format_id(I), ",", format_id(J), "]"].
    
bit_opts([]) -> "";
bit_opts(Opts) ->
    string:join([bit_opt(Opt) || Opt <- Opts], "-").

bit_opt(signed) -> "signed";
bit_opt(unsigned) -> "unsigned";
bit_opt(little) -> "little";
bit_opt(big) ->"big";
bit_opt(Id) -> format_id(Id).

constraint([]) ->
    "";
constraint(Expr) ->
    ["where ", expr(Expr), ?NL].

opcode_body(StmtList) ->
    [ [opcode_stmt(Stmt),";",?NL] || Stmt <- StmtList ].

opcode_stmt({name, _Line, {lookup,Var,{var,Index}}}) ->
    ["  ", "name ", format_var_ref(Var), $[, format_id(Index), $]];
opcode_stmt({name, _Line, {var,Var}}) ->
    ["  ", "name ", format_var_ref(Var)];
opcode_stmt({name, _Line, Name}) ->
    ["  ", "name ", format_id(Name)];

opcode_stmt({property,_Line,Id,Expr}) ->
    ["  ", format_id(Id), " = ", expr(Expr)];

opcode_stmt({suffix,_Line,{var,Var}}) ->
    ["  ", "suffix ", format_var_ref(Var)];
opcode_stmt({suffix,_Line,{lookup,{var,Id},{var,Var}}}) ->
    ["  ", "suffix ", format_var_ref(Id), $[, format_var_ref(Var), $]];
opcode_stmt({suffix, _Line, Suffix, {var,Var}}) ->
    ["  ", "suffix", $., format_id(Suffix), ?BL, format_var_ref(Var)];
opcode_stmt({suffix, _Line, Suffix, {lookup,{var, Var},{expr,Index}}}) ->
    ["  ", "suffix", $., format_id(Suffix), ?BL, format_var_ref(Var),
     $[, expr(Index), $]];

opcode_stmt({operand, Name, {id, Id}}) ->
    ["  ", format_id(Name), " ", format_id(Id)];
opcode_stmt({operand, Name, {var, Var}}) ->
    ["  ", format_id(Name), " ", format_var_ref(Var)];
opcode_stmt({operand, Name, {lookup, Var, {var, IVar}}}) ->
    ["  ", format_id(Name), " ", format_var_ref(Var),
     $[, format_var_ref(IVar), $] ];

opcode_stmt({operand, Name, Expr}) ->
    ["  ", format_id(Name), " ", expr(Expr)];

opcode_stmt({operand_fmt, Name, Pat}) ->
    ["  ", format_id(Name), " ", format_fmt_pattern(Pat)];

opcode_stmt({operand_mode, Name, {var, Var1}, {var,Var2}}) ->
    ["  ", format_table_ref(Name), " ", 
     $[, format_var_ref(Var1), ",", format_var_ref(Var2), $]];

opcode_stmt({operand_mode, Name, {var, Var1}, Id}) ->
    ["  ", format_table_ref(Name), " ", 
     $[, format_var_ref(Var1), ",", format_id(Id), $]];

opcode_stmt({named_operand_mode, Name, Mode, {var,Var1}, {var, Var2}}) ->
    ["  ", format_id(Name), " ", format_table_ref(Mode),
     $[, format_var_ref(Var1), ",", format_var_ref(Var2), $]];

opcode_stmt({named_operand, Name, {lookup, Var, {var, IVar}}}) ->
    ["  ", format_id(Name), " ", format_var_ref(Var),
     $[, format_var_ref(IVar), $]];


opcode_stmt(#sem {body=[]}) ->
    ["  sem { }"];
opcode_stmt(#sem {body=[Stmt|StmtList]}) ->
    ["  sem { ", stmt(Stmt),?NL,
     [[ "        ",stmt(Stmt1),?NL] || Stmt1 <- StmtList],
     "  }"].

stmt({'if',_Line,Cond,Then, []}) ->
    ["if (", expr(Cond), ") ", stmt_list(Then) ];
stmt({'if',_Line,Cond,Then,Else}) ->
    ["if (", expr(Cond), ") ", stmt_list(Then),
     "else ", stmt_list(Else)];

stmt({'switch',_Line,Expr, Cases}) ->
    ["switch(", expr(Expr), ")", ?NL, stmt_list(Cases)];
stmt({'case',_Line,Expr, Stmt}) ->
    ["  ", "case ", expr(Expr), ": ", stmt(Stmt)];
stmt({'default',_Line, Stmt}) ->
    ["  ", "default: ", stmt(Stmt)];
stmt({'while',_Line,Cond, Stmts}) ->
    ["while(", expr(Cond), ")", ?NL, stmt_list(Stmts)];
stmt({'do',_Line,Stmts, Cond}) ->
    ["do ", stmt_list(Stmts), " while(", expr(Cond), ")", ";"];
stmt({'for',_Line,Init,Cond,Update,Stmts}) ->
    ["for (", expr(Init), ";", expr(Cond), ";",
     expr(Update), ")", stmt_list(Stmts)];
stmt({'return',_Line,undefined}) ->
    ["return",";"];
stmt({'return',_Line,Expr}) ->
    ["return ", expr(Expr),";"];
stmt({comment,_,Comment}) ->
    comment("", Comment, "\n");
stmt(Expr) ->
    [expr(Expr),";"].

stmt_list([]) ->
    "{}";
stmt_list(StmtList) when is_list(StmtList) ->
    ["{ ", [[stmt(Stmt)] || Stmt <- StmtList], "}"];
stmt_list(Stmt) ->
    stmt(Stmt).

format_fmt_pattern([]) ->
    [];
format_fmt_pattern([E|Es]) ->
    [format_fmt_elem(E) | format_fmt_pattern(Es)].

format_fmt_elem({lit,L}) -> L;
format_fmt_elem({var,Var}) -> format_var_ref(Var);
format_fmt_elem({id,Id})   -> format_id(Id);
format_fmt_elem({group,G}) -> [$(,format_fmt_pattern(G),$)];
format_fmt_elem({index,G}) -> [$[,format_fmt_pattern(G),$]].

-spec expr(Expr::expr()) -> string().

expr(undefined) -> "";
expr(true) -> "true";
expr(false) -> "false";
expr({string,_,S}) -> io_lib:format("~tp", [S]);
expr(Num={num,_,_,_}) -> format_number(Num);
expr(N) when is_integer(N) -> [integer_to_list(N)];
expr({id,Name}) -> 
    format_id(Name);
expr({var,Name}) ->
    ["$",format_id(Name)];
expr({mem,Expr}) ->
    ["[",expr(Expr),"]"];
expr({index,Id,Index}) ->
    [expr(Id),"[",expr(Index),"]"];
expr({range,Expr1,Expr2}) ->
    [expr(Expr1),"..",expr(Expr2)];
expr({seg,Seg,Id}) when is_list(Id) ->
    [format_id(Seg),"::",format_id(Id)];
expr({seg,Seg,Expr}) ->
    [format_id(Seg),"::(",expr(Expr),")"];
expr({table_ref,Name}) ->
    ["@",format_id(Name)];
expr({table_lookup,Name,Expr}) ->
    ["@",format_id(Name),"[",expr(Expr),"]"];
expr({table_lookup,Name,Expr1,Expr2}) ->
    ["@",format_id(Name),"[",expr(Expr1),",",expr(Expr2),"]"];
expr({modifier, Name, Expr}) ->
    ["%",format_id(Name), "(", expr(Expr), ")"];   
    
expr(X) when is_integer(X) -> integer_to_list(X);
expr(X) when is_float(X) -> io_lib_format:fwrite_g(X);
expr(#id{name=Name}) -> Name;

expr(#op{op='=',args=[L={id,"enc"},R]}) ->
    [expr(L),atom_to_list('='),pattern(R)];
expr(#op{op='=',args=[L={id,"enc_extra"},R]}) ->
    [expr(L),atom_to_list('='),pattern(R)];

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
	    ["(",format_id(Arg1),")",expr(Arg2)];
	_ ->
	    P  = prio(O),
	    P1 = prio(Arg1),
	    P2 = prio(Arg2),
	    %% io:format("~w (~w ~s ~w)\n", [P,P1,Op,P2]),
	    %% io:format("(arg1=~p op=~s arg2=~p)\n", [Arg1, Op, Arg2]),
	    [if is_number(P),is_number(P1),P1 > P -> 
		     ["(",expr(Arg1), ")"];
		true -> expr(Arg1)
	     end,
	     atom_to_list(Op),
	     if is_number(P),is_number(P2),P2 > P ->
		     ["(",expr(Arg2), ")"];
		true ->
		     expr(Arg2)
	     end]
    end;
expr(#op{op='?',args=[C,T,E]}) ->
    [expr(C),"?",expr(T),":",expr(E)];
expr(#call{func=F, args=Exprs}) ->
    [expr(F),"(",exprs(Exprs),")"];
expr({comment, _, String}) ->
    comment("", String, "\n").

-spec exprs(ExprList::[expr()]) -> string().

exprs(Args) ->
    lists:join(",", [expr(A) || A <- Args]).

format_params(Params) ->
    lists:join(",", [format_id(P) || P <- Params]).

comment(_I, undefined, _E) ->
    "";
comment(I, Comment, E) when is_list(Comment) -> 
    [I, "//",Comment, E].

format_value(N) when is_integer(N) ->
    integer_to_list(N);
format_value(Str) when is_list(Str) ->
    io_lib:format("~tp", [Str]);
format_value(Atm) when is_atom(Atm) ->
    io_lib:format("~ts", [Atm]);
format_value(Num={num,_N,_Base,_Num}) ->
    format_number(Num).

format_var_ref(Name) ->
    [$$|format_id(Name)].

format_table_ref(Name) ->
    [$@|format_id(Name)].

format_id(Id) when is_list(Id) ->
    case is_id(Id) of
	true -> io_lib:format("~ts", [Id]);
	false -> io_lib:format("'~ts'", [Id])
    end;
format_id(Id) when is_atom(Id) ->
    case is_id(atom_to_list(Id)) of
	true -> io_lib:format("~ts", [Id]);
	false -> io_lib:format("'~ts'", [Id])
    end.

format_id_or_number(N) when is_integer(N) ->
    format_number(N);
format_id_or_number(Num={num,_N,_Base,_Num}) ->
    format_number(Num);
format_id_or_number(Id) ->
    format_id(Id).

format_number(N) when is_integer(N) -> integer_to_list(N);
%% format_number({num,_N,16,Num}) -> [$1,$6,$#|Num];
%% format_number({num,_N,2,Num}) -> [$2,$#|Num];
format_number({num,_N,16,Num}) -> [$0,$x|Num];
format_number({num,_N,2,Num}) -> [$0,$b|Num];
format_number({num,_N,8,Num}) -> Num;
format_number({num,_N,10,Num}) -> Num.

-define(L(C), ((((C) >= $a) andalso ((C) =< $z)) orelse
	       (((C) >= $A) andalso ((C) =< $Z)) orelse
	        ((C) =:= $_))).
-define(D(C), (((C) >= $0) andalso ((C) =< $9))).

is_id([C|Cs]) when ?L(C) ->
    is_id_(Cs);
is_id(_) ->
    false.

is_id_([C|Cs]) when ?L(C); ?D(C) ->
    is_id_(Cs);
is_id_([]) ->
    true;
is_id_(_) ->
    false.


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
