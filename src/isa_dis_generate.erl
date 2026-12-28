%%% @author Tony Rogvall <tony@rogvall.se>
%%% @copyright (C) 2026, Tony Rogvall
%%% @doc
%%%    Generate disassembler module from ISA description
%%%
%%%    m6502_dis:decode(<<16#b5,16#10,0>>)  -> {{lda,{abs8_x,16#10}},<<0>>}
%%%    m6502_dis:disassemble(Bin)           -> [Instruction]
%%%    m6502_dis:format({lda,{abs8_x,16#10}}) -> "lda $10,x"
%%%    m6502_dis:list(Address, Bin)         prints
%%% @end
%%% Created : 19 Apr 2026 by Tony Rogvall <tony@rogvall.se>

-module(isa_dis_generate).

-export([source/1]).
-export([to_file/2]).

-include("../include/isa.hrl").

to_file(IsaFile, OutputFile) ->
    case isa:load(IsaFile) of
	{ok,I} ->
	    {_, Source} = source(I),
	    case file:write_file(OutputFile, Source) of
		ok -> {ok,OutputFile};
		{error,Reason} -> {error,{write_failed,Reason}}
	    end;
	Error -> Error
    end.

-spec source(#isa{}) -> {ModuleName::string(), binary()}.
source(I) ->
    case isa:flex(I) of
	true -> flex(I);
	false -> plain(I)
    end.

flex(I) ->
    isa_flex_generate:dis(I).

plain(I) ->
    Mod = isa:module(I, "_dis"),
    {Mod, unicode:characters_to_binary(
	    ["%%% Generated from the ", I#isa.machine,
	     " description by isa_dis_generate. Do not edit\n",
	     [io_lib:format("%% line ~w not here: ~0kp~n", [L,R]) ||
		 {L,R} <- I#isa.skipped],
	     isa:layout(
	       ["-module(",Mod,").\n"
		"-export([decode/1,disassemble/1,format/1,format/2,list/2]).\n",
		swapped(I),
		isa:chain(name(I), [decode(X) || X <- I#isa.insns,
						 X#insn.size =/= isa:compact(I)],
			  {"Bin","{error,{unknown_opcode,Bin}}"}),
		[isa:chain("decode_compact",
			   [decode(X) || X <- I#isa.insns, X#insn.size =:= Compact],
			   {"Bin","{error,Bin}"}) || Compact <- compact(I)],
		"disassemble(Bin)->disassemble(Bin,[]).\n"
		"disassemble(<<>>,Acc)->lists:reverse(Acc);"
		"disassemble(Bin,Acc)->case decode(Bin)of "
		"{error,_}=Err->{error,{lists:reverse(Acc),Err,Bin}};"
		"{Instr,Rest}->disassemble(Rest,[Instr|Acc])end.\n"
		%% PC is the address of the instruction
		"format(Instr)->format(Instr,0).\n"
		"format(Instr,PC)->isa_asm:format(Instr,PC,syntax(),",
		io_lib:format("~0kp", [isa_asm_generate:info(I)]),").\n"
		"list(_,<<>>)->ok;"
		"list(PC,Bin)->"
		"{Text,Rest}=case decode(Bin)of "
		"{error,_}->isa_asm:data(Bin,",integer_to_list(hd(compact(I) ++ [isa:unit(I)]) div 8),
		",",io_lib:format("~0kp", [isa_asm_generate:info(I)]),");"
		"{Instr,Rest0}->{format(Instr,PC),Rest0}end,"
		"N=byte_size(Bin)-byte_size(Rest),"
		"Bytes=[io_lib:format(\"~2.16.0b \",[X])||"
		"<<X>> <= binary:part(Bin,0,N)],"
		"io:format(\"~*.16.0b  ~-*s ~s~n\",[",
		integer_to_list((I#isa.addrsize+3) div 4),
		",PC,",integer_to_list(3*max_bytes(I)),
		",lists:flatten(Bytes),Text]),"
		"list(PC+N,Rest).\n",
		io_lib:format("syntax()->~0kp.\n",
			      [isa_asm_generate:syntax(I)])])])}.

max_bytes(I) ->
    lists:max([1|[Size div 8 || #insn{size=Size} <- I#isa.insns]]).

name(I) ->
    case isa:swapped(I) of
	true -> "decode_unit";
	false -> "decode"
    end.

swapped(I) ->
    Unit = integer_to_list(isa:unit(I)),
    [[["decode(<<W:",C,"/little,Rest/binary>> =Bin)->"
       "case decode_compact(<<W:",C,">>)of {error,_}->decode_long(Bin);"
       "{Instr,_}->{Instr,Rest}end;"
       "decode(Bin)->decode_long(Bin).\n"] || N <- compact(I), C <- [integer_to_list(N)]],
     [[case compact(I) of [] -> "decode"; _ -> "decode_long" end,"(Bin)->N=min(byte_size(Bin),",integer_to_list(max_bytes(I)),"),"
      "<<Head:N/binary,Tail/binary>> =Bin,"
      "case decode_unit(swap(Head))of "
      "{error,_}->{error,{unknown_opcode,Bin}};"
      "{Instr,Rest}->{Instr,<<(swap(Rest))/binary,Tail/binary>>}end.\n"
      "swap(<<W:",Unit,"/little,R/binary>>)-><<W:",Unit,",(swap(R))/binary>>;"
      "swap(R)->R.\n"] || isa:swapped(I)]].

compact(I) -> [N || N <- [isa:compact(I)], N =/= false].

decode(X) ->
    {["<<",isa:bin_pattern(X#insn.bits),",Rest/binary>>"],
     [isa:guards(X),"->{{",isa:atom(X#insn.name),",",isa:args(X),"},Rest}"]}.
