%%% @author Tony Rogvall <tony@rogvall.se>
%%% @copyright (C) 2026, Tony Rogvall
%%% @doc
%%%    Floating point for the simulators, fadd(64,a,b) and the others in a sem
%%%    block. Numbers are bits, in 16, 32 or 64 bits (IEEE 754). They are
%%%    calculated with integers: Erlang has no infinity and no NaN, and the
%%%    result is to be the same in all bits as in the processor.
%%%
%%%    Rounding is to nearest, ties to even, where nothing else is said. With
%%%    a mode as last argument the result is Flags bsl N + Bits, where Flags is
%%%    1 inexact, 2 underflow, 4 overflow, 8 division by zero, 16 invalid.
%%%
%%%    Style is x86, arm or riscv, option float in the description. They differ
%%%    in what NaN is the result, in what is too large for an integer, and in
%%%    when a small number is an underflow.
%%% @end

-module(isa_float).

-export([add/4, sub/4, mul/4, divide/4, sqrt/3, fma/5, compare/4]).
-export([add/5, sub/5, mul/5, divide/5, sqrt/4, fma/6, compare/5]).
-export([min/4, max/4, minnm/4, maxnm/4, minnm/5, maxnm/5]).
-export([convert/4, from_int/4, to_int/7, round/4]).
-export([convert/5, from_int/5, to_int_flags/7]).

-type style() :: x86 | arm | riscv.
-type size() :: 16 | 32 | 64.
-type bits() :: non_neg_integer().
%% 0 to nearest, ties to even, 1 up, 2 down, 3 to zero, 4 to nearest, ties away,
%% 5 to odd: the last bit is 1 when it is inexact
-type mode() :: 0..5.
-type with_flags() :: non_neg_integer().

-define(INEXACT, 1).
-define(UNDERFLOW, 2).
-define(OVERFLOW, 4).
-define(ZERODIVIDE, 8).
-define(INVALID, 16).

%% The functions with _ after the name give {Bits,Flags}
value({V,_}) -> V.
flags(N, {V,Flags}) -> (Flags bsl N) bor V.

-spec add(style(), size(), bits(), bits()) -> bits().
add(Style, N, A, B) -> value(add_(Style, N, A, B, 0)).
-spec add(style(), size(), bits(), bits(), mode()) -> with_flags().
add(Style, N, A, B, Mode) -> flags(N, add_(Style, N, A, B, Mode)).

add_(Style, N, A, B, Mode) ->
    case {unpack(N, A),unpack(N, B)} of
	{X,Y} when element(1, X) =:= nan; element(1, Y) =:= nan ->
	    nan(Style, N, [A,B]);
	{{inf,S},{inf,S}} -> {A,0};
	{{inf,_},{inf,_}} -> default(Style, N);
	{{inf,_},_} -> {A,0};
	{_,{inf,_}} -> {B,0};
	{{S,0,_},{S,0,_}} -> {A,0};
	{X,Y} -> pack_sum(Style, N, sum(X, Y), Mode)
    end.

%% A sum that is 0 is -0 only when rounding is down
pack_sum(_, N, {0,_}, Mode) -> {zero(N, if Mode =:= 2 -> 1; true -> 0 end),0};
pack_sum(Style, N, {M,E}, Mode) -> pack(Style, N, sign(M), abs(M), E, false, Mode).

sub(Style, N, A, B) -> value(sub_(Style, N, A, B, 0)).
sub(Style, N, A, B, Mode) -> flags(N, sub_(Style, N, A, B, Mode)).

sub_(Style, N, A, B, Mode) ->
    case unpack(N, B) of
	{nan,_} -> nan(Style, N, [A,B]);
	_ -> add_(Style, N, A, negate(N, B), Mode)
    end.

mul(Style, N, A, B) -> value(mul_(Style, N, A, B, 0)).
mul(Style, N, A, B, Mode) -> flags(N, mul_(Style, N, A, B, Mode)).

