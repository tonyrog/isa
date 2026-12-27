%%% @author Tony Rogvall <tony@rogvall.se>
%%% @copyright (C) 2026, Tony Rogvall
%%% @doc
%%%    Floating point for the simulators, fadd(64,a,b) and the others in a sem
%%%    block. Numbers are bits, in 16, 32 or 64 bits (IEEE 754). They are
%%%    calculated with integers: Erlang has no infinity and no NaN, and the
%%%    result is to be the same in all bits as in the processor.
%%%
%%%    Rounding is to nearest, ties to even, where nothing else is said. The
%%%    exception flags are not calculated.
%%%
%%%    Style is x86 or arm, option float in the description. They differ in
%%%    what NaN is the result, and in what is too large for an integer.
%%% @end

-module(isa_float).

-export([add/4, sub/4, mul/4, divide/4, sqrt/3, fma/5, compare/4]).
-export([min/4, max/4, minnm/4, maxnm/4]).
-export([convert/4, from_int/4, to_int/7, round/4]).

-type style() :: x86 | arm.
-type size() :: 16 | 32 | 64.
-type bits() :: non_neg_integer().
%% 0 to nearest, ties to even, 1 up, 2 down, 3 to zero, 4 to nearest, ties away
-type mode() :: 0..4.

-spec add(style(), size(), bits(), bits()) -> bits().
add(Style, N, A, B) ->
    case {unpack(N, A),unpack(N, B)} of
	{X,Y} when element(1, X) =:= nan; element(1, Y) =:= nan ->
	    nan(Style, N, [A,B]);
	{{inf,S},{inf,S}} -> A;
	{{inf,_},{inf,_}} -> default(Style, N);
	{{inf,_},_} -> A;
	{_,{inf,_}} -> B;
	{{S,0,_},{S,0,_}} -> A;
	{X,Y} ->
	    {M,E} = sum(X, Y),
	    pack(N, sign(M), abs(M), E, false)
    end.

sub(Style, N, A, B) ->
    case unpack(N, B) of
	{nan,_} -> nan(Style, N, [A,B]);
	_ -> add(Style, N, A, negate(N, B))
    end.

mul(Style, N, A, B) ->
    case {unpack(N, A),unpack(N, B)} of
	{X,Y} when element(1, X) =:= nan; element(1, Y) =:= nan ->
	    nan(Style, N, [A,B]);
	{{inf,_},{_,0,_}} -> default(Style, N);
	{{_,0,_},{inf,_}} -> default(Style, N);
	{X,Y} when element(1, X) =:= inf; element(1, Y) =:= inf ->
	    inf(N, sign_of(N, A) bxor sign_of(N, B));
	{{S1,M1,E1},{S2,M2,E2}} -> pack(N, S1 bxor S2, M1*M2, E1+E2, false)
    end.

divide(Style, N, A, B) ->
    S = sign_of(N, A) bxor sign_of(N, B),
    case {unpack(N, A),unpack(N, B)} of
	{X,Y} when element(1, X) =:= nan; element(1, Y) =:= nan ->
	    nan(Style, N, [A,B]);
	{{inf,_},{inf,_}} -> default(Style, N);
	{{_,0,_},{_,0,_}} -> default(Style, N);
	{{inf,_},_} -> inf(N, S);
	{_,{inf,_}} -> zero(N, S);
	{_,{_,0,_}} -> inf(N, S);
	{{_,0,_},_} -> zero(N, S);
	{{_,M1,E1},{_,M2,E2}} ->
	    {P,_} = format(N),
	    K = max(0, P + 3 + bits(M2) - bits(M1)),
	    X = M1 bsl K,
	    pack(N, S, X div M2, E1-K-E2, X rem M2 =/= 0)
    end.

-spec sqrt(style(), size(), bits()) -> bits().
sqrt(Style, N, A) ->
    case unpack(N, A) of
	{nan,_} -> nan(Style, N, [A]);
	{_,0,_} -> A;
	{inf,0} -> A;
	{0,M,E} ->
	    {P,_} = format(N),
	    K0 = max(0, 2*P + 6 - bits(M)),
	    K = K0 + ((E - K0) band 1),
	    X = M bsl K,
	    R = isqrt(X, 1 bsl ((bits(X) + 1) div 2)),
	    pack(N, 0, R, (E - K) div 2, R*R =/= X);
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
fma(Style, N, A, B, C) ->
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
			true -> quiet(N, C);
			false -> default(Style, N)
		    end;
		arm -> nan(Style, N, [C,A,B]);
		x86 -> nan(Style, N, [A,B,C])
	    end;
	{{inf,_},{_,0,_},_} -> default(Style, N);
	{{_,0,_},{inf,_},_} -> default(Style, N);
	{X,Y,Z} when element(1, X) =:= inf; element(1, Y) =:= inf ->
	    case Z of
		{inf,S1} when S1 =/= S -> default(Style, N);
		_ -> inf(N, S)
	    end;
	{_,_,{inf,_}} -> C;
	{{_,M1,E1},{_,M2,E2},{S3,M3,E3}} ->
	    case sum({S,M1*M2,E1+E2}, {S3,M3,E3}) of
		{0,_} when M3 =:= 0, S =:= S3 -> zero(N, S);
		{M,E} -> pack(N, sign(M), abs(M), E, false)
	    end
    end.

%% 0 equal, 1 less, 2 greater, 3 one of them is NaN
-spec compare(style(), size(), bits(), bits()) -> 0..3.
compare(_, N, A, B) ->
    case {unpack(N, A),unpack(N, B)} of
	{X,Y} when element(1, X) =:= nan; element(1, Y) =:= nan -> 3;
	_ ->
	    case {order(N, A),order(N, B)} of
		{X,X} -> 0;
		{X,Y} when X < Y -> 1;
		_ -> 2
	    end
    end.

