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
machine      : {token, {machine, TokenLine}}.
endian       : {token, {endian, TokenLine}}.
wordsize     : {token, {wordsize, TokenLine}}.
addrsize     : {token, {addrsize, TokenLine}}.
little       : {token, {little, TokenLine}}.
big          : {token, {big, TokenLine}}.
table        : {token, {table, TokenLine}}.
mode         : {token, {mode, TokenLine}}.
macro        : {token, {macro, TokenLine}}.
opcode       : {token, {opcode, TokenLine}}.
prefix       : {token, {prefix, TokenLine}}.
pseudo       : {token, {pseudo, TokenLine}}.
alias        : {token, {alias, TokenLine}}.
const        : {token, {const, TokenLine}}.
include      : {token, {include, TokenLine}}.
extend       : {token, {extend, TokenLine}}.
override     : {token, {override, TokenLine}}.
sem          : {token, {sem, TokenLine}}.
where        : {token, {where, TokenLine}}.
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
signed       : {token, {signed, TokenLine}}.
unsigned     : {token, {unsigned, TokenLine}}.
expand       : {token, {expand, TokenLine}}.
enc          : {token, {enc, TokenLine}}.
enc_extra    : {token, {enc_extra, TokenLine}}.
fmt          : {token, {fmt, TokenLine}}.
ea           : {token, {ea, TokenLine}}.
cycles       : {token, {cycles, TokenLine}}.
bytes        : {token, {bytes, TokenLine}}.
flags        : {token, {flags, TokenLine}}.
reg          : {token, {reg, TokenLine}}.
mem          : {token, {mem, TokenLine}}.
imm          : {token, {imm, TokenLine}}.
lit          : {token, {lit, TokenLine}}.
suffix       : {token, {suffix, TokenLine}}.
name         : {token, {name, TokenLine}}.

%% String literals
"(\\.|[^\"\\])*" :
    S = unescape(lists:sublist(TokenChars, 2, TokenLen - 2)),
    {token, {string, TokenLine, S}}.

%% Single-quoted used as escaped id's (like erlang)
'(\\.|[^'\\])*' :
    S = unescape(lists:sublist(TokenChars, 2, TokenLen - 2)),
    {token, {id, TokenLine, S}}.

%% Identifiers and special identifiers
\$\{{L}({L}|{D})*\} :
    %% ${name} - expansion variable
    Name = lists:sublist(TokenChars, 3, TokenLen - 3),
    {token, {expand_var, TokenLine, Name}}.

\${L}({L}|{D})* :
    %% $name - simple variable reference
    Name = lists:sublist(TokenChars, 2, TokenLen - 1),
    {token, {var_ref, TokenLine, Name}}.

\%{L}({L}|{D})* :
    %% %name - special modifier (like %hi, %lo, %pcrel_hi)
    Name = lists:sublist(TokenChars, 2, TokenLen - 1),
    {token, {modifier, TokenLine, Name}}.

@{L}({L}|{D})* :
    %% @name - table/mode reference
    Name = lists:sublist(TokenChars, 2, TokenLen - 1),
    {token, {table_ref, TokenLine, Name}}.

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
->       : {token, {'->', TokenLine}}.
\.\.\.   : {token, {'...', TokenLine}}.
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
#        : {token, {'#', TokenLine}}.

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

%% Filter out consecutive newlines and leading newlines, keep one trailing
%% filter_tokens(Tokens) ->
%%     filter_tokens(Tokens, []).

%% filter_tokens([], Acc) ->
%%     %% Keep one trailing newline if we have content
%%     Result = lists:reverse(drop_extra_trailing_newlines(Acc)),
%%     ensure_trailing_newline(Result);
%% filter_tokens([{newline, _} | Rest], []) ->
%%     %% Skip leading newlines
%%     filter_tokens(Rest, []);
%% filter_tokens([{newline, _} | Rest], [{newline, _} | _] = Acc) ->
%%     %% Skip consecutive newlines
%%     filter_tokens(Rest, Acc);
%% filter_tokens([Token | Rest], Acc) ->
%%     filter_tokens(Rest, [Token | Acc]).

%% drop_extra_trailing_newlines([{newline, _}, {newline, _} | Rest]) ->
%%     drop_extra_trailing_newlines([{newline, 0} | Rest]);
%% drop_extra_trailing_newlines(Tokens) ->
%%     Tokens.

%% ensure_trailing_newline([]) -> [];
%% ensure_trailing_newline(Tokens) ->
%%     case lists:last(Tokens) of
%%         {newline, _} -> Tokens;
%%         _ -> Tokens ++ [{newline, 0}]
%%     end.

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