mul_(Style, N, A, B, Mode) ->
    case {unpack(N, A),unpack(N, B)} of
	{X,Y} when element(1, X) =:= nan; element(1, Y) =:= nan ->
	    nan(Style, N, [A,B]);
	{{inf,_},{_,0,_}} -> default(Style, N);
	{{_,0,_},{inf,_}} -> default(Style, N);
	{X,Y} when element(1, X) =:= inf; element(1, Y) =:= inf ->
	    {inf(N, sign_of(N, A) bxor sign_of(N, B)),0};
	{{S1,M1,E1},{S2,M2,E2}} ->
	    pack(Style, N, S1 bxor S2, M1*M2, E1+E2, false, Mode)
    end.

divide(Style, N, A, B) -> value(divide_(Style, N, A, B, 0)).
divide(Style, N, A, B, Mode) -> flags(N, divide_(Style, N, A, B, Mode)).

divide_(Style, N, A, B, Mode) ->
    S = sign_of(N, A) bxor sign_of(N, B),
    case {unpack(N, A),unpack(N, B)} of
	{X,Y} when element(1, X) =:= nan; element(1, Y) =:= nan ->
	    nan(Style, N, [A,B]);
	{{inf,_},{inf,_}} -> default(Style, N);
	{{_,0,_},{_,0,_}} -> default(Style, N);
	{{inf,_},_} -> {inf(N, S),0};
	{_,{inf,_}} -> {zero(N, S),0};
	{_,{_,0,_}} -> {inf(N, S),?ZERODIVIDE};
	{{_,0,_},_} -> {zero(N, S),0};
	{{_,M1,E1},{_,M2,E2}} ->
	    {P,_} = format(N),
	    K = max(0, P + 3 + bits(M2) - bits(M1)),
	    X = M1 bsl K,
	    pack(Style, N, S, X div M2, E1-K-E2, X rem M2 =/= 0, Mode)
    end.

-spec sqrt(style(), size(), bits()) -> bits().
sqrt(Style, N, A) -> value(sqrt_(Style, N, A, 0)).
sqrt(Style, N, A, Mode) -> flags(N, sqrt_(Style, N, A, Mode)).

sqrt_(Style, N, A, Mode) ->
    case unpack(N, A) of
	{nan,_} -> nan(Style, N, [A]);
	{_,0,_} -> {A,0};
	{inf,0} -> {A,0};
	{0,M,E} ->
	    {P,_} = format(N),
	    K0 = max(0, 2*P + 6 - bits(M)),
	    K = K0 + ((E - K0) band 1),
	    X = M bsl K,
	    R = isqrt(X, 1 bsl ((bits(X) + 1) div 2)),
	    pack(Style, N, 0, R, (E - K) div 2, R*R =/= X, Mode);
	_ -> default(Style, N)
    end.

%% The largest R with R*R =< X, from one that is not less
isqrt(X, R) ->
    case (R + X div R) div 2 of
	R1 when R1 < R -> isqrt(X, R1);
	_ -> R
    end.

%% A*B + C, rounded once
-spec fma(style(), size(), bits(), bits(), bits()) -> bits().
fma(Style, N, A, B, C) -> value(fma_(Style, N, A, B, C, 0)).
fma(Style, N, A, B, C, Mode) -> flags(N, fma_(Style, N, A, B, C, Mode)).

fma_(Style, N, A, B, C, Mode) ->
    S = sign_of(N, A) bxor sign_of(N, B),
    case {unpack(N, A),unpack(N, B),unpack(N, C)} of
	{X,Y,Z} when element(1, X) =:= nan; element(1, Y) =:= nan;
		     element(1, Z) =:= nan ->
	    Invalid = case {X,Y} of
			  {{inf,_},{_,0,_}} -> true;
			  {{_,0,_},{inf,_}} -> true;
			  _ -> false
		      end,
	    case Style of
		arm when Invalid ->
		    case signalling(N, C) of
			true -> {quiet(N, C),?INVALID};
			false -> default(Style, N)
		    end;
		arm -> nan(Style, N, [C,A,B]);
		riscv when Invalid -> default(Style, N);
		_ -> nan(Style, N, [A,B,C])
	    end;
	{{inf,_},{_,0,_},_} -> default(Style, N);
	{{_,0,_},{inf,_},_} -> default(Style, N);
	{X,Y,Z} when element(1, X) =:= inf; element(1, Y) =:= inf ->
	    case Z of
		{inf,S1} when S1 =/= S -> default(Style, N);
		_ -> {inf(N, S),0}
	    end;
	{_,_,{inf,_}} -> {C,0};
	{{_,M1,E1},{_,M2,E2},{S3,M3,E3}} ->
	    case sum({S,M1*M2,E1+E2}, {S3,M3,E3}) of
		{0,_} when M3 =:= 0, S =:= S3 -> {zero(N, S),0};
		Sum -> pack_sum(Style, N, Sum, Mode)
	    end
    end.

