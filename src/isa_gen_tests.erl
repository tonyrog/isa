%%% @author Tony Rogvall <tony@rogvall.se>
%%% @copyright (C) 2026, Tony Rogvall
%%% @doc
%%%    eunit:test(isa_gen_tests, [verbose])
%%%
%%%    The files in gen_src are what the descriptions in priv/v1 give now.
%%%    When not: make -C gen_src gen
%%% @end

-module(isa_gen_tests).

-include_lib("eunit/include/eunit.hrl").

dir(Name) ->
    filename:join(filename:dirname(filename:dirname(code:which(?MODULE))), Name).

files() -> lists:sort(filelib:wildcard("*.erl", dir("gen_src"))).

%% The machines with files in gen_src
models() ->
    Files = files(),
    [{I,Names} || File <- filelib:wildcard(filename:join(dir("priv/v1"), "*.isa")),
		  {ok,I} <- [isa:load(File)],
		  Names <- [[isa:module(I, End) ++ ".erl" ||
				End <- ["_dis","_asm","_sim"]]],
		  lists:any(fun(N) -> lists:member(N, Files) end, Names)].

generated_test_() ->
    {setup, fun models/0,
     fun(Models) ->
	     [{"all files have a description",
	       ?_assertEqual(files(), lists:sort(lists:append(
						   [Ns || {_,Ns} <- Models])))} |
	      [{Name, {timeout, 60, fun() -> same(Gen, I, Name) end}} ||
		  {I,Names} <- Models,
		  {Name,Gen} <- lists:zip(Names, [isa_dis_generate,
						  isa_asm_generate,
						  isa_sim_generate])]]
     end}.

same(Gen, I, Name) ->
    {_,Source} = Gen:source(I),
    {ok,Old} = file:read_file(filename:join(dir("gen_src"), Name)),
    %% not the whole files in the message
    ?assert(iolist_to_binary(Source) =:= Old).
