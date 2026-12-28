%% -*- erlang -*-
%% ISA format parser
%%
%% Parser for the assembler instruction table format.
%%

Nonterminals
    file
    directive_list directive
    header_directive
    cpu_def cpu_body cpu_stmt reg_decl flag_decl flag_list rid vid
    rid_list option_value
    overlay_list overlay bit_range
    table_def
        table_entries entry table_entry table_id
    mode_def
        mode_list when_clause when_body when_stmt
    macro_def
    opcode_def bit_pattern bit_field bit_options bit_option
        opcode_body opcode_stmt
        operand operand_binding operand_pos mode_field_expr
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
    type number dec
    constraint
    opt_comment
    params
    .

Terminals
    mode_ref type_const
    %% Keywords
    comment
    version revision machine endian wordsize addrsize little big
    table mode macro function opcode prefix pseudo alias const cpu flag
    include extend override
    sem where expand fmt
    'if' 'else' 'when' 'switch' 'case' 'default' 'for' 'while' 'do' 'return'
    true false
    %% Identifiers and literals
    id string %% qstring
    hexnum binnum octnum decnum
    modifier
    %% Operators
    '==' '!=' '<=' '>=' '&&' '||' '<<' '>>' '++' '--' '..' '::'
    '=' ':' ';' ',' '.'
    '(' ')' '[' ']' '{' '}'
    '+' '-' '*' '/' '%' '&' '|' '^' '~' '!' '<' '>' '?'
    reg addr mem
    lit suffix name signed unsigned int
    s8 s16 s32 s64
    u8 u16 u32 u64
    dst src src1 src2
    target ea imm disp rel offset 'cond'
    base index scale pc sp
    .

Rootsymbol file.

%% ============================================================================
%% Top-level file structure
%% ============================================================================

file -> directive_list : '$1'.

directive_list -> directive : ['$1'].
directive_list -> directive_list directive : '$1' ++ ['$2'].

directive -> header_directive ';' : '$1'.
directive -> cpu_def : '$1'.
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
header_directive -> revision '=' string :
    {revision, line('$1'), value('$3')}.
header_directive -> machine '=' id :
    {machine, line('$1'), name('$3')}.
header_directive -> machine '=' string :
    {machine, line('$1'), value('$3')}.
header_directive -> endian '=' little  :
    {endian, line('$1'), little}.
header_directive -> endian '=' big :
    {endian, line('$1'), big}.
header_directive -> wordsize '=' number :
    {wordsize, line('$1'), '$3'}.
header_directive -> addrsize '=' number :
    {addrsize, line('$1'), '$3'}.
%% for the tools, insnsize = 32; hex = "0x";
header_directive -> id '=' option_value :
    {option, line('$1'), name('$1'), '$3'}.

option_value -> number : value_of('$1').
option_value -> string : value('$1').

%% ============================================================================
%% CPU state definitions
%% ============================================================================

cpu_def -> cpu id '{' cpu_body '}' :
    #cpu{line=line('$1'), name=name('$2'), body='$4'}.
cpu_def -> cpu id '{' '}' :
    #cpu{line=line('$1'), name=name('$2')}.

cpu_body -> cpu_stmt : ['$1'].
cpu_body -> cpu_body cpu_stmt : '$1' ++ ['$2'].

cpu_stmt -> reg_decl ';' : '$1'.
cpu_stmt -> flag_decl ';' : '$1'.
cpu_stmt -> comment : '$1'.
%% reg p : u8 { N : 7; ... }  names for some of the bits in a register
cpu_stmt -> reg rid ':' type '{' overlay_list '}' :
    {reg, line('$1'), name('$2'), '$4', '$6'}.

reg_decl -> type reg rid :
    {reg, line('$2'), name('$3'), '$1'}.
reg_decl -> type reg rid ',' rid_list :
    {regs, line('$2'), [name('$3')|'$5'], '$1'}.

rid_list -> rid : [name('$1')].
rid_list -> rid_list ',' rid : '$1' ++ [name('$3')].

overlay_list -> overlay : ['$1'].
overlay_list -> overlay_list overlay : '$1' ++ ['$2'].

%% {overlay, Line, Name, {HighBit,LowBit}, Modifiers}
overlay -> rid ':' bit_range ';' :
    {overlay, line('$1'), name('$1'), '$3', []}.