%% 0 equal, 1 less, 2 greater, 3 one of them is NaN
-spec compare(style(), size(), bits(), bits()) -> 0..3.
compare(_, N, A, B) ->
    case is_nan(N, A) orelse is_nan(N, B) of
	true -> 3;
	false ->
	    case {order(N, A),order(N, B)} of
		{X,X} -> 0;
		{X,Y} when X < Y -> 1;
		_ -> 2
	    end
    end.

%% All NaN are invalid when Any is 1, only the signalling when it is 0
-spec compare(style(), size(), bits(), bits(), 0|1) -> with_flags().
compare(Style, N, A, B, Any) ->
    V = compare(Style, N, A, B),
    Invalid = V =:= 3 andalso
	(Any =:= 1 orelse signalling(N, A) orelse signalling(N, B)),
    flags(N, {V,if Invalid -> ?INVALID; true -> 0 end}).

%% The bits are in the same order as the numbers
order(N, A) ->
    M = A band ((1 bsl (N-1)) - 1),
    case sign_of(N, A) of 0 -> M; 1 -> -M end.

%% As in arm: -0 is less than 0, and NaN with anything is NaN
min(Style, N, A, B) ->
    case compare(Style, N, A, B) of
	3 -> value(nan(Style, N, [A,B]));
	0 -> A bor B;
	1 -> A;
	2 -> B
    end.

max(Style, N, A, B) ->
    case compare(Style, N, A, B) of
	3 -> value(nan(Style, N, [A,B]));
	0 -> A band B;
	1 -> B;
	2 -> A
    end.

%% A number is better than a quiet NaN. In riscv than all NaN
minnm(Style, N, A, B) -> value(number(fun min/4, Style, N, A, B)).
maxnm(Style, N, A, B) -> value(number(fun max/4, Style, N, A, B)).
minnm(Style, N, A, B, _) -> flags(N, number(fun min/4, Style, N, A, B)).
maxnm(Style, N, A, B, _) -> flags(N, number(fun max/4, Style, N, A, B)).

number(F, Style, N, A, B) ->
    Signalling = signalling(N, A) orelse signalling(N, B),
    Invalid = if Signalling -> ?INVALID; true -> 0 end,
    case {is_nan(N, A),is_nan(N, B)} of
	{true,true} -> nan(Style, N, [A,B]);
	{true,false} when not Signalling; Style =:= riscv -> {B,Invalid};
	{false,true} when not Signalling; Style =:= riscv -> {A,Invalid};
	{false,false} -> {F(Style, N, A, B),0};
	_ -> nan(Style, N, [A,B])
    end.

%% To another size
-spec convert(style(), size(), size(), bits()) -> bits().
convert(Style, From, To, A) -> value(convert_(Style, From, To, A, 0)).
convert(Style, From, To, A, Mode) -> flags(To, convert_(Style, From, To, A, Mode)).

convert_(Style, From, To, A, Mode) ->
    case unpack(From, A) of
	{nan,_} when Style =:= riscv -> {_,Flags} = nan(Style, From, [A]),
					{element(1, default(Style, To)),Flags};
	{nan,S} ->
	    %% the first bits are kept
	    {P1,_} = format(From),
	    {P2,_} = format(To),
	    Fraction = A band ((1 bsl (P1-1)) - 1),
	    {quiet(To, inf(To, S) bor
		       if P2 > P1 -> Fraction bsl (P2-P1);
			  true -> Fraction bsr (P1-P2)
		       end),
	     case signalling(From, A) of true -> ?INVALID; false -> 0 end};
	{inf,S} -> {inf(To, S),0};
	{S,0,_} -> {zero(To, S),0};
	{S,M,E} -> pack(Style, To, S, M, E, false, Mode)
    end.

