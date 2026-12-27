%%% @author Tony Rogvall <tony@rogvall.se>
%%% @copyright (C) 2026, Tony Rogvall
%%% @doc
%%%    isa_float against the floating point in Erlang, that is the one in the
%%%    processor: eunit:test(isa_float_tests, [verbose])
%%% @end

-module(isa_float_tests).

-include_lib("eunit/include/eunit.hrl").

-define(N, 20000).

bits(F) -> <<X:64>> = <<F/float>>, X.

random() ->
    E = case rand:uniform(4) of
	    1 -> rand:uniform(2046);
	    2 -> rand:uniform(60);              % results that are denormal
	    _ -> 1023 + rand:uniform(80) - 40
	end,
    M = case rand:uniform(3) of
	    1 -> rand:uniform(8) bsl 49;
	    _ -> rand:uniform(1 bsl 52) - 1
	end,
    <<F/float>> = <<(rand:uniform(2)-1):1,E:11,M:52>>,
    F.

%% overflow is an exception in Erlang
compare(Name, Fun, Got) ->
    try Fun() of
	F -> ?assertEqual({Name,bits(F)}, {Name,Got})
    catch
	error:badarith -> ?assertEqual({Name,16#7ff}, {Name,(Got bsr 52) band 16#7ff})
    end.

operations_test_() -> {timeout, 60, fun operations/0}.

operations() ->
    rand:seed(exsss, 1),
    [begin
	 {A,B} = {random(),random()},
	 {X,Y} = {bits(A),bits(B)},
	 compare({A,'+',B}, fun() -> A + B end, isa_float:add(x86, 64, X, Y)),
	 compare({A,'-',B}, fun() -> A - B end, isa_float:sub(x86, 64, X, Y)),
	 compare({A,'*',B}, fun() -> A * B end, isa_float:mul(x86, 64, X, Y)),
	 compare({A,'/',B}, fun() -> A / B end, isa_float:divide(x86, 64, X, Y)),
	 compare({sqrt,A}, fun() -> math:sqrt(abs(A)) end,
		 isa_float:sqrt(x86, 64, bits(abs(A)))),
	 ?assertEqual(if A < B -> 1; A > B -> 2; true -> 0 end,
		      isa_float:compare(x86, 64, X, Y))
     end || _ <- lists:seq(1, ?N)].

convert_test() ->
    rand:seed(exsss, 2),
    [begin
	 F = random(),
	 I = rand:uniform(1 bsl 64) - (1 bsl 63),
	 ?assertEqual(bits(float(I)), isa_float:from_int(x86, 64, I, 0)),
	 if abs(F) < 1.0e18 ->
		 [?assertEqual({F,Mode,Want band 16#ffffffffffffffff},
			       {F,Mode,isa_float:to_int(x86, 64, bits(F), 0, Mode, 64, 1)
				band 16#ffffffffffffffff}) ||
		     {Mode,Want} <- [{1,ceil(F)},{2,floor(F)},{3,trunc(F)},{4,round(F)}]];
	    true -> ok
	 end,
	 %% to 32 bits and back
	 try <<F:32/float>> of
	     <<X:32>> when (X bsr 23) band 16#ff =/= 16#ff ->
		 ?assertEqual({F,X}, {F,isa_float:convert(x86, 64, 32, bits(F))}),
		 <<G:32/float>> = <<X:32>>,
		 ?assertEqual({G,bits(G)}, {G,isa_float:convert(x86, 32, 64, X)});
	     _ -> ok
	 catch
	     error:badarg -> ok
	 end
     end || _ <- lists:seq(1, ?N)].