overlay -> rid ':' bit_range '[' id ']' ';' :
    {overlay, line('$1'), name('$1'), '$3', [name('$5')]}.
overlay -> comment : '$1'.

bit_range -> dec : {'$1', '$1'}.
bit_range -> dec '..' dec : {'$1', '$3'}.

flag_decl -> flag flag_list :
    {flags, line('$1'), '$2'}.

flag_list -> id : [name('$1')].
flag_list -> flag_list ',' id : '$1' ++ [name('$3')].

%% ============================================================================
%% Table definitions
%% ============================================================================

table_def -> table vid '{' table_entries '}' :
    #table{ line=line('$1'), name=name('$2'), entries='$4'}.
table_def -> table vid '{' table_entries ',' '}' :
    #table{ line=line('$1'), name=name('$2'), entries='$4'}.
table_def -> table vid '[' vid ':' number ']' '=' expr ';' :
    {table_of, line('$1'), name('$2'), name('$4'), '$6', '$9'}.
table_def -> table vid '{' '}' :
    #table{ line=line('$1'), name=name('$2') }.

table_entries -> table_entry : ['$1'].
table_entries -> table_entries table_entry : '$1' ++ ['$2'].
table_entries -> table_entries entry : '$1' ++ ['$2'].

table_entry -> entry ',' comment : '$1'#entry{ comment = value('$3') }.
table_entry -> entry ',' : '$1'.
table_entry -> comment : '$1'.
     
entry -> number table_id :
    #entry{ line=line('$2'), key='$1', value=name('$2')}.
entry -> number table_id expr :
    #entry{ line=line('$2'), key='$1', value=name('$2'), expr='$3'}.
entry -> number number :
    #entry{ line=0, key='$1', value='$2'}.

%% Allow reserved words as table entry values
table_id -> vid : '$1'.
table_id -> sp : '$1'.
table_id -> pc : '$1'.
table_id -> reg : '$1'.
table_id -> addr : '$1'.
table_id -> mem : '$1'.

params -> rid : [name('$1')].
params -> params ',' rid : '$1'++[name('$3')].
    
%% ============================================================================
%% Mode definitions
%% ============================================================================

mode_def -> mode id '<<' bit_pattern '>>' '{' '}' :
    #mode{line=line('$1'), name=name('$2'), pattern='$4' }.
mode_def -> mode id '<<' bit_pattern '>>' '{' mode_list '}' :
    #mode{line=line('$1'), name=name('$2'), pattern='$4', body='$7'}.
%% mode mem(mod,rm): fields with these names where the mode is used
mode_def -> mode id '(' params ')' '<<' bit_pattern '>>' '{' mode_list '}' :
    #mode{line=line('$1'), name=name('$2'), pattern='$7', params='$4', body='$10'}.
mode_def -> mode id '(' params ')' '{' mode_list '}' :
    #mode{line=line('$1'), name=name('$2'), params='$4', body='$7'}.
mode_def -> mode id '{' mode_list '}' :
    #mode{line=line('$1'), name=name('$2'), body='$4'}.
mode_def -> mode id '<<' bit_pattern '>>' '(' params ')' '{' mode_list '}' :
    #mode{line=line('$1'), name=name('$2'), pattern='$4', params='$7', body='$10'}.

mode_list -> operand ';' : ['$1'].
mode_list -> fmt '=' string ';' : [{fmt,value('$3')}].
mode_list -> stmt : ['$1'].
mode_list -> when_clause : ['$1'].
mode_list -> mode_list stmt : '$1' ++ ['$2'].
mode_list -> mode_list fmt '=' string ';' : '$1' ++ [{fmt,value('$4')}].
mode_list -> mode_list operand : '$1' ++ ['$2'].
mode_list -> mode_list when_clause : '$1' ++ ['$2'].

%% When clauses for conditional patterns in modes. The first with a condition
%% that is true is used. A clause ends where the next begins, they are not
%% nested: write the conditions with && instead.
%% when <condition>: <body>
when_clause -> 'when' expr ':' when_body :
    {'when', line('$1'), '$2', undefined, '$4'}.
