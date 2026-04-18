%%% @author Tony Rogvall <tony@rogvall.se>
%%% @copyright (C) 2026, Tony Rogvall
%%% @doc
%%%    Format isa file - convert v0 (TAB) to v1 (ISA)
%%%    Read version 0, Write version 1
%%%
%%%    Key changes v0 -> v1:
%%%    - Bit patterns wrapped in <<...>>
%%%    - Variables without $ prefix
%%%    - Table references without @ prefix
%%%    - Files use .isa extension
%%%    - version = 1; in header
%%%    - Optional revision = "YYYY-MM-DD";
%%% @end
%%% Created : 18 Apr 2026 by Tony Rogvall <tony@rogvall.se>

-module(isa_format_v0_v1).

-export([file/1, file/2, file/3]).

-include("../include/isa.hrl").

-define(NL, $\n).
-define(NLNL, [$\n,$\n]).
-define(BL, $\s).
-define(Q,  $\").
-define(COMMA, $,).

indent(I) ->
    lists:duplicate(I*2, ?BL).

%% Convert to stdout
file(Filename) ->
    {ok, Defs} = isa_parse:file(Filename),
    format(user, Defs, #{}).

%% Convert to file
file(Filename, OutputFilename) ->
    file(Filename, OutputFilename, #{}).

%% Convert to file with options
%% Options: #{revision => "YYYY-MM-DD"}
file(Filename, OutputFilename, Opts) ->
    {ok, Defs} = isa_parse:file(Filename),
    {ok, Fd} = file:open(OutputFilename, [write,  exclusive]),
    try format(Fd, Defs, Opts) of
        Res -> Res
    after
        file:close(Fd)
    end.

format(Fd, Defs, Opts) ->
    lists:foreach(
      fun(Def) ->
              io:put_chars(Fd, def(Def, Opts))
      end, Defs).

%% Convert version 0 -> 1
def({version, _, {num, 0, _, _}}, Opts) ->
    case maps:get(revision, Opts, undefined) of
        undefined ->
            ["version = 1;", ?NL];
        Rev ->
            ["version = 1;", ?NL,
             "revision = ", ?Q, Rev, ?Q, $;, ?NL]
    end;
def({version, _, 0}, Opts) ->
    %% Also handle plain integer 0
    case maps:get(revision, Opts, undefined) of
        undefined ->
            ["version = 1;", ?NL];
        Rev ->
            ["version = 1;", ?NL,
             "revision = ", ?Q, Rev, ?Q, $;, ?NL]
    end;
def({version, _, Vsn}, _Opts) ->
    ["version = ", value(Vsn), $;, ?NL];

def({comment, _, Comment}, _Opts) ->
    ["//", Comment, ?NL];
def(#include{filename=Filename}, _Opts) ->
    ["include ", io_lib:format("~tp", [Filename]), ?NL];
def({machine, _, Mach}, _Opts) ->
    ["machine = ", value(Mach), $;, ?NL];
def({endian, _, Endian}, _Opts) ->
    ["endian = ", value(Endian), $;, ?NL];
def({wordsize, _, Size}, _Opts) ->
    ["wordsize = ", value(Size), $;, ?NL];
def({addrsize, _, Size}, _Opts) ->
    ["addrsize = ", value(Size), $;, ?NL];
def(#alias{name=Name, value=Value}, _Opts) ->
    ["alias ", id(Name), ?BL, id(Value), $;, ?NL];
def(T=#table{}, _Opts) ->
    table("table", T#table.name, T#table.entries);
def(T=#extend_table{}, _Opts) ->
    table("extend table", T#extend_table.name, T#extend_table.entries);
def(O=#opcode{}, _Opts) ->
    opcode("opcode", O#opcode.pattern, O#opcode.constraint, O#opcode.body);
def(O=#override_opcode{}, _Opts) ->
    opcode("override opcode", O#override_opcode.pattern, [],
           O#override_opcode.body);
def(M=#macro{}, _Opts) ->
    macro("macro", M#macro.name, M#macro.params, M#macro.body);
def(M=#override_macro{}, _Opts) ->
    macro("override macro", M#override_macro.name,
          M#override_macro.params, M#override_macro.body);
def(M=#mode{}, _Opts) ->
    mode("mode", M#mode.name, M#mode.params, M#mode.body);
def(P=#pseudo{}, _Opts) ->
    pseudo("pseudo", P#pseudo.name, P#pseudo.params,
           P#pseudo.constraint, P#pseudo.body);
def(#prefix{pattern=[{N,8}], body=Body}, _Opts) ->
    %% v1: prefix <<0xNN:8>> { ... }
    ["prefix ", "<<", num(N), ":8>>", " {", ?NL,
     prefix_body(Body),
     "}", ?NLNL];
def(#const{name=Name, expr=Expr}, _Opts) ->
    ["const ", id(Name), " = ", expr(Expr), $;, ?NL].

prefix_body([{Id, Expr}|Parts]) ->
    [["  ", id(Id), " = ", expr(Expr), ";", ?NL] |
     prefix_body(Parts)];
prefix_body([{comment, _, Comment}|Parts]) ->
    [comment("  ", Comment, "\n") |
     prefix_body(Parts)];
prefix_body([]) ->
    [].

table(Type, Name, Entries) ->
    [Type, ?BL, Name, " {", ?NL,
     [["  ", entry(Ent)] || Ent <- Entries],
     "}", ?NLNL].

entry({comment, _, Comment}) ->
    comment("", Comment, "\n");
entry(E) ->
    [num(E#entry.key), ?BL,
     id_or_num(E#entry.value),
     entry_expr(E#entry.expr),
     ",", comment("  ", E#entry.comment, ""), ?NL].

%% v1: table entries don't have extra pattern (handled by mode)
entry_expr(undefined) -> "";
entry_expr(_Expr) -> "".  %% Skip v0 inline patterns - these become modes in v1

%% v1 opcode: opcode <<pattern>> { ... }
opcode(Type, Pattern, Constraint, Body) ->
    [Type, ?BL, "<<", pattern_v1(Pattern), ">>", " {", ?NL,
     constraint(Constraint),
     opcode_body(Body),
     "}", ?NLNL].

%% v1 pattern: comma-separated, no $ or @ prefixes
pattern_v1([F]) ->
    bit_field_v1(F);
pattern_v1([F|Fs]) ->
    [bit_field_v1(F), $,, ?BL, pattern_v1(Fs)].

%% v1 bit field syntax
bit_field_v1({const, N, Size, Opts}) ->
    [num(N), ":", num(Size), bit_opts(Opts)];
bit_field_v1({field, Id, Size, Opts}) ->
    %% v1: no $ prefix for variables
    [id(Id), ":", num(Size), bit_opts(Opts)];
bit_field_v1({table_field, Ref, Size, Opts}) ->
    %% v1: no @ prefix, just the table name
    [id(Ref), ":", num(Size), bit_opts(Opts)];
bit_field_v1({table_lookup, Ref, {var, _V}}) ->
    %% v1: mode reference - just the mode name
    [id(Ref)];
bit_field_v1({table_lookup, Ref, _I}) ->
    %% v1: mode reference - just the mode name
    [id(Ref)];
bit_field_v1({table_lookup, Ref, _I, _J}) ->
    %% v1: mode reference - just the mode name
    [id(Ref)].

bit_opts([]) -> "";
bit_opts(Opts) ->
    ["/", string:join([bit_opt(Opt) || Opt <- Opts], "-")].

bit_opt(signed) -> "signed";
bit_opt(unsigned) -> "unsigned";
bit_opt(little) -> "little";
bit_opt(big) -> "big";
bit_opt(Id) -> id(Id).

constraint([]) ->
    "";
constraint(Expr) ->
    ["  where ", expr(Expr), $;, ?NL].

opcode_body(StmtList) ->
    [opcode_stmt_line(Stmt, 1) || Stmt <- StmtList].

%% sem blocks don't need trailing semicolon
opcode_stmt_line(Stmt = #sem{}, I) ->
    [opcode_stmt(Stmt, I), ?NL];
opcode_stmt_line(Stmt, I) ->
    [opcode_stmt(Stmt, I), $;, ?NL].

%% v1: name without $ for table lookup
opcode_stmt({name, _Line, {lookup, Var, {var, Index}}}, I) ->
    [indent(I), "name", ?BL, id(Var), $[, id(Index), $]];
opcode_stmt({name, _Line, {var, Var}}, I) ->
    [indent(I), "name", ?BL, id(Var)];
opcode_stmt({name, _Line, Name}, I) ->
    [indent(I), "name", ?BL, id(Name)];

opcode_stmt({property, _Line, Id, Expr}, I) ->
    [indent(I), id(Id), " = ", expr(Expr)];

%% v1: suffix without $ prefix
opcode_stmt({suffix, _Line, {var, Var}}, I) ->
    [indent(I), "suffix", ?BL, id(Var)];
opcode_stmt({suffix, _Line, {lookup, {var, Id}, {var, Var}}}, I) ->
    [indent(I), "suffix", ?BL, id(Id), $[, id(Var), $]];
opcode_stmt({suffix, _Line, Suffix, {var, Var}}, I) ->
    [indent(I), "suffix", $., id(Suffix), ?BL, id(Var)];
opcode_stmt({suffix, _Line, Suffix, {lookup, {var, Var}, {expr, Index}}}, I) ->
    [indent(I), "suffix", $., id(Suffix), ?BL, id(Var), $[, expr(Index), $]];

%% v1: operands without $ prefix
opcode_stmt({operand, Name, {id, Id}}, I) ->
    [indent(I), id(Name), ?BL, id(Id)];
opcode_stmt({operand, Name, {var, Var}}, I) ->
    [indent(I), id(Name), ?BL, id(Var)];
opcode_stmt({operand, Name, {lookup, Var, {var, IVar}}}, I) ->
    [indent(I), id(Name), ?BL, id(Var), $[, id(IVar), $]];
opcode_stmt({operand, Name, Expr}, I) ->
    [indent(I), id(Name), ?BL, expr(Expr)];

opcode_stmt({operand_fmt, Name, Pat}, I) ->
    [indent(I), id(Name), ?BL, fmt_pattern(Pat)];

%% v1: operand modes without @ prefix
opcode_stmt({operand_mode, Name, {var, Var1}, {var, Var2}}, I) ->
    [indent(I), id(Name), ?BL, $[, id(Var1), ?COMMA, ?BL, id(Var2), $]];
opcode_stmt({operand_mode, Name, {var, Var1}, Id}, I) ->
    [indent(I), id(Name), ?BL, $[, id(Var1), ?COMMA, ?BL, id(Id), $]];

opcode_stmt({named_operand_mode, Name, Mode, {var, Var1}, {var, Var2}}, I) ->
    [indent(I), id(Name), ?BL, id(Mode), $[, id(Var1), ?COMMA, ?BL, id(Var2), $]];

opcode_stmt({named_operand, Name, {lookup, Var, {var, IVar}}}, I) ->
    [indent(I), id(Name), ?BL, id(Var), $[, id(IVar), $]];

opcode_stmt(#sem{body=[]}, I) ->
    [indent(I), "sem", ?BL, "{ }"];
opcode_stmt(#sem{body=StmtList}, I) ->
    [indent(I), "sem", ?BL, "{",
     [[?NL, stmt(Stmt, I+1)] || Stmt <- StmtList],
     ?NL, indent(I), "}"].

%% macro without $ prefix for params
macro(Type, Name, Params, Body) ->
    [Type, ?BL, id(Name), $(, params_v1(Params), $), ?BL, ${, ?NL,
     [[stmt(Stmt, 1), ?NL] || Stmt <- Body],
     $}, ?NLNL].

%% mode: v1 uses <<pattern>> syntax in header
%% Extract enc = pattern from body and put in header
mode(Type, Name, Params, Body) ->
    {EncPattern, RestBody} = extract_enc(Body),
    ParamPart = case Params of
        [] -> "";
        _ -> [$(, params_v1(Params), $)]
    end,
    PatternPart = case EncPattern of
        undefined -> "";
        Pattern -> [?BL, "<<", pattern_v1(Pattern), ">>"]
    end,
    [Type, ?BL, id(Name), ParamPart, PatternPart, ?BL, ${, ?NL,
     [[stmt(Stmt, 1), ?NL] || Stmt <- RestBody],
     $}, ?NLNL].

%% Extract enc = pattern from mode body
extract_enc(Body) ->
    extract_enc(Body, [], undefined).

extract_enc([#op{op='=', args=[{id, "enc"}, Pattern]} | Rest], Acc, _) ->
    {Pattern, lists:reverse(Acc) ++ Rest};
extract_enc([#op{op='=', args=[{id, "enc_extra"}, _]} = Stmt | Rest], Acc, Enc) ->
    %% Keep enc_extra in body for now (might need special handling)
    extract_enc(Rest, [Stmt | Acc], Enc);
extract_enc([Stmt | Rest], Acc, Enc) ->
    extract_enc(Rest, [Stmt | Acc], Enc);
extract_enc([], Acc, Enc) ->
    {Enc, lists:reverse(Acc)}.

pseudo(Type, Name, Params, Constraint, Body) ->
    [Type, ?BL, id(Name), " ", pseudo_params(Params), ?BL, ${, ?NL,
     constraint(Constraint),
     pseudo_body(Body),
     $}, ?NLNL].

pseudo_params(Params) ->
    %% v1: no $ prefix
    lists:join(",", [id(P) || {var, P} <- Params]).

pseudo_body({expand_single, Name, Exprs}) ->
    ["  ", "expand ", id(Name), " ", exprs(Exprs), ?NL];
pseudo_body({expand_multi, PseudoList}) ->
    ["  ", "expand ", ${, ?NL,
     [["    ", id(Name), " ", exprs(Exprs), $;, ?NL] ||
         {Name, Exprs} <- PseudoList],
     "  ", $}, ?NL].

%% K&R style block formatting
stmt({'if', _Line, Cond, Then, []}, I) ->
    [indent(I), "if", ?BL, $(, expr(Cond), $), ctrl_body(Then, I)];
stmt({'if', _Line, Cond, Then, Else}, I) ->
    [indent(I), "if", ?BL, $(, expr(Cond), $), ctrl_body_with_else(Then, Else, I)];
stmt({'switch', _Line, Expr, Stmt}, I) ->
    [indent(I), "switch", ?BL, $(, expr(Expr), $), ctrl_body(Stmt, I)];
stmt({'case', _Line, Expr, Stmt}, I) ->
    [indent(I), "case", ?BL, expr(Expr), $:, case_body(Stmt, I)];
stmt({'default', _Line, Stmt}, I) ->
    [indent(I), "default", $:, case_body(Stmt, I)];
stmt({'while', _Line, Cond, Stmts}, I) ->
    [indent(I), "while", ?BL, $(, expr(Cond), $), ctrl_body(Stmts, I)];
stmt({'do', _Line, Stmts, Cond}, I) ->
    [indent(I), "do", ctrl_body_inline(Stmts, I), ?BL,
     "while", ?BL, $(, expr(Cond), $), $;];
stmt({'for', _Line, Init, Cond, Update, Stmts}, I) ->
    [indent(I), "for", ?BL, $(, expr(Init), $;, ?BL, expr(Cond), $;, ?BL,
     expr(Update), $), ctrl_body(Stmts, I)];
stmt({block, _Line, StmtList}, I) ->
    [indent(I), ${, block_stmts(StmtList, I+1), ?NL, indent(I), $}];
stmt({'return', _Line, undefined}, I) ->
    [indent(I), "return", ";"];
stmt({'return', _Line, Expr}, I) ->
    [indent(I), "return ", expr(Expr), ";"];
stmt({comment, _, Comment}, I) ->
    [indent(I), comment("", Comment, "\n")];
stmt({empty, _Line}, I) ->
    [indent(I), ";"];
stmt(Expr, I) ->
    [indent(I), expr(Expr), ";"].

%% K&R helpers
ctrl_body({block, _Line, StmtList}, I) ->
    [?BL, ${, block_stmts(StmtList, I+1), ?NL, indent(I), $}];
ctrl_body(Stmt, I) ->
    [?NL, stmt(Stmt, I+1)].

ctrl_body_inline({block, _Line, StmtList}, I) ->
    [?BL, ${, block_stmts(StmtList, I+1), ?NL, indent(I), $}];
ctrl_body_inline(Stmt, I) ->
    [?NL, stmt(Stmt, I+1), ?NL, indent(I)].

%% K&R style: } else { on same line
ctrl_body_with_else({block, _Line, StmtList}, Else, I) ->
    [?BL, ${, block_stmts(StmtList, I+1), ?NL, indent(I), $},
     ?BL, "else", else_body(Else, I)];
ctrl_body_with_else(Stmt, Else, I) ->
    [?NL, stmt(Stmt, I+1), ?NL, indent(I), "else", else_body(Else, I)].

%% else body - handles else-if chains
else_body({'if', _Line, Cond, Then, []}, I) ->
    [?BL, "if", ?BL, $(, expr(Cond), $), ctrl_body(Then, I)];
else_body({'if', _Line, Cond, Then, Else}, I) ->
    [?BL, "if", ?BL, $(, expr(Cond), $), ctrl_body_with_else(Then, Else, I)];
else_body({block, _Line, StmtList}, I) ->
    [?BL, ${, block_stmts(StmtList, I+1), ?NL, indent(I), $}];
else_body(Stmt, I) ->
    [?NL, stmt(Stmt, I+1)].

case_body({block, _Line, StmtList}, I) ->
    block_stmts(StmtList, I+1);
case_body(Stmt, I) ->
    [?NL, stmt(Stmt, I+1)].

block_stmts([], _I) ->
    [];
block_stmts(StmtList, I) ->
    [[?NL, stmt(Stmt, I)] || Stmt <- StmtList].

fmt_pattern([]) -> [];
fmt_pattern([E|Es]) -> [fmt_elem(E) | fmt_pattern(Es)].

fmt_elem({lit, L}) -> L;
fmt_elem({var, Var}) -> id(Var);  %% v1: no $ prefix
fmt_elem({id, Id}) -> id(Id);
fmt_elem({group, G}) -> [$(, fmt_pattern(G), $)];
fmt_elem({index, G}) -> [$[, fmt_pattern(G), $]].

-spec expr(Expr::term()) -> iolist().

expr(undefined) -> "";
expr(true) -> "true";
expr(false) -> "false";
expr({string, _, S}) -> io_lib:format("~tp", [S]);
expr(Num={num, _, _, _}) -> num(Num);
expr(N) when is_integer(N) -> [integer_to_list(N)];
expr({id, Name}) -> id(Name);
expr({var, Name}) -> id(Name);  %% v1: no $ prefix
expr({mem, Expr}) -> ["[", expr(Expr), "]"];
expr({index, Id, Index}) -> [expr(Id), "[", expr(Index), "]"];
expr({range, Expr1, Expr2}) -> [expr(Expr1), "..", expr(Expr2)];
expr({seg, Seg, Id}) when is_list(Id) -> [id(Seg), "::", id(Id)];
expr({seg, Seg, Expr}) -> [id(Seg), "::(", expr(Expr), ")"];
expr({table_ref, Name}) -> id(Name);  %% v1: no @ prefix
expr({table_lookup, Name, Expr}) -> [id(Name), "[", expr(Expr), "]"];
expr({table_lookup, Name, Expr1, Expr2}) ->
    [id(Name), "[", expr(Expr1), ",", ?BL, expr(Expr2), "]"];
expr({modifier, Name, Expr}) -> ["%", id(Name), $(, expr(Expr), $)];
expr(X) when is_integer(X) -> integer_to_list(X);
expr(X) when is_float(X) -> io_lib_format:fwrite_g(X);
expr(#id{name=Name}) -> Name;
expr(#op{op='=', args=[L={id, "enc"}, R]}) ->
    [expr(L), "=", "<<", pattern_v1(R), ">>"];
expr(#op{op='=', args=[L={id, "enc_extra"}, R]}) ->
    [expr(L), "=", "<<", pattern_v1(R), ">>"];

expr(#op{op=Op, args=[Arg]}) ->
    case Op of
        '+++' -> [expr(Arg), "++"];
        '---' -> [expr(Arg), "--"];
        sizeof -> ["sizeof(", expr(Arg), ")"];
        _ -> [atom_to_list(Op), expr(Arg)]
    end;
expr(O=#op{op=Op, args=[Arg1, Arg2]}) ->
    case Op of
        '[]' -> [expr(Arg1), "[", expr(Arg2), "]"];
        cast -> [$(, id(Arg1), $), expr(Arg2)];
        _ ->
            P = prio(O),
            P1 = prio(Arg1),
            P2 = prio(Arg2),
            [if is_number(P), is_number(P1), P1 > P ->
                    [$(, expr(Arg1), $)];
                true -> expr(Arg1)
             end,
             ?BL, atom_to_list(Op), ?BL,
             if is_number(P), is_number(P2), P2 > P ->
                    [$(, expr(Arg2), $)];
                true -> expr(Arg2)
             end]
    end;
expr(#op{op='?', args=[C, T, E]}) ->
    [expr(C), " ? ", expr(T), " : ", expr(E)];
expr(#call{func=F, args=Exprs}) ->
    [expr(F), $(, exprs(Exprs), $)];
expr({comment, _, String}) ->
    comment("", String, "\n").

-spec exprs(ExprList::[term()]) -> iolist().

exprs(Args) ->
    lists:join(", ", [expr(A) || A <- Args]).

%% v1: params without $ prefix
params_v1(Params) ->
    lists:join(", ", [id(P) || P <- Params]).

comment(_I, undefined, _E) -> "";
comment(I, Comment, E) when is_list(Comment) -> [I, "//", Comment, E].

value(N) when is_integer(N) -> integer_to_list(N);
value(Str) when is_list(Str) -> io_lib:format("~tp", [Str]);
value(Atm) when is_atom(Atm) -> io_lib:format("~ts", [Atm]);
value(Num={num, _, _, _}) -> num(Num).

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
id_or_num(Num={num, _, _, _}) -> num(Num);
id_or_num(Id) -> id(Id).

num(N) when is_integer(N) -> integer_to_list(N);
num({num, _, 16, Num}) -> [$0, $x | Num];
num({num, _, 2, Num}) -> [$0, $b | Num];
num({num, _, 8, Num}) -> Num;
num({num, _, 10, Num}) -> Num.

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

-spec prio(Expr::term()) -> integer() | false.

prio(#op{op=Op, args=[_]}) ->
    case Op of
        sizeof -> 0;
        typeof -> 0;
        '+++' -> 0;
        '---' -> 0;
        '+' -> 5;
        '-' -> 5;
        '!' -> 5;
        '~' -> 5;
        '++' -> 6;
        '--' -> 6;
        '&' -> 7;
        '*' -> 7
    end;
prio(#op{op=Op, args=[_, _]}) ->
    case Op of
        cast -> 0;
        '[]' -> 0;
        '.' -> 0;
        '->' -> 0;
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
        '=' -> 120;
        '+=' -> 120;
        '-=' -> 120;
        '*=' -> 120;
        '/=' -> 120;
        '%=' -> 120;
        '>>=' -> 120;
        '<<=' -> 120;
        '&=' -> 120;
        '^=' -> 120;
        '|=' -> 120;
        ',' -> 130
    end;
prio(#op{op='?', args=[_, _, _]}) ->
    110;
prio(_) ->
    false.
