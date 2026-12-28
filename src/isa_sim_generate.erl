%%% @author Tony Rogvall <tony@rogvall.se>
%%% @copyright (C) 2026, Tony Rogvall
%%% @doc
%%%    Generate a simulator from the sem blocks of an ISA description
%%%
%%%    S0 = m6502_sim:new(#{ load => [{16#200,Code}], regs => #{ pc => 16#200 }}),
%%%    {ok,S1} = m6502_sim:step(S0),
%%%    m6502_sim:regs(S1).
%%% @end

-module(isa_sim_generate).

-export([source/1, pc_bits/1, mask/1]).

-include("../include/isa.hrl").

-spec source(#isa{}) -> {ModuleName::string(), binary()}.
source(I) ->
    case isa:flex(I) of
	true -> flex(I);
	false -> plain(I)
    end.

flex(I) ->
    Mod = isa:module(I, "_sim"),
    isa_sem:start(),
    {Exec, Skipped} = isa_flex_generate:sim(I),
    source(Mod, I, Skipped, [head(Mod, I, 0, true), Exec, isa_sem:functions(),
			     memory(I, [16,32,64,128])]).

plain(I) ->
    Mod = isa:module(I, "_sim"),
    isa_sem:start(),
    {Clauses, Skipped} = clauses(I),
    Size = lists:max([8] ++ [Bits || #insn{size=Bits} <- I#isa.insns]) div 8,
    %% only what is used
    Uses = fun(Text) -> string:find(unicode:characters_to_list(
				      [F || {_,_,F} <- Clauses]), Text) =/= nomatch end,
    Wide = [64 || Uses("rd64(") orelse Uses("wr64(")],
    source(Mod, I, Skipped, [head(Mod, I, Size, Uses("trap(")), exec(Clauses, I),
			     isa_sem:functions(), memory(I, [16,32|Wide])]).

source(Mod, I, Skipped, Code) ->
    {Mod, unicode:characters_to_binary(
	    ["%%% Generated from the ", I#isa.machine,
	     " description by isa_sim_generate. Do not edit\n",
	     [io_lib:format("%% line ~w not here: ~0kp~n", [L,R]) ||
		 {L,R} <- I#isa.skipped ++ Skipped],
	     isa:layout(Code)])}.

%% A function for each instruction, one with all of them takes minutes to
%% compile
clauses(I) ->
    lists:foldr(
      fun({N,X}, {Cs,Ss}) ->
	      try isa_sem:insn(X, I) of
		  {Code, S} ->
		      Call = ["i",integer_to_list(N),"_",
			      [case is_id(C) of true -> C; false -> $_ end ||
				  C <- X#insn.name],
			      "(",[[isa:var(F),","] || F <- isa:free(X)],"S0)"],
		      {[{{["<<",isa:bin_pattern(X#insn.bits),",_/binary>>,S0"],
			  [isa:guards(X),"->",Call]},
			 X#insn.size,
			 [Call,"->S=S0#s{npc=(S0#s.pc+",
			  integer_to_list(X#insn.size div 8),") band ",
			  mask(pc_bits(I)),"},",Code,"{ok,",S,"}.\n"]}|Cs], Ss}
	      catch
		  throw:{sem,Line,Reason} -> {Cs, [{Line,Reason}|Ss]}
	      end
      end, {[],[]}, lists:enumerate(I#isa.insns)).

is_id(C) ->
    C >= $a andalso C =< $z orelse C >= $A andalso C =< $Z orelse
	C >= $0 andalso C =< $9.

exec(Clauses, I) ->
    Compact = isa:compact(I),
    [isa:chain("exec", [C || {C,Size,_} <- Clauses, Size =/= Compact], {"B,S","illegal"}),
     [[isa:chain("exec_compact", [C || {C,Size,_} <- Clauses, Size =:= Compact],
		 {"B,S","illegal"}),
       "exec_any(<<W:",N,"/little,_/binary>> =Code,S)->"
       "case exec_compact(<<W:",N,">>,S)of "
       "illegal->exec(swap(Code),S);Done->Done end.\n"] ||
	 Compact =/= false, N <- [integer_to_list(Compact)]],
     [F || {_,_,F} <- Clauses]].

pc_bits(I) -> proplists:get_value("pc", I#isa.regs, I#isa.addrsize).

mask(Bits) -> ["16#",integer_to_list((1 bsl Bits)-1,16)].

head(Mod, I, Size, Trap) ->
    Regs = [R || {R,_} <- I#isa.regs],
    Names = [[$',R,$'] || R <- Regs ++ lists:sort(maps:keys(I#isa.overlays))],
    PC = lists:member("pc", Regs),
    ["-module(",Mod,").\n"
     "-export([new/0,new/1,step/1,run/2]).\n"
     "-export([regs/1,reg/2,set/3,cycles/1,writes/1]).\n"
     "-export([peek/2,poke/3,mem/1,bus/1,bus/2]).\n"
     "-compile([nowarn_unused_vars,nowarn_unused_function,nowarn_opportunistic]).\n",
     %% the types of the registers are followed through all instructions, for
     %% many minutes when there are many of them
     "-compile(no_ssa_opt).\n"
     "-record(s,{", [[$',R,$',"=0,"] || R <- Regs],
     [["pc=0,"] || not PC],
     "npc=0,cycles=0,mem=#{},writes=[],bus=none}).\n",
     "new()->new(#{}).\n"
     "new(Opts)->"
     "Mem=lists:foldl(fun({A,Bin},M)->"
     "maps:merge(M,maps:from_list(lists:enumerate(A,binary_to_list(Bin))))end,"
     "maps:get(mem,Opts,#{}),maps:get(load,Opts,[])),"
     "maps:fold(fun(R,V,S)->set(R,V,S)end,"
     "#s{mem=Mem,bus=maps:get(bus,Opts,none)},maps:get(regs,Opts,#{})).\n",
     [["step(S=#s{pc=PC})->", ["try " || Trap],
     "case ",
       case isa:compact(I) of
	   false -> ["exec(",isa:swap("code(PC,"++integer_to_list(Size)++",S)", I)];
	   _ -> ["exec_any(code(PC,",integer_to_list(Size),",S)"]
       end,",S#s{writes=[]})of "
     "{ok,S1}->{ok,S1#s{pc=S1#s.npc}};"
     "illegal->{error,{illegal,PC,peek(PC,S)}}end",
       ["\ncatch throw:{trap,N}->{error,{trap,N,PC}}end.\n"
	"trap(N)->throw({trap,N})" || Trap],".\n"] || not isa:flex(I)],
     "run(0,S)->{ok,S};"
     "run(N,S)->case step(S)of {ok,S1}->run(N-1,S1);"
     "{error,Reason}->{error,Reason,S}end.\n"
     "code(_,0,_)-><<>>;"
     "code(A,N,S)-><<(peek(A band ",mask(I#isa.addrsize),",S)),"
     "(code(A+1,N-1,S))/binary>>.\n",
     "regs(S)->[{R,reg(R,S)}||R<-[",
     lists:join(",", [[$',R,$'] || R <- Regs]),"]].\n",
     [["reg(",N,",S)->",get_reg(N,I),";"] || N <- lists:sublist(Names, length(Names)-1)],
     ["reg(",lists:last(Names),",S)->",get_reg(lists:last(Names),I),".\n"],
     lists:join(";", [["set(",N,",V,S)->",set_reg(N,I)] || N <- Names]),".\n",
     "cycles(S)->S#s.cycles.\n"
     %% the last instruction, in order
     "writes(S)->lists:reverse(S#s.writes).\n"
     "peek(A,S)->maps:get(A,S#s.mem,0).\n"
     "poke(A,V,S=#s{mem=M})->S#s{mem=M#{A=>V}}.\n"
     "mem(S)->S#s.mem.\n"
     %% {Module,State} with read/3 and write/3 as in trasim_device. The PC
     %% in a read is after the instruction, as it is in the chip
     "bus(S)->S#s.bus.\n"
     "bus(Bus,S)->S#s{bus=Bus}.\n"
     "in8(P,S)->case S#s.bus of none->{255,S};"
     "{Mod,B}->case Mod:read({io,P},S#s.npc,B)of memory->{255,S};"
     "{V,B1}->{V,S#s{bus={Mod,B1}}}end end.\n"
     "out8(P,V,S)->case S#s.bus of none->S;"
     "{Mod,B}->case Mod:write({io,P},V band 255,B)of memory->S;"
     "B1->S#s{bus={Mod,B1}}end end.\n",
     [tables(T, I) || T <- lists:sort(maps:keys(I#isa.tables))],
     [["swap(<<W:",U,"/little,R/binary>>)-><<W:",U,",(swap(R))/binary>>;"
       "swap(R)->R.\n"] || isa:swapped(I), U <- [integer_to_list(isa:unit(I))]],
     "zext(V,N)->V band((1 bsl N)-1).\n"
     "b2i(true)->1;b2i(false)->0.\n"
     "sext(V,N)->((V band((1 bsl N)-1))bxor(1 bsl(N-1)))-(1 bsl(N-1)).\n"].

%% read and write a register with its number in a table
tables(T, I) ->
    case isa_sem:table_regs(T, I) of
	[] -> [];
	Regs ->
	    [lists:join(";", [[isa:atom("rt_"++T),"(",integer_to_list(K),",S)->",
			       get_reg(q(R), I)] || {K,R} <- Regs]),
	     %% what has no register is 0
	     ";",isa:atom("rt_"++T),"(_,_)->0.\n",
	     lists:join(";", [[isa:atom("wt_"++T),"(",integer_to_list(K),
			       ",V,S)->",
			       case R of
				   "pc" -> ["S#s{npc=V band ",mask(pc_bits(I)),"}"];
				   _ -> set_reg(q(R), I)
			       end] || {K,R} <- Regs]),
	     ";",isa:atom("wt_"++T),"(_,_,S)->S.\n"]
    end.

q(Name) -> [$',Name,$'].

get_reg([$',Name,$'], I) ->
    case I#isa.overlays of
	#{ Name := {Reg,Hi,Lo} } ->
	    ["(S#s.'",Reg,"' bsr ",integer_to_list(Lo),") band ",mask(Hi-Lo+1)];
	_ -> ["S#s.'",Name,"'"]
    end.

set_reg([$',Name,$'], I) ->
    case I#isa.overlays of
	#{ Name := {Reg,Hi,Lo} } ->
	    case lists:member(Name, I#isa.zero_extend) of
		true -> ["S#s{'",Reg,"'=V band ",mask(Hi-Lo+1),"}"];
		false -> set_bits(Reg, Hi, Lo)
	    end;
	_ ->
	    {_,Bits} = lists:keyfind(Name, 1, I#isa.regs),
	    ["S#s{'",Name,"'=V band ",mask(Bits),"}"]
    end.

set_bits(Reg, Hi, Lo) ->
	    ["S#s{'",Reg,"'=(S#s.'",Reg,"' band bnot(",mask(Hi-Lo+1)," bsl ",
	     integer_to_list(Lo),"))bor((V band ",mask(Hi-Lo+1),")bsl ",
	     integer_to_list(Lo),")}"].

memory(I, Sizes) ->
    Mask = mask(I#isa.addrsize),
    ["rd8(A0,S)->A=A0 band ",Mask,",case S#s.bus of "
     "none->{peek(A,S),S};"
     "{Mod,B}->case Mod:read(A,S#s.npc,B)of "
     "memory->{peek(A,S),S};{V,B1}->{V,S#s{bus={Mod,B1}}}end end.\n"
     "wr8(A0,V0,S)->A=A0 band ",Mask,",V=V0 band 255,"
     "S1=S#s{writes=[{A,V}|S#s.writes]},case S#s.bus of "
     "none->poke(A,V,S1);"
     "{Mod,B}->case Mod:write(A,V,B)of "
     "memory->poke(A,V,S1);B1->S1#s{bus={Mod,B1}}end end.\n",
     [wide(N, I#isa.endian) || N <- Sizes]].

wide(N, Endian) ->
    [T,H] = [integer_to_list(X) || X <- [N,N div 2]],
    Step = integer_to_list(N div 16),
    {Lo,Hi} = case Endian of
		  little -> {"A",["A+",Step]};
		  big -> {["A+",Step],"A"}
	      end,
    ["rd",T,"(A,S)->{L,S1}=rd",H,"(",Lo,",S),{H,S2}=rd",H,"(",Hi,",S1),"
     "{(H bsl ",H,")bor L,S2}.\n"
     "wr",T,"(A,V,S)->wr",H,"(",Hi,",V bsr ",H,",wr",H,"(",Lo,",V,S)).\n"].