%% when <condition>: <<pattern>> <body>
when_clause -> 'when' expr ':' '<<' bit_pattern '>>' when_body :
    {'when', line('$1'), '$2', '$5', '$7'}.

when_body -> when_stmt : ['$1'].
when_body -> when_body when_stmt : '$1' ++ ['$2'].

when_stmt -> stmt : '$1'.
when_stmt -> operand ';' : '$1'.
when_stmt -> fmt '=' string ';' : {fmt,value('$3')}.

%% ============================================================================
%% Macro definitions
%% ============================================================================

macro_def -> function id '(' ')' '{' stmt_list '}' :
    #macro{line=line('$1'), name=name('$2'), params=[], body='$6', function=true}.
macro_def -> function id '(' params ')' '{' stmt_list '}' :
    #macro{line=line('$1'), name=name('$2'), params='$4', body='$7', function=true}.
macro_def -> macro id '(' ')' '{' stmt_list '}' :
    #macro{line=line('$1'), name=name('$2'), params=[], body='$6'}.
macro_def -> macro id '(' params ')' '{' stmt_list '}' :
    #macro{line=line('$1'), name=name('$2'), params='$4', body='$7'}.

%% ============================================================================
%% Opcode definitions
%% ============================================================================

opcode_def -> opcode '<<' bit_pattern '>>' '{' opcode_body '}' :
    #opcode{ line=line('$1'), pattern='$3', body='$6'}.
opcode_def -> opcode '<<' bit_pattern '>>' '{' constraint opcode_body '}' :
    #opcode{ line=line('$1'), pattern='$3', constraint='$6', body='$7'}.

bit_pattern -> bit_field : ['$1'].
bit_pattern -> bit_pattern ',' bit_field : '$1' ++ ['$3'].

bit_field -> number : {'$1', {num,8,10,"8"}, []}.
bit_field -> number ':' number : {'$1', '$3', []}.
bit_field -> number ':' number '/' bit_options : {'$1', '$3', '$5'}.
bit_field -> rid ':' number : {name('$1'), '$3', []}.
bit_field -> rid ':' number '/' bit_options : {name('$1'), '$3', '$5'}.
bit_field -> id : {mode, name('$1'), undefined}.
bit_field -> id id : {mode, name('$1'), name('$2')}.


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

opcode_stmt -> where expr ';' :
    {where, line('$1'), '$2'}.
opcode_stmt -> name id ';' :
    {name, line('$1'), name('$2')}.
opcode_stmt -> name src ';' :
    {name, line('$1'), "src"}.
opcode_stmt -> name dst ';' :
    {name, line('$1'), "dst"}.
opcode_stmt -> name int ';' :
    {name, line('$1'), "int"}.
opcode_stmt -> fmt '=' string ';' : {fmt,value('$3')}.
opcode_stmt -> name vid '[' mode_ref ']'  ';' :
    {name, line('$1'), {lookup, name('$2'), {var, element(1,value('$4')) ++ "." ++
						 element(2,value('$4'))}}}.
opcode_stmt -> name vid '[' vid ']'  ';' :
    {name, line('$1'), {lookup, name('$2'), {var, name('$4')}}}.

opcode_stmt -> operand  ';' : '$1'.
opcode_stmt -> operand_binding ';' : '$1'.
opcode_stmt -> id '=' expr  ';' :
    {property, line('$1'), name('$1'), '$3'}.

%% v0 style: kind var or kind table[index] - e.g., imm16 iv; reg16 reg16[r];
opcode_stmt -> id id ';' :
    {operand_v0, name('$1'), {id, name('$2')}}.
opcode_stmt -> lit number ';' :
    {operand_v0, "lit", '$2'}.
opcode_stmt -> id id '[' expr ']' ';' :
    {operand_v0, name('$1'), {lookup, name('$2'), '$4'}}.
opcode_stmt -> id id '[' expr ',' expr ']' ';' :
    {operand_v0, name('$1'), {lookup, name('$2'), ['$4', '$6']}}.

opcode_stmt -> suffix vid ';' :
    {suffix, line('$1'), {var, name('$2')}}.
opcode_stmt -> suffix vid '[' vid ']'  ';' :
    {suffix, line('$1'), {lookup, {var,name('$2')}, {var, name('$4')}}}.
opcode_stmt -> suffix '.' id id ';' :
    {suffix, line('$1'), name('$3'), {var, name('$4')}}.
