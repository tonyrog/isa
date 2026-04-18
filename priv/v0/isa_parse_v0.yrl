%% -*- erlang -*-
%% ISA format parser
%%
%% Parser for the assembler instruction table format.
%%

Nonterminals
    file
    directive_list directive
    header_directive
    table_def
        table_entries entry table_entry
    mode_def
    macro_def
    opcode_def opcode_bits bit_field bit_options bit_option
        opcode_body opcode_stmt
        operand_def fmt_pattern fmt_elem
    prefix_def
        prefix_body prefix_stmt
    pseudo_def
        pseudo_body pseudo_params pseudo_list
    alias_def
    const_def
    include_def
    extend_def
    override_def
    stmt_list stmt
    expr expr_list
    cond_expr or_expr and_expr bit_or_expr bit_xor_expr bit_and_expr
    eq_expr rel_expr shift_expr add_expr mul_expr unary_expr
    postfix_expr primary_expr
    number id_or_keyword 
    constraint
    opt_comment
    params
    .

Terminals
    %% Keywords
    comment
    version machine endian wordsize addrsize little big
    table mode macro opcode prefix pseudo alias const
    include extend override
    sem where expand enc enc_extra fmt ea
    reg mem imm lit suffix name
    signed unsigned
    'if' 'else' 'switch' 'case' 'default' 'for' 'while' 'do' 'return'
    true false
    %% Identifiers and literals
    id string %% qstring
    hexnum binnum octnum decnum
    var_ref expand_var table_ref modifier
    %% Operators
    '==' '!=' '<=' '>=' '&&' '||' '<<' '>>' '++' '--' '->' '...' '..' '::'
    '=' ':' ';' ',' '.'
    '(' ')' '[' ']' '{' '}'
    '+' '-' '*' '/' '%' '&' '|' '^' '~' '!' '<' '>' '?'
    '#'
    .

Rootsymbol file.

%% ============================================================================
%% Top-level file structure
%% ============================================================================

file -> directive_list : '$1'.

directive_list -> directive : ['$1'].
directive_list -> directive_list directive : '$1' ++ ['$2'].

directive -> header_directive ';' : '$1'.
directive -> table_def : '$1'.
directive -> mode_def : '$1'.
directive -> macro_def : '$1'.
directive -> opcode_def : '$1'.
directive -> prefix_def : '$1'.
directive -> pseudo_def : '$1'.
directive -> alias_def ';' : '$1'.
directive -> const_def ';' : '$1'.
directive -> include_def : '$1'.
directive -> extend_def : '$1'.
directive -> override_def : '$1'.
directive -> comment : '$1'.

%% ============================================================================
%% Header directives
%% ============================================================================

header_directive -> version '=' number :
    {version, line('$1'), '$3'}.
header_directive -> machine '=' id :
    {machine, line('$1'), name('$3')}.
header_directive -> endian '=' little  :
    {endian, line('$1'), little}.
header_directive -> endian '=' big :
    {endian, line('$1'), big}.
header_directive -> wordsize '=' number :
    {wordsize, line('$1'), '$3'}.
header_directive -> addrsize '=' number :
    {addrsize, line('$1'), '$3'}.

%% ============================================================================
%% Table definitions
%% ============================================================================

table_def -> table id '{' table_entries '}' :
    #table{ line=line('$1'), name=name('$2'), entries='$4'}.
table_def -> table id '{' table_entries ',' '}' :
    #table{ line=line('$1'), name=name('$2'), entries='$4'}.
table_def -> table id '{' '}' :
    #table{ line=line('$1'), name=name('$2') }.

table_entries -> table_entry : ['$1'].
table_entries -> table_entries table_entry : '$1' ++ ['$2'].
table_entries -> table_entries entry : '$1' ++ ['$2'].

table_entry -> entry ',' comment : '$1'#entry{ comment = value('$3') }.
table_entry -> entry ',' : '$1'.
table_entry -> comment : '$1'.
     
    

