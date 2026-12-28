%% -*- erlang -*-
%% ISA format scanner
%%
%% Lexer for the isa format.
%%

Definitions.

D    = [0-9]
H    = [0-9a-fA-F]
B    = [0-1]
L    = [a-zA-Z_]
WS   = [\s\f\n\r\t\v]
NL   = [\n\r]

Rules.

%% Keywords
version      : {token, {version, TokenLine}}.
revision     : {token, {revision, TokenLine}}.
machine      : {token, {machine, TokenLine}}.
endian       : {token, {endian, TokenLine}}.
wordsize     : {token, {wordsize, TokenLine}}.
addrsize     : {token, {addrsize, TokenLine}}.
little       : {token, {little, TokenLine}}.
big          : {token, {big, TokenLine}}.
table        : {token, {table, TokenLine}}.
mode         : {token, {mode, TokenLine}}.
macro        : {token, {macro, TokenLine}}.
function     : {token, {function, TokenLine}}.
opcode       : {token, {opcode, TokenLine}}.
prefix       : {token, {prefix, TokenLine}}.
pseudo       : {token, {pseudo, TokenLine}}.
alias        : {token, {alias, TokenLine}}.
const        : {token, {const, TokenLine}}.
include      : {token, {include, TokenLine}}.
extend       : {token, {extend, TokenLine}}.
override     : {token, {override, TokenLine}}.
cpu          : {token, {cpu, TokenLine}}.
flag         : {token, {flag, TokenLine}}.
sem          : {token, {sem, TokenLine}}.
where        : {token, {where, TokenLine}}.
when         : {token, {'when', TokenLine}}.
if           : {token, {'if', TokenLine}}.
else         : {token, {'else', TokenLine}}.
switch       : {token, {switch, TokenLine}}.
case         : {token, {'case', TokenLine}}.
default      : {token, {default, TokenLine}}.
for          : {token, {for, TokenLine}}.
while        : {token, {while, TokenLine}}.
do           : {token, {do, TokenLine}}.
return       : {token, {return, TokenLine}}.
true         : {token, {true, TokenLine}}.
false        : {token, {false, TokenLine}}.
expand       : {token, {expand, TokenLine}}.
fmt          : {token, {fmt, TokenLine}}.
% Semantic Types
reg          : {token, {reg, TokenLine}}.
addr         : {token, {addr, TokenLine}}.
mem          : {token, {mem, TokenLine}}.
%% Standard Vocabulary
lit          : {token, {lit, TokenLine}}.
suffix       : {token, {suffix, TokenLine}}.
name         : {token, {name, TokenLine}}.
signed       : {token, {signed, TokenLine}}.
unsigned     : {token, {unsigned, TokenLine}}.
int          : {token, {int, TokenLine}}.
s8           : {token, {s8, TokenLine}}.
s16          : {token, {s16, TokenLine}}.
s32          : {token, {s32, TokenLine}}.
s64          : {token, {s64, TokenLine}}.
u8           : {token, {u8, TokenLine}}.
u16          : {token, {u16, TokenLine}}.
u32          : {token, {u32, TokenLine}}.
u64          : {token, {u64, TokenLine}}.

dst          : {token, {dst, TokenLine}}.
src          : {token, {src, TokenLine}}.
src1         : {token, {src1, TokenLine}}.
src2         : {token, {src2, TokenLine}}.
target       : {token, {target, TokenLine}}.
ea           : {token, {ea, TokenLine}}.
imm          : {token, {imm, TokenLine}}.
disp         : {token, {disp, TokenLine}}.
rel          : {token, {rel, TokenLine}}.
offset       : {token, {offset, TokenLine}}.
cond         : {token, {'cond', TokenLine}}.
base         : {token, {base, TokenLine}}.
index        : {token, {index, TokenLine}}.
scale        : {token, {scale, TokenLine}}.
pc           : {token, {pc, TokenLine}}.
sp           : {token, {sp, TokenLine}}.

%% String literals
"(\\.|[^\"\\])*" :
    S = unescape(lists:sublist(TokenChars, 2, TokenLen - 2)),
    {token, {string, TokenLine, S}}.

%% Single-quoted used as escaped id's (like erlang)
'(\\.|[^'\\])*' :  %% '
    S = unescape(lists:sublist(TokenChars, 2, TokenLen - 2)),
    {token, {id, TokenLine, S}}.

%% Identifiers and special identifiers
\$\{{L}({L}|{D})*\} :
    %% ${name} - expansion variable
    Name = lists:sublist(TokenChars, 3, TokenLen - 3),
    {token, {expand_var, TokenLine, Name}}.

\%{L}({L}|{D})* :
    %% %name - special modifier (like %hi, %lo, %pcrel_hi)
    Name = lists:sublist(TokenChars, 2, TokenLen - 1),
    {token, {modifier, TokenLine, Name}}.