opcode_stmt -> suffix '.' id id '[' expr ']'  ';' :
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

%% Specific operand types (old v0 style)
operand -> type mem  expr : {operand, mem, '$1', '$3'}.
operand -> type mem '[' expr ',' id ']' :
	       {operand, mem, '$1', {ind,['$4',{id,name('$6')}]}}.
operand -> type mem '[' expr ']' ',' id :
	       {operand, mem, '$1', {ind,'$4'}, {id,name('$7')}}.
operand -> type imm  expr : {operand, imm, '$1', '$3'}.
operand -> type disp expr : {operand, disp, '$1', '$3'}.

operand -> type addr expr : {operand, addr, '$1', '$3'}.
operand -> type lit  expr : {operand, lit, '$1', '$3'}.
operand -> reg id         : {operand, reg, {id, name('$2')}}.
operand -> reg id '+'     : {operand, reg, {id, name('$2')++"+"}}.
operand -> reg id '[' id ']' :
	       {operand, reg, {lookup, name('$2'), {id, name('$4')}}}.

%% v1 mode exports: kind name = expr or type kind name = expr
%% The kind keyword (mem/reg/addr) distinguishes from regular assignments
%% e.g., mem operand = mem8[ea];
%%       u16 addr ea = v;

%% With type prefix and regular identifier
operand -> type addr id '=' expr : {operand, addr, '$1', name('$3'), '$5'}.
operand -> type mem id '=' expr : {operand, mem, '$1', name('$3'), '$5'}.
operand -> type imm id '=' expr : {operand, imm, '$1', name('$3'), '$5'}.
operand -> type disp id '=' expr : {operand, disp, '$1', name('$3'), '$5'}.
operand -> type rel id '=' expr : {operand, rel, '$1', name('$3'), '$5'}.
operand -> type reg id '=' expr : {operand, reg, '$1', name('$3'), '$5'}.

%% With type prefix and 'ea' keyword as name (special case)
operand -> type addr ea '=' expr : {operand, addr, '$1', "ea", '$5'}.

%% Kind keyword also serves as the name (e.g., s8 disp = d;)
operand -> type disp '=' expr : {operand, disp, '$1', "disp", '$4'}.
operand -> type addr '=' expr : {operand, addr, '$1', "addr", '$4'}.
operand -> type rel '=' expr : {operand, rel, '$1', "rel", '$4'}.

%% Local variable declaration: type name = expr (e.g., unsigned:4 nbits = count;)
operand -> type vid '=' expr : {local, '$1', name('$2'), '$4'}.

%% Without type prefix - kind keyword starts the rule
operand -> mem id '=' expr : {operand, mem, undefined, name('$2'), '$4'}.
operand -> reg id '=' expr : {operand, reg, undefined, name('$2'), '$4'}.
operand -> addr id '=' expr : {operand, addr, undefined, name('$2'), '$4'}.
operand -> addr ea '=' expr : {operand, addr, undefined, "ea", '$4'}.
operand -> addr target '=' expr : {operand, addr, undefined, "target", '$4'}.


%% ============================================================================
%% Operand bindings (src/dst declarations in opcode body)
%% ============================================================================

%% src m:operand - bind mode field to operand position
operand_binding -> operand_pos mode_field_expr :
    {operand_binding, line('$1'), '$1', '$2'}.

%% src reg16[m:r] - bind table lookup with mode field to operand position
operand_binding -> operand_pos id '[' mode_field_expr ']' :
    {operand_binding, line('$1'), '$1', {lookup, name('$2'), '$4'}}.

%% src reg16[r] - bind table lookup with pattern var to operand position
operand_binding -> operand_pos id '[' vid ']' :
    {operand_binding, line('$1'), '$1', {lookup, name('$2'), {id, name('$4')}}}.

%% src imm - bind pattern variable to operand position (or register name)
operand_binding -> operand_pos vid :
    {operand_binding, line('$1'), '$1', {id, name('$2')}}.

%% src mem8[ds::addr] - bind memory expression to operand position
operand_binding -> operand_pos mem '[' expr ']' :
    {operand_binding, line('$1'), '$1', {mem, '$4'}}.
