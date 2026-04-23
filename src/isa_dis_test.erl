%%% @author Tony Rogvall <tony@rogvall.se>
%%% @copyright (C) 2026, Tony Rogvall
%%% @doc
%%%    Test cases for disassembler
%%% @end
%%% Created : 19 Apr 2026 by Tony Rogvall <tony@rogvall.se>

-module(isa_dis_test).

-compile(export_all).

-include("../include/isa.hrl").

test1() ->
    m6502_dis:disassemble(<<16#a9, 0,
			    16#a5, 1, 
			    16#b5, 2, 
			    16#ad, 3, 4,
			    16#bd, 5, 6,
			    16#b9, 7, 8,
			    16#a1, 7,
			    16#b1, 8
			  >>).

test2() ->
    m6502_dis:disassemble(<<16#0a,
			    16#06, 3,
			    16#16, 77>>).
			    
test3() ->
    Priv = code:priv_dir(isa),
    {ok, Parsed} = isa_parse:file(filename:join([Priv,"v1","6502.isa"])),
    io:format("~p\n",[ [M || M = #mode{name="ind_x"} <- Parsed] ]),
    io:format("~p\n",[ [M || M = #mode{name="ind_y"} <- Parsed] ]),
    ok.


						