entry -> number id_or_keyword :
    #entry{ line=line('$2'), key='$1', value=name('$2')}.
entry -> number id_or_keyword expr :
    #entry{ line=line('$2'), key='$1', value=name('$2'), expr='$3'}.
entry -> number number :
    #entry{ line=0, key='$1', value='$2'}.

params -> id_or_keyword : [name('$1')].
params -> params ',' id_or_keyword : '$1'++[name('$3')].
    
%% ============================================================================
%% Mode definitions
%% ============================================================================

mode_def -> mode id_or_keyword '{' '}' :
    #mode{line=line('$1'), name=name('$2') }.
mode_def -> mode id_or_keyword '{' stmt_list '}' :
    #mode{line=line('$1'), name=name('$2'), body='$4'}.
mode_def -> mode id_or_keyword '(' params ')' '{' stmt_list '}' :
    #mode{line=line('$1'), name=name('$2'), params='$4', body='$7'}.

%% ============================================================================
%% Macro definitions
%% ============================================================================

macro_def -> macro id '(' ')' '{' stmt_list '}' :
    #macro{line=line('$1'), name=name('$2'), params=[], body='$6'}.
macro_def -> macro id '(' params ')' '{' stmt_list '}' :
    #macro{line=line('$1'), name=name('$2'), params='$4', body='$7'}.

%% ============================================================================
%% Opcode definitions
%% ============================================================================

opcode_def -> opcode opcode_bits '{' opcode_body '}' :
    #opcode{ line=line('$1'), pattern='$2', body='$4'}.
opcode_def -> opcode opcode_bits '{' constraint opcode_body '}' :
    #opcode{ line=line('$1'), pattern='$2', constraint='$4', body='$5'}.

opcode_bits -> bit_field : ['$1'].
opcode_bits -> opcode_bits ',' bit_field : '$1' ++ ['$3'].

bit_field -> number ':' number :
    {const, '$1', '$3', []}.
bit_field -> number ':' number '/' bit_options :
    {const, '$1', '$3', '$5'}.
bit_field -> id_or_keyword ':' number :
    {field, name('$1'), '$3', []}.
bit_field -> id_or_keyword ':' number '/' bit_options :
    {field, name('$1'), '$3', '$5'}.
bit_field -> table_ref ':' number :
    {table_field, name('$1'), '$3', []}.
bit_field -> table_ref ':' number '/' bit_options :
    {table_field, name('$1'), '$3', '$5'}.
bit_field -> table_ref '[' id ']' :
    {table_lookup, name('$1'), name('$3')}.
bit_field -> table_ref '[' id ',' id ']' :
    {table_lookup, name('$1'), name('$3'), name('$5')}.
bit_field -> table_ref '[' var_ref ']' :
    {table_lookup, name('$1'), {var, name('$3')}}.

bit_options -> bit_option : ['$1'].
bit_options -> bit_options '-' bit_option : '$1' ++ ['$3'].

bit_option -> signed : signed.
bit_option -> unsigned : unsigned.
bit_option -> little : little.
bit_option -> big : big.
bit_option -> id : name('$1').

constraint -> where expr : '$2'.

opcode_body -> opcode_stmt : ['$1'].
opcode_body -> opcode_body opcode_stmt : '$1' ++ ['$2'].

%%opcode_stmt -> id ';' :
%%    {mnemonic, line('$1'), name('$1')}.
%%opcode_stmt -> var_ref  ';' :
%%    {mnemonic_var, line('$1'), name('$1')}.
%%opcode_stmt -> var_ref '[' var_ref ']' ';' :
%%    {mnemonic_lookup, line('$1'), name('$1'), name('$3')}.
%% Allow keywords that are also CPU instruction names
%%opcode_stmt -> default  ';' :
%%    {mnemonic, line('$1'), "default"}.

opcode_stmt -> name id_or_keyword ';' :
    {name, line('$1'), name('$2')}.