operand_binding -> operand_pos id '[' expr ']' :
    {operand_binding, line('$1'), '$1', {mem, name('$2'), '$4'}}.

%% Operand position keywords
operand_pos -> dst : {dst, line('$1')}.
operand_pos -> src : {src, line('$1')}.
operand_pos -> src1 : {src1, line('$1')}.
operand_pos -> src2 : {src2, line('$1')}.
operand_pos -> target : {target, line('$1')}.

%% Mode field access: m:operand, m:r, m:ea, m:mod
mode_field_expr -> mode_ref :
    {mode_field, element(1,value('$1')), element(2,value('$1'))}.

%% operand type
type -> s8  : {signed,8}.
type -> s16 : {signed,16}.
type -> s32 : {signed,32}.
type -> s64 : {signed,64}.
type -> u8  : {unsigned,8}.
type -> u16 : {unsigned,16}.
type -> u32 : {unsigned,32}.
type -> u64 : {unsigned,64}.
type -> unsigned ':' dec : {unsigned,'$3'}.
type -> signed ':' dec : {signed,'$3'}.
%% a const, see isa:model/1
type -> type_const : {element(1,value('$1')),{const,element(2,value('$1'))}}.
    
%% ============================================================================
%% Prefix definitions
%% ============================================================================

prefix_def -> prefix number '{' prefix_body '}' :
    #prefix{ line=line('$1'), pattern=[{'$2',8}], body='$4'}.
prefix_def -> prefix '<<' bit_pattern '>>' '{' prefix_body '}' :
    #prefix{ line=line('$1'), pattern='$3', body='$6'}.

prefix_body -> prefix_stmt : ['$1'].
prefix_body -> prefix_body prefix_stmt : '$1' ++ ['$2'].

prefix_stmt -> id '=' expr ';' : {name('$1'), '$3'}.
prefix_stmt -> name id ';' : {name, name('$2')}.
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
pseudo_def -> pseudo id pseudo_params '{' constraint ';' pseudo_body '}' :
    #pseudo{ line=line('$1'), name=name('$2'), params='$3', 
	     constraint='$5', body='$7'}.

pseudo_params -> rid : [{var,name('$1')}].
pseudo_params -> pseudo_params ',' rid : '$1' ++ [{var,name('$3')}].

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

alias_def -> alias rid '=' rid :
    #alias{line=line('$1'), name=name('$2'), value=name('$4')}.
alias_def -> alias rid rid :
    #alias{line=line('$1'), name=name('$2'), value=name('$3')}.

%% ============================================================================
%% Constant definitions
%% ============================================================================

const_def -> const id '=' expr :
    #const{line=line('$1'), name=name('$2'), expr='$4'}.

%% ============================================================================
%% Include/extend/override
%% ============================================================================

include_def -> include string ';' :
    #include{line=line('$1'), filename=value('$2')}.
include_def -> include string :
    #include{line=line('$1'), filename=value('$2')}.

%% extend reg ax : u32 as eax { eax : 31..0; }
extend_def -> extend reg rid ':' type id rid '{' overlay_list '}' :
    {extend_reg, line('$1'), name('$3'), '$5', name('$7'), '$9'}.
extend_def -> extend cpu id '{' cpu_body '}' :
    #cpu{line=line('$1'), name=name('$3'), body='$5'}.
extend_def -> extend table vid '{' table_entries '}' :
    #extend_table{line=line('$1'), name=name('$3'), entries='$5'}.
extend_def -> extend table vid '{' table_entries ',' '}' :
    #extend_table{line=line('$1'), name=name('$3'), entries='$5'}.

override_def -> override opcode '<<' bit_pattern '>>' '{' opcode_body '}' :
    #override_opcode{line=line('$1'), pattern='$4', body='$7'}.

override_def -> override macro id '(' params ')' '{' stmt_list '}' :
    #override_macro{line=line('$1'), name=name('$3'), params='$5', body='$8'}.

%% ============================================================================
%% Semantic block statements
%% ============================================================================

stmt_list -> stmt : ['$1'].
stmt_list -> stmt_list stmt : '$1' ++ ['$2'].

stmt -> unary_expr '=' expr ';' : 
	    #op{op='=',line=line('$2'), args=['$1','$3']}.
stmt -> postfix_expr ';' : '$1'.