%% a type with a const as size
unsigned:{L}({L}|{D})* :
	{token, {type_const, TokenLine, {unsigned, lists:nthtail(9, TokenChars)}}}.
signed:{L}({L}|{D})* :
	{token, {type_const, TokenLine, {signed, lists:nthtail(7, TokenChars)}}}.
{L}({L}|{D})*:{L}({L}|{D})* :
    %% m:operand, without spaces. With spaces it is as in a ? b : c
    [Inst,Name] = string:split(TokenChars, ":"),
    {token, {mode_ref, TokenLine, {Inst,Name}}}.

{L}({L}|{D})* :
    %% Regular identifier (allowing dots for things like "fence.i")
    {token, {id, TokenLine, TokenChars}}.

%% Numbers (allow underscores for readability, e.g., 0b1011_0100)
0[xX]({H}|_)+      : {token, {hexnum, TokenLine, TokenChars}}.
0[bB]({B}|_)+      : {token, {binnum, TokenLine, TokenChars}}.
0({D}|_)+          : {token, {octnum, TokenLine, TokenChars}}.
{D}({D}|_)*        : {token, {decnum, TokenLine, TokenChars}}.

%% Multi-character operators
==       : {token, {'==', TokenLine}}.
!=       : {token, {'!=', TokenLine}}.
<=       : {token, {'<=', TokenLine}}.
>=       : {token, {'>=', TokenLine}}.
&&       : {token, {'&&', TokenLine}}.
\|\|     : {token, {'||', TokenLine}}.
<<       : {token, {'<<', TokenLine}}.
>>       : {token, {'>>', TokenLine}}.
\+\+     : {token, {'++', TokenLine}}.
--       : {token, {'--', TokenLine}}.
\.\.     : {token, {'..', TokenLine}}.
::       : {token, {'::', TokenLine}}.

%% Single-character operators and punctuation
=        : {token, {'=', TokenLine}}.
:        : {token, {':', TokenLine}}.
;        : {token, {';', TokenLine}}.
,        : {token, {',', TokenLine}}.
\.       : {token, {'.', TokenLine}}.
\(       : {token, {'(', TokenLine}}.
\)       : {token, {')', TokenLine}}.
\[       : {token, {'[', TokenLine}}.
\]       : {token, {']', TokenLine}}.
\{       : {token, {'{', TokenLine}}.
\}       : {token, {'}', TokenLine}}.
\+       : {token, {'+', TokenLine}}.
-        : {token, {'-', TokenLine}}.
\*       : {token, {'*', TokenLine}}.
/        : {token, {'/', TokenLine}}.
\%       : {token, {'%', TokenLine}}.
&        : {token, {'&', TokenLine}}.
\|       : {token, {'|', TokenLine}}.
\^       : {token, {'^', TokenLine}}.
~        : {token, {'~', TokenLine}}.
!        : {token, {'!', TokenLine}}.
<        : {token, {'<', TokenLine}}.
>        : {token, {'>', TokenLine}}.
\?       : {token, {'?', TokenLine}}.

%% Comments (// to end of line) 
//[^\n\r]*         :
  S = lists:sublist(TokenChars, 3, TokenLen - 2),
  {token, {comment, TokenLine, S}}.

%% Whitespace
{WS}+              : skip_token.

%% Newlines - we track these for indentation-sensitive parsing
%% {NL}+              : {token, {newline, TokenLine}}.

Erlang code.

-export([file/1, scan_string/1]).

%% Scan a file
file(Filename) ->
    case file:read_file(Filename) of
        {ok, Bin} ->
            scan_string(binary_to_list(Bin));
        {error, Reason} ->
            {error, Reason}
    end.

%% Scan a string (wrapper around leex-generated string/2)
scan_string(Str) ->
    case string(Str, 1) of
        {ok, Tokens, _EndLine} ->
            {ok, Tokens};
        {error, ErrorInfo, _EndLine} ->
            {error, ErrorInfo}
    end.

%% Unescape string literals
unescape(Str) ->
    unescape(Str, []).

unescape([], Acc) ->
    lists:reverse(Acc);
unescape([$\\, $n | Rest], Acc) ->
    unescape(Rest, [$\n | Acc]);
unescape([$\\, $r | Rest], Acc) ->
    unescape(Rest, [$\r | Acc]);
unescape([$\\, $t | Rest], Acc) ->
    unescape(Rest, [$\t | Acc]);
unescape([$\\, $\\ | Rest], Acc) ->
    unescape(Rest, [$\\ | Acc]);
unescape([$\\, $" | Rest], Acc) ->
    unescape(Rest, [$" | Acc]);
unescape([$\\, $' | Rest], Acc) ->
    unescape(Rest, [$' | Acc]);
unescape([C | Rest], Acc) ->
    unescape(Rest, [C | Acc]).