opcode_stmt -> name var_ref ';' :
    {name, line('$1'), {var, name('$2')}}.
opcode_stmt -> name var_ref '[' var_ref ']'  ';' :
    {name, line('$1'), {lookup, name('$2'), {var, name('$4')}}}.

opcode_stmt -> operand_def  ';' :
    '$1'.
opcode_stmt -> id_or_keyword '=' expr  ';' :
    {property, line('$1'), name('$1'), '$3'}.

opcode_stmt -> suffix var_ref  ';' :
    {suffix, line('$1'), {var, name('$2')}}.
opcode_stmt -> suffix var_ref '[' var_ref ']'  ';' :
    {suffix, line('$1'), {lookup, {var,name('$2')}, {var, name('$4')}}}.
opcode_stmt -> suffix '.' id_or_keyword var_ref  ';' :
    {suffix, line('$1'), name('$3'), {var, name('$4')}}.
opcode_stmt -> suffix '.' id_or_keyword var_ref '[' expr ']'  ';' :
    {suffix, line('$1'), name('$3'), {lookup, {var, name('$4')}, {expr,'$6'}}}.


opcode_stmt -> sem '{' stmt_list '}' opt_comment :
    #sem{line=line('$1'), body='$3', comment='$5'}.
opcode_stmt -> sem '{' stmt_list '}' ';' opt_comment :
    #sem{line=line('$1'), body='$3', comment='$6' }.
opcode_stmt -> sem '{' '}' opt_comment :
    #sem{line=line('$1'), comment='$4'}.
opcode_stmt -> sem '{' '}' ';' opt_comment :
    #sem{line=line('$1'), comment='$5'} .
opcode_stmt -> comment : '$1'.

opt_comment -> comment : '$1'.
opt_comment -> '$empty' : undefined.
    

operand_def -> reg id :
    {operand, reg, {id, name('$2')}}.
operand_def -> reg id '+' :
    {operand, reg, {id, name('$2')++"+"}}.
operand_def -> reg var_ref :
    {operand, reg, {var, name('$2')}}.
operand_def -> reg var_ref '[' var_ref ']' :
    {operand, reg, {lookup, name('$2'), {var, name('$4')}}}.

operand_def -> table_ref '[' var_ref ',' id ']' :
    {operand_mode, name('$1'), {var, name('$3')}, name('$5')}.
operand_def -> table_ref '[' var_ref ',' var_ref ']' :
    {operand_mode, name('$1'), {var, name('$3')}, {var,name('$5')}}.

%% Named operand with mode call: rm8 @modrm16[$mod,$rm]
operand_def -> id table_ref '[' var_ref ',' var_ref ']' :
    {named_operand_mode, name('$1'), name('$2'), {var, name('$4')}, {var, name('$6')}}.
operand_def -> id_or_keyword var_ref '[' var_ref ']' :
    {named_operand, name('$1'), {lookup, name('$2'), {var, name('$4')}}}.

%% Specific operand types
operand_def -> mem expr :
    {operand, mem, '$2'}.
operand_def -> imm expr :
    {operand, imm, '$2'}.
operand_def -> lit expr :
    {operand, lit, '$2'}.
%% Format patterns for display (e.g., "imm #$v", "abs8_x $v,x", "ind ($v),y")
operand_def -> id_or_keyword fmt_pattern :
    {operand_fmt, name('$1'), '$2'}.

%% Format pattern - sequence of format elements
fmt_pattern -> fmt_elem : ['$1'].
fmt_pattern -> fmt_pattern fmt_elem : '$1' ++ ['$2'].

%% Format elements
fmt_elem -> '#' : {lit, "#"}.
fmt_elem -> var_ref : {var, name('$1')}.
fmt_elem -> id : {id, name('$1')}.
fmt_elem -> ',' : {lit, ","}.
fmt_elem -> '+' : {lit, "+"}.
fmt_elem -> ':' : {lit, ":"}.
fmt_elem -> '-' : {lit, "-"}.
fmt_elem -> '(' fmt_pattern ')' : {group, '$2'}.
fmt_elem -> '[' fmt_pattern ']' : {index, '$2'}.
fmt_elem -> '!' : {lit, "!"}.