%% Int / 2^Fraction
-spec from_int(style(), size(), integer(), integer()) -> bits().
from_int(Style, N, Int, Fraction) -> value(from_int_(Style, N, Int, Fraction, 0)).
from_int(Style, N, Int, Fraction, Mode) ->
    flags(N, from_int_(Style, N, Int, Fraction, Mode)).

from_int_(Style, N, Int, Fraction, Mode) ->
    pack(Style, N, sign(Int), abs(Int), -Fraction, false, Mode).

%% A * 2^Fraction as an integer with Bits bits. What does not fit is the
%% nearest there is in arm and riscv, and the lowest in x86
-spec to_int(style(), size(), bits(), integer(), mode(), integer(), 0|1) -> integer().
to_int(Style, N, A, Fraction, Mode, Bits, Signed) ->
    value(to_int_(Style, N, A, Fraction, Mode, Bits, Signed)).
%% The flags are above Bits
to_int_flags(Style, N, A, Fraction, Mode, Bits, Signed) ->
    {V,Flags} = to_int_(Style, N, A, Fraction, Mode, Bits, Signed),
    flags(Bits, {V band ((1 bsl Bits) - 1),Flags}).

to_int_(Style, N, A, Fraction, Mode, Bits, Signed) ->
    {Low,High} = case Signed of
		     1 -> {-(1 bsl (Bits-1)), (1 bsl (Bits-1)) - 1};
		     0 -> {0, (1 bsl Bits) - 1}
		 end,
    case unpack(N, A) of
	{nan,_} when Style =:= arm -> {0,?INVALID};
	{nan,_} when Style =:= riscv -> {High,?INVALID};
	{X,_} when Style =:= x86, X =:= nan; Style =:= x86, X =:= inf ->
	    {1 bsl (Bits-1),?INVALID};
	{inf,0} -> {High,?INVALID};
	{inf,1} -> {Low,?INVALID};
	{S,M,E} ->
	    case integer(S, M, E + Fraction, Mode) of
		{V,Inexact} when V >= Low, V =< High -> {V,Inexact};
		_ when Style =:= x86 -> {1 bsl (Bits-1),?INVALID};
		{V,_} when V < Low -> {Low,?INVALID};
		_ -> {High,?INVALID}
	    end
    end.

%% A number without fraction
-spec round(style(), size(), bits(), mode()) -> bits().
round(Style, N, A, Mode) ->
    case unpack(N, A) of
	{nan,_} -> value(nan(Style, N, [A]));
	{inf,_} -> A;
	{_,_,E} when E >= 0 -> A;
	{S,M,E} ->
	    {V,_} = integer(S, M, E, Mode),
	    value(pack(Style, N, S, abs(V), 0, false, 0))
    end.

%% {Integer,?INEXACT or 0}
integer(S, M, E, _) when E >= 0 -> {signed(S, M bsl E),0};
integer(S, M, E, Mode) ->
    {V,Inexact} = cut(S, M, -E, false, Mode),
    {signed(S, V),Inexact}.

%% M / 2^K, K > 0. More is true when M is a little less than what it should be
cut(S, M, K, More, Mode) ->
    I = M bsr K,
    Rest = M - (I bsl K),
    Half = 1 bsl (K-1),
    Inexact = Rest > 0 orelse More,
    Up = case Mode of
	     0 -> Rest > Half orelse
		      Rest =:= Half andalso (More orelse I band 1 =:= 1);
	     1 -> Inexact andalso S =:= 0;
	     2 -> Inexact andalso S =:= 1;
	     3 -> false;
	     4 -> Rest >= Half;
	     5 -> Inexact andalso I band 1 =:= 0
	 end,
    {if Up -> I + 1; true -> I end, if Inexact -> ?INEXACT; true -> 0 end}.

%%
%% Bits to {Sign,M,E}, that is M * 2^E, {inf,Sign} or {nan,Sign}
%%

%% {Bits in M, the largest exponent}
format(16) -> {11,15};
format(32) -> {24,127};
format(64) -> {53,1023}.