%% The bits are in the same order as the numbers
order(N, A) ->
    M = A band ((1 bsl (N-1)) - 1),
    case sign_of(N, A) of 0 -> M; 1 -> -M end.

%% As in arm: -0 is less than 0, and NaN with anything is NaN
min(Style, N, A, B) ->
    case compare(Style, N, A, B) of
	3 -> nan(Style, N, [A,B]);
	0 -> A bor B;
	1 -> A;
	2 -> B
    end.

max(Style, N, A, B) ->
    case compare(Style, N, A, B) of
	3 -> nan(Style, N, [A,B]);
	0 -> A band B;
	1 -> B;
	2 -> A
    end.

%% A number is better than a quiet NaN
minnm(Style, N, A, B) -> number(fun min/4, Style, N, A, B).
maxnm(Style, N, A, B) -> number(fun max/4, Style, N, A, B).

number(F, Style, N, A, B) ->
    case {is_nan(N, A),is_nan(N, B)} of
	{true,false} ->
	    case signalling(N, A) of true -> quiet(N, A); false -> B end;
	{false,true} ->
	    case signalling(N, B) of true -> quiet(N, B); false -> A end;
	_ -> F(Style, N, A, B)
    end.

%% To another size
-spec convert(style(), size(), size(), bits()) -> bits().
convert(_Style, From, To, A) ->
    case unpack(From, A) of
	{nan,S} ->
	    %% the first bits are kept
	    {P1,_} = format(From),
	    {P2,_} = format(To),
	    Fraction = A band ((1 bsl (P1-1)) - 1),
	    quiet(To, inf(To, S) bor
		      if P2 > P1 -> Fraction bsl (P2-P1);
			 true -> Fraction bsr (P1-P2)
		      end);
	{inf,S} -> inf(To, S);
	{S,0,_} -> zero(To, S);
	{S,M,E} -> pack(To, S, M, E, false)
    end.

%% Int / 2^Fraction
-spec from_int(style(), size(), integer(), integer()) -> bits().
from_int(_Style, N, Int, Fraction) ->
    pack(N, sign(Int), abs(Int), -Fraction, false).

%% A * 2^Fraction as an integer with Bits bits. What does not fit is the
%% nearest there is in arm, and the lowest in x86
-spec to_int(style(), size(), bits(), integer(), mode(), integer(), 0|1) -> integer().
to_int(Style, N, A, Fraction, Mode, Bits, Signed) ->
    {Low,High} = case Signed of
		     1 -> {-(1 bsl (Bits-1)), (1 bsl (Bits-1)) - 1};
		     0 -> {0, (1 bsl Bits) - 1}
		 end,
    case unpack(N, A) of
	{nan,_} when Style =:= arm -> 0;
	{nan,_} -> 1 bsl (Bits-1);
	{inf,_} when Style =:= x86 -> 1 bsl (Bits-1);
	{inf,0} -> High;
	{inf,1} -> Low;
	{S,M,E} ->
	    case integer(S, M, E + Fraction, Mode) of
		V when V >= Low, V =< High -> V;
		_ when Style =:= x86 -> 1 bsl (Bits-1);
		V when V < Low -> Low;
		_ -> High
	    end
    end.

%% A number without fraction
-spec round(style(), size(), bits(), mode()) -> bits().
round(Style, N, A, Mode) ->
    case unpack(N, A) of
	{nan,_} -> nan(Style, N, [A]);
	{inf,_} -> A;
	{_,_,E} when E >= 0 -> A;
	{S,M,E} -> pack(N, S, abs(integer(S, M, E, Mode)), 0, false)
    end.

integer(S, M, E, _) when E >= 0 -> signed(S, M bsl E);
integer(S, M, E, Mode) ->
    K = -E,
    I = M bsr K,
    Rest = M - (I bsl K),
    Half = 1 bsl (K-1),
    Up = case Mode of
	     0 -> Rest > Half orelse Rest =:= Half andalso I band 1 =:= 1;
	     1 -> Rest > 0 andalso S =:= 0;
	     2 -> Rest > 0 andalso S =:= 1;
	     3 -> false;
	     4 -> Rest >= Half
	 end,
    signed(S, if Up -> I + 1; true -> I end).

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
pack(N, S, 0, _, false) -> zero(N, S);
pack(N, S, M, E, More) ->
    {P,Bias} = format(N),
    Least = 2 - Bias - P,
    Q = max(E + bits(M) - P, Least),
    R = if Q =< E -> M bsl (E - Q);
	   true ->
		K = Q - E,
		I = M bsr K,
		Rest = M - (I bsl K),
		Half = 1 bsl (K-1),
		if Rest > Half -> I + 1;
		   Rest =:= Half, More orelse I band 1 =:= 1 -> I + 1;
		   true -> I
		end
	end,
    %% the first bit in R is 1 in the exponent
    V = ((Q - Least) bsl (P-1)) + R,
    erlang:min(V, inf(N, 0)) bor zero(N, S).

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

default(x86, N) -> quiet(N, inf(N, 1));
default(arm, N) -> quiet(N, inf(N, 0)).

%% One of them is NaN, and is the result
nan(arm, N, As) ->
    case [A || A <- As, signalling(N, A)] of
	[A|_] -> quiet(N, A);
	[] -> nan(x86, N, As)
    end;
nan(x86, N, As) -> quiet(N, hd([A || A <- As, is_nan(N, A)])).