%% ============================================================================
%% Prefix definitions
%% ============================================================================

prefix_def -> prefix number '{' prefix_body '}' :
    #prefix{ line=line('$1'), pattern=[{'$2',8}], body='$4'}.

prefix_body -> prefix_stmt : ['$1'].
prefix_body -> prefix_body prefix_stmt : '$1' ++ ['$2'].

prefix_stmt -> id '=' expr ';' : {name('$1'), '$3'}.
prefix_stmt ->  comment : '$1'.
    
%% ============================================================================
%% Pseudo-instruction definitions
%% ============================================================================

pseudo_def -> pseudo id '{' pseudo_body '}' :
    #pseudo{line=line('$1'), name=name('$2'), body='$4'}.
pseudo_def -> pseudo id pseudo_params '{' pseudo_body  '}' :
    #pseudo{line=line('$1'), name=name('$2'), params='$3', body='$5'}.
pseudo_def -> pseudo id pseudo_params '{' constraint pseudo_body '}' :
    #pseudo{ line=line('$1'), name=name('$2'), params='$3', 
	     constraint='$5', body='$6'}.

pseudo_params -> var_ref : [{var,name('$1')}].
pseudo_params -> pseudo_params ',' var_ref : '$1' ++ [{var,name('$3')}].

pseudo_body -> expand id expr_list :
   {expand_single, name('$2'), '$3'}.
pseudo_body -> expand '{' pseudo_list '}' :
    {expand_multi, '$3'}.

pseudo_list -> id expr_list ';' : 
		   [{name('$1'),'$2'}].
pseudo_list -> pseudo_list id expr_list ';' :
		   '$1' ++ [{name('$2'),'$3'}].

%% ============================================================================
%% Alias definitions
%% ============================================================================

alias_def -> alias id '=' id :
    #alias{line=line('$1'), name=name('$2'), value=name('$4')}.

%% ============================================================================
%% Constant definitions
%% ============================================================================

const_def -> const id '=' expr :
    #const{line=line('$1'), name=name('$2'), expr='$4'}.

%% ============================================================================
%% Include/extend/override
%% ============================================================================

include_def -> include string :
    #include{line=line('$1'), filename=value('$2')}.

extend_def -> extend table id '{' table_entries '}' :
    #extend_table{line=line('$1'), name=name('$3'), entries='$5'}.
extend_def -> extend table id '{' table_entries ',' '}' :
    #extend_table{line=line('$1'), name=name('$3'), entries='$5'}.

override_def -> override opcode opcode_bits '{' opcode_body '}' :
    #override_opcode{line=line('$1'), pattern='$3', body='$5'}.

override_def -> override macro id '(' params ')' '{' stmt_list '}' :
    #override_macro{line=line('$1'), name=name('$3'), params='$5', body='$8'}.

%% ============================================================================
%% Semantic block statements
%% ============================================================================

stmt_list -> stmt : ['$1'].
stmt_list -> stmt_list stmt : '$1' ++ ['$2'].

stmt -> enc '=' opcode_bits ';' : 
	    #op{op='=',line=line('$2'), args=[{id,"enc"},'$3']}.
stmt -> enc_extra '=' opcode_bits ';' : 
	    #op{op='=',line=line('$2'), args=[{id,"enc_extra"},'$3']}.
stmt -> unary_expr '=' expr ';' : 
	    #op{op='=',line=line('$2'), args=['$1','$3']}.
stmt -> postfix_expr ';' : '$1'.

stmt -> 'if' '(' expr ')' stmt :
    {'if', line('$1'), '$3', '$5', []}.
%%stmt -> 'if' '(' expr ')' '{' stmt_list '}' :
%%    {'if', line('$1'), '$3', '$6', []}.