unpack(N, A) ->
    {P,Bias} = format(N),
    S = sign_of(N, A),
    F = A band ((1 bsl (P-1)) - 1),
    case (A bsr (P-1)) band (2*Bias + 1) of
	0 -> {S, F, 2 - Bias - P};
	X when X =:= 2*Bias + 1 -> {if F =:= 0 -> inf; true -> nan end, S};
	X -> {S, F bor (1 bsl (P-1)), X + 1 - Bias - P}
    end.

%% More is true when there is something after the last bit in M, that then has
%% more bits than there is room for
pack(_, N, S, 0, _, false, _) -> {zero(N, S),0};
pack(Style, N, S, M, E, More, Mode) ->
    {P,Bias} = format(N),
    Least = 2 - Bias - P,
    Free = E + bits(M) - P,          % without a limit for small numbers
    Q = max(Free, Least),
    {R,Inexact} = if Q =< E -> {M bsl (E - Q),0};
		     true -> cut(S, M, Q - E, More, Mode)
		  end,
    %% the first bit in R is 1 in the exponent
    V = ((Q - Least) bsl (P-1)) + R,
    Inf = inf(N, 0),
    if V >= Inf ->
	    Largest = case Mode of
			  1 -> S =:= 1;
			  2 -> S =:= 0;
			  3 -> true;
			  5 -> true;
			  _ -> false
		      end,
	    {if Largest -> Inf - 1; true -> Inf end bor zero(N, S),
	     ?OVERFLOW bor ?INEXACT};
       Inexact =:= 0; Free >= Least -> {V bor zero(N, S),Inexact};
       true ->
	    %% Small, but not when it is the smallest normal number after it
	    %% is rounded to P bits. arm looks at it before that
	    Small = Style =:= arm orelse Free < Least - 1 orelse
		case Free - E of
		    K when K =< 0 -> true;
		    K -> element(1, cut(S, M, K, More, Mode)) < 1 bsl P
		end,
	    {V bor zero(N, S),
	     Inexact bor if Small -> ?UNDERFLOW; true -> 0 end}
    end.

sum({S1,M1,E1}, {S2,M2,E2}) ->
    E = erlang:min(E1, E2),
    {signed(S1, M1 bsl (E1-E)) + signed(S2, M2 bsl (E2-E)), E}.

signed(0, M) -> M;
signed(1, M) -> -M.

sign(M) when M < 0 -> 1;
sign(_) -> 0.

sign_of(N, A) -> (A bsr (N-1)) band 1.
negate(N, A) -> A bxor (1 bsl (N-1)).

zero(N, S) -> S bsl (N-1).

inf(N, S) ->
    {P,Bias} = format(N),
    zero(N, S) bor ((2*Bias + 1) bsl (P-1)).

bits(M) -> bits(M, 0).
bits(0, N) -> N;
bits(M, N) when M >= 1 bsl 64 -> bits(M bsr 64, N+64);
bits(M, N) when M >= 1 bsl 16 -> bits(M bsr 16, N+16);
bits(M, N) -> bits(M bsr 1, N+1).

%%
%% NaN
%%

is_nan(N, A) -> element(1, unpack(N, A)) =:= nan.

quiet_bit(N) -> {P,_} = format(N), 1 bsl (P-2).

quiet(N, A) -> A bor quiet_bit(N).

signalling(N, A) -> is_nan(N, A) andalso A band quiet_bit(N) =:= 0.

%% The result of 0/0 and the like
default(x86, N) -> {quiet(N, inf(N, 1)),?INVALID};
default(_, N) -> {quiet(N, inf(N, 0)),?INVALID}.

%% One of them is NaN, and is the result. In riscv it is always the same NaN
nan(Style, N, As) ->
    Signalling = [A || A <- As, signalling(N, A)],
    Flags = case Signalling of [] -> 0; _ -> ?INVALID end,
    case Style of
	riscv -> {element(1, default(Style, N)),Flags};
	arm when Signalling =/= [] -> {quiet(N, hd(Signalling)),Flags};
	_ -> {quiet(N, hd([A || A <- As, is_nan(N, A)])),Flags}
    end.