stmt -> 'if' '(' expr ')' stmt :
    {'if', line('$1'), '$3', '$5', []}.
stmt -> 'if' '(' expr ')' stmt 'else' stmt :
    {'if', line('$1'), '$3', '$5', '$7'}.
stmt -> 'switch' '(' expr ')' stmt :
    {'switch', line('$1'), '$3', '$5'}.
stmt -> 'case' expr ':' stmt :
    {'case', line('$1'), '$2', '$4'}.
stmt -> 'default' ':' stmt : 
    {'default', line('$1'), '$3'}.
stmt -> 'while' '(' expr ')' stmt :
    {'while', line('$1'), '$3', '$5'}.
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
unary_expr -> '(' type ')' unary_expr :
    #op{op=cast,line=line('$1'),args=['$2','$4']}.

postfix_expr -> primary_expr : '$1'.
postfix_expr -> postfix_expr '[' expr ']' : {index, '$1', '$3'}.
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
primary_expr -> rid : {id, name('$1')}.
primary_expr -> mode_field_expr : '$1'.
%% primary_expr -> pc : {id, "pc"}.
%% primary_expr -> sp : {id, "sp"}.
%% primary_expr -> ea : {id, "ea"}.
%% primary_expr -> mem : {id, "mem"}.
%% primary_expr -> src : {id, "src"}.
%% primary_expr -> dst : {id, "dst"}.
%% primary_expr -> src1 : {id, "src1"}.
%% primary_expr -> src2 : {id, "src2"}.
%% primary_expr -> disp : {id, "disp"}.
%% primary_expr -> addr : {id, "addr"}.
%% primary_expr -> imm : {id, "imm"}.
%% primary_expr -> reg : {id, "reg"}.
%% primary_expr -> rel : {id, "rel"}.

primary_expr -> modifier '(' expr ')' : {modifier, name('$1'), '$3'}.
primary_expr -> true : true.
primary_expr -> false : false.
primary_expr -> string : '$1'.
primary_expr -> '(' expr ')' : '$2'.
primary_expr -> '[' expr ']' : {mem, '$2'}.
primary_expr -> number '..' number : {range, '$1', '$3'}.
%% Segment notation uses :: to avoid conflict with ternary operator
primary_expr -> id '::' rid : {seg, name('$1'), name('$3')}.
primary_expr -> id '::' '(' expr ')' : {seg, name('$1'), '$4'}.
     
%% ============================================================================
%% Numbers
%% ============================================================================

number -> hexnum : parse_hex(value('$1')).
number -> binnum : parse_bin(value('$1')).
number -> octnum : parse_oct(value('$1')).
number -> decnum : parse_dec(value('$1')).

dec -> decnum : parse_dec(value('$1')).

%% Keywords that are identifiers wherever they are not something else
vid -> id : '$1'.
vid -> offset : {id, line('$1'), "offset"}.
vid -> 'cond' : {id, line('$1'), "cond"}.
vid -> base : {id, line('$1'), "base"}.
vid -> index : {id, line('$1'), "index"}.
vid -> scale : {id, line('$1'), "scale"}.
vid -> target : {id, line('$1'), "target"}.
vid -> imm : {id, line('$1'), "imm"}.
vid -> disp : {id, line('$1'), "disp"}.

%% Keywords that can also be used as identifiers in some contexts
rid -> vid : '$1'.
rid -> sp  : {id, line('$1'), "sp"}.
rid -> pc  : {id, line('$1'), "pc"}.
rid -> ea  : {id, line('$1'), "ea"}.
rid -> src : {id, line('$1'), "src"}.
rid -> dst : {id, line('$1'), "dst"}.
rid -> src1 : {id, line('$1'), "src1"}.
rid -> src2 : {id, line('$1'), "src2"}.
rid -> addr : {id, line('$1'), "addr"}.
rid -> mem : {id, line('$1'), "mem"}.
rid -> reg : {id, line('$1'), "reg"}.
rid -> rel : {id, line('$1'), "rel"}.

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
name({modifier, _Line, Name}) -> Name;
name({Atom, _Line}) when is_atom(Atom) -> atom_to_list(Atom);
name({_, _Line}) -> undefined.

value({_, _Line, Val}) -> Val.

value_of({num,N,_,_}) -> N.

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