stmt -> 'if' '(' expr ')' stmt 'else' stmt :
    {'if', line('$1'), '$3', '$5', '$7'}.
%%stmt -> 'if' '(' expr ')' stmt 'else' '{' stmt_list '}' :
%%    {'if', line('$1'), '$3', '$4', '$7'}.

%%stmt -> 'if' '(' expr ')' '{' stmt_list '}' 'else' stmt :
%%    {'if', line('$1'), '$3', '$6', '$9'}.
%%stmt -> 'if' '(' expr ')' '{' stmt_list '}' 'else' '{' stmt_list '}' :
%%    {'if', line('$1'), '$3', '$6', '$10'}.

stmt -> 'switch' '(' expr ')' stmt :
    {'switch', line('$1'), '$3', '$5'}.
stmt -> 'case' expr ':' stmt :
    {'case', line('$1'), '$2', '$4'}.
stmt -> 'default' ':' stmt : 
    {'default', line('$1'), '$3'}.
stmt -> 'while' '(' expr ')' stmt :
    {'while', line('$1'), '$3', '$5'}.
%% stmt -> 'while' '(' expr ')' '{' stmt_list '}' :
%%    {'while', line('$1'), '$3', '$6'}.
%% stmt -> 'do' '{' stmt_list '}' while '(' expr ')' ';' :
%%     {'do', line('$1'), '$3', '$7'}.
stmt -> 'do' stmt 'while' '(' expr ')' ';' :
    {'do', line('$1'), '$2', '$5'}.

%%stmt -> 'for' '(' expr ';' expr ';' expr ')' '{' stmt_list '}' :
%%    {'for', line('$1'), '$3', '$5', '$7', '$10'}.

stmt -> 'for' '(' expr ';' expr ';' expr ')' stmt :
    {'for', line('$1'), '$3', '$5', '$7', '$9'}.

stmt -> 'return' expr ';' :
    {'return', line('$1'), '$2'}.
stmt -> 'return' ';' :
    {'return', line('$1'), undefined}.
stmt -> ';' :
    {'empty', line('$1') }.	    
stmt -> '{' stmt_list '}' : {block,line('$1'),'$2'}.

%% fixme: handle comment comment comment stmt as stmt!
stmt -> comment : '$1'.
     
%% ============================================================================
%% Expressions
%% ============================================================================

expr -> cond_expr : '$1'.
expr -> enc '=' opcode_bits : 
	    #op{op='=', line=('$2'),args=[{id, "enc"}, '$3']}.
expr -> enc_extra '=' opcode_bits : 
	    #op{op='=', line=('$2'),args=[{id, "enc_extra"}, '$3']}.
expr -> unary_expr '=' expr : 
	    #op{op='=', line=line('$2'),args=['$1', '$3']}.

expr_list -> expr : ['$1'].
expr_list -> expr_list ',' expr : '$1' ++ ['$3'].

cond_expr -> or_expr : '$1'.
cond_expr -> or_expr '?' expr ':' cond_expr :
		 #op{op='?',line=line('$2'),args=['$1', '$3', '$5']}.

or_expr -> and_expr : '$1'.
or_expr -> or_expr '||' and_expr :
	       #op{op='||',line=line('$2'),args=['$1', '$3']}.

and_expr -> bit_or_expr : '$1'.
and_expr -> and_expr '&&' bit_or_expr :
    #op{op='&&',line=line('$2'),args=['$1', '$3']}.

bit_or_expr -> bit_xor_expr : '$1'.
bit_or_expr -> bit_or_expr '|' bit_xor_expr :
    #op{op='|',line=line('$2'),args=['$1', '$3']}.

bit_xor_expr -> bit_and_expr : '$1'.
bit_xor_expr -> bit_xor_expr '^' bit_and_expr :
    #op{op='^',line=line('$2'),args=['$1', '$3']}.

bit_and_expr -> eq_expr : '$1'.
bit_and_expr -> bit_and_expr '&' eq_expr :
    #op{op='&',line=line('$2'),args=['$1', '$3']}.

eq_expr -> rel_expr : '$1'.
eq_expr -> eq_expr '==' rel_expr :
    #op{op='==',line=line('$2'),args=['$1', '$3']}.
eq_expr -> eq_expr '!=' rel_expr :
    #op{op='!=',line=line('$2'),args=['$1', '$3']}.

rel_expr -> shift_expr : '$1'.
rel_expr -> rel_expr '<' shift_expr :
    #op{op='<',line=line('$2'),args=['$1', '$3']}.
rel_expr -> rel_expr '>' shift_expr :
    #op{op='>',line=line('$2'),args=['$1', '$3']}.
rel_expr -> rel_expr '<=' shift_expr :
    #op{op='<=',line=line('$2'),args=['$1', '$3']}.
rel_expr -> rel_expr '>=' shift_expr :
    #op{op='>=',line=line('$2'),args=['$1', '$3']}.

shift_expr -> add_expr : '$1'.
shift_expr -> shift_expr '<<' add_expr :
    #op{op='<<',line=line('$2'),args=['$1', '$3']}.
shift_expr -> shift_expr '>>' add_expr :
    #op{op='>>',line=line('$2'),args=['$1', '$3']}.

add_expr -> mul_expr : '$1'.
add_expr -> add_expr '+' mul_expr :
    #op{op='+',line=line('$2'),args=['$1', '$3']}.
add_expr -> add_expr '-' mul_expr :
    #op{op='-',line=line('$2'),args=['$1', '$3']}.

mul_expr -> unary_expr : '$1'.
mul_expr -> mul_expr '*' unary_expr :
    #op{op='*',line=line('$2'),args=['$1', '$3']}.
mul_expr -> mul_expr '/' unary_expr :
    #op{op='/',line=line('$2'),args=['$1', '$3']}.
mul_expr -> mul_expr '%' unary_expr :
    #op{op='%',line=line('$2'),args=['$1', '$3']}.

unary_expr -> postfix_expr : '$1'.
unary_expr -> '-' unary_expr :
    #op{op='-',line=line('$1'),args=['$2']}.
unary_expr -> '~' unary_expr :
    #op{op='~',line=line('$1'),args=['$2']}.
unary_expr -> '!' unary_expr :
    #op{op='!',line=line('$1'),args=['$2']}.
unary_expr -> '(' id ')' unary_expr :
    #op{op=cast,line=line('$1'),args=[name('$2'),'$4']}.

postfix_expr -> primary_expr : '$1'.
postfix_expr -> postfix_expr '[' expr ']' :
    {index, '$1', '$3'}.
postfix_expr -> postfix_expr '(' ')' :
    #call{line=line('$2'),func='$1',args=[]}.
postfix_expr -> postfix_expr '(' expr_list ')' :
    #call{line=line('$2'),func='$1',args='$3'}.

%% postfix_expr -> postfix_expr '.' id :
%%     {field, '$1', name('$3')}.
postfix_expr -> postfix_expr '++' :
    #op{op='+++',line=line('$2'),args=['$1']}.
postfix_expr -> postfix_expr '--' :
    #op{op='---',line=line('$2'),args=['$1']}.

primary_expr -> number : '$1'.
%% primary_expr -> id : {id, name('$1')}.
primary_expr -> id : {id, name('$1')}.
primary_expr -> var_ref : {var, name('$1')}.
primary_expr -> table_ref : {table, name('$1')}.
primary_expr -> table_ref '[' expr ']' : {table_lookup, name('$1'), '$3'}.
primary_expr -> table_ref '[' expr ',' expr ']' : {table_lookup, name('$1'), '$3', '$5'}.
primary_expr -> modifier '(' expr ')' : {modifier, name('$1'), '$3'}.
primary_expr -> true : true.
primary_expr -> false : false.
primary_expr -> string : '$1'.
primary_expr -> '(' expr ')' : '$2'.
primary_expr -> '[' expr ']' : {mem, '$2'}.
primary_expr -> number '..' number : {range, '$1', '$3'}.
%% Segment notation uses :: to avoid conflict with ternary operator
primary_expr -> id '::' id : {seg, name('$1'), name('$3')}.
primary_expr -> id '::' '(' expr ')' : {seg, name('$1'), '$4'}.
     
%% Keywords that can be used as identifiers in expressions
primary_expr -> mem : {id, "mem"}.
primary_expr -> reg : {id, "reg"}.
primary_expr -> imm : {id, "imm"}.
primary_expr -> ea  : {id, "ea"}.
primary_expr -> fmt : {id, "fmt"}.
primary_expr -> enc : {id, "enc"}.
primary_expr -> lit : {id, "lit"}.
primary_expr -> signed : {id, "signed"}.
primary_expr -> unsigned : {id, "unsigned"}.

%% ============================================================================
%% Numbers
%% ============================================================================

number -> hexnum : parse_hex(value('$1')).
number -> binnum : parse_bin(value('$1')).
number -> octnum : parse_oct(value('$1')).
number -> decnum : parse_dec(value('$1')).

%% Keywords that can also be used as identifiers in some contexts
id_or_keyword -> id : '$1'.
id_or_keyword -> reg : {id, line('$1'), "reg"}.
id_or_keyword -> mem : {id, line('$1'), "mem"}.
id_or_keyword -> imm : {id, line('$1'), "imm"}.
id_or_keyword -> fmt : {id, line('$1'), "fmt"}.
id_or_keyword -> enc : {id, line('$1'), "enc"}.
id_or_keyword -> ea : {id, line('$1'), "ea"}.
id_or_keyword -> signed : {id, line('$1'), "signed"}.
id_or_keyword -> unsigned : {id, line('$1'), "unsigned"}.
id_or_keyword -> mode : {id, line('$1'), "mode"}.

%% ============================================================================
%% Erlang code
%% ============================================================================

Erlang code.

-include("../include/isa.hrl").

-export([file/1, string/1]).

%% Parse a file
file(Filename) ->
    case isa_scan:file(Filename) of
        {ok, Tokens} ->
            parse(Tokens);
        {error, Reason} ->
            {error, {scan_error, Reason}}
    end.

%% Parse from string
string(Str) ->
    case isa_scan:scan_string(Str) of
        {ok, Tokens} ->
            parse(Tokens);
        {error, Reason} ->
            {error, {scan_error, Reason}}
    end.

%% Helper functions

line({_, Line}) -> Line;
line({_, Line, _}) -> Line.

name({id, _Line, Name}) -> Name;
name({var_ref, _Line, Name}) -> Name;
name({table_ref, _Line, Name}) -> Name;
name({modifier, _Line, Name}) -> Name;
name({_, _Line}) -> undefined.


value({_, _Line, Val}) -> Val.

%% Strip underscores from number strings (used for readability)
strip_underscores(Str) ->
    [C || C <- Str, C =/= $_].

parse_hex([$0, X | Rest]) when X =:= $x; X =:= $X ->
    Num1 = strip_underscores(Rest),
    {num, list_to_integer(Num1, 16), 16, Num1}.

parse_bin([$0, B | Rest]) when B =:= $b; B =:= $B ->
    Num1 = strip_underscores(Rest),
    {num, list_to_integer(Num1, 2), 2, Num1}.

parse_oct([$0 | Rest]) ->
    Num1 = strip_underscores(Rest),
    if Num1 =:= [] ->
	    {num, 0, 8, "0"};
       true ->
	    {num, list_to_integer(Num1,8), 8, [$0|Num1]}
    end.

parse_dec(Str) ->
    Num = strip_underscores(Str),
    {num, list_to_integer(Num), 10, Num}.
