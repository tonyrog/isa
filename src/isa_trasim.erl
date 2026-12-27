%%% @author Tony Rogvall <tony@rogvall.se>
%%% @copyright (C) 2026, Tony Rogvall
%%% @doc
%%%    Run the transistors of a processor (trasim) and the simulator generated
%%%    from the description side by side, and compare after every instruction:
%%%
%%%    pc, registers, flags, number of clock cycles, bytes written to memory,
%%%    and all of the memory at the end.
%%%
%%%    isa_trasim:program("6502", [{16#200,Code}], 16#200, 1000)
%%%    isa_trasim:source("z80", "prog.s", 1000)   starts at the label start
%%%    isa_trasim:random("6800", #{ runs => 40, steps => 500 })
%%%    isa_trasim:basic("PRINT 1+2\n", 20000)     Apple 1 basic, 6502
%%%
%%%    The registers in the chip are written while the next instruction is
%%%    being fetched, they are looked at a number of half clock cycles after
%%%    the start of the fetch (settle in cpu/1).
%%%
%%%    trasim must be in the code path (ERL_LIBS).
%%% @end

-module(isa_trasim).

-export([program/4, program/5, source/3, random/2, basic/2]).
-export([read/3, write/3]).  %% bus without a device

-type result() :: #{ ran => integer(),            %% instructions
		     count => #{ binary() => integer() },
		     stop => steps | {illegal,integer(),byte()} |
			     {differ, map()} }.

%% regs: {name in the description, in the chip, bits to compare}. In the chip
%%       it is a register in trasim_chip:reg/2 or names of nodes, high first
%% apart: instructions that are not in the random programs
cpu("6502") ->
    #{ sim => m6502_sim, dis => m6502_dis, asm => m6502_asm, settle => 3,
       %% bit 4 and 5 of p are not in the chip
       regs => [{a,a,16#ff},{x,x,16#ff},{y,y,16#ff},{sp,s,16#ff},{p,p,16#cf}],
       endian => little, jumps => [jmp,jsr], apart => [] };
cpu("6800") ->
    #{ sim => m6800_sim, dis => m6800_dis, asm => m6800_asm, settle => 2,
       regs => [{a,a,16#ff},{b,b,16#ff},{x,ix,16#ffff},{sp,sp,16#ffff},
		{p,p,16#3f}],
       endian => big, jumps => [jmp,jsr], apart => [wai] };
cpu("z80") ->
    #{ sim => z80_sim, dis => z80_dis, asm => z80_asm, settle => 6,
       regs => [{af,[a,f],16#ffff}] ++
	   [{R,R,16#ffff} || R <- [bc,de,hl,ix,iy,sp]] ++
	   [{af_s,{shadow,af},16#ffff},{bc_s,{shadow,bc},16#ffff},
	    {de_s,{shadow,de},16#ffff},{hl_s,{shadow,hl},16#ffff},
	    {i,[reg_i],16#ff},{refresh,[reg_r],16#ff},
	    {wz,[reg_w,reg_z],16#ffff}],
       endian => little, jumps => [jp,call], apart => [halt] }.

-spec program(string(), [{integer(),binary()}], integer(), integer()) -> result().
program(Type, Load, Start, N) ->
    program(Type, Load, Start, N, #{}).

%% Opts: device as in trasim_chip:new/2
program(Type, Load, Start, N, Opts) ->
    run(cpu(Type), trasim:load_cpu(Type), Load, Start, N, Opts).

source(Type, File, N) ->
    #{asm := Asm} = cpu(Type),
    case Asm:file(File) of
	{ok,#{code := Code, symbols := #{"start" := Start}}} ->
	    program(Type, Code, Start, N);
	{ok,_} -> {error,no_start};
	Error -> Error
    end.

%% Memory is filled in two ways. Every second run has only bytes that are
%% opcodes in the description, it can be executed from anywhere. The other
%% has instructions with any operands, often at the end of a page, and
%% branches and jumps to where instructions begin. A run stops early if
%% something else is executed.
%% Opts: runs, steps, seed, settle
-spec random(string(), map()) ->
	  #{ ran => integer(), opcodes => integer(),
	     not_run => [term()], fewest => integer(),
	     illegal => integer(), differ => [map()] }.
random(Type, Opts) ->
    Runs = maps:get(runs, Opts, 40),
    Steps = maps:get(steps, Opts, 500),
    Seed = maps:get(seed, Opts, 1),
    Chip = trasim:load_cpu(Type),
    Cpu = #{dis := Dis} = maps:merge(cpu(Type), maps:with([settle], Opts)),
    Opcodes = opcodes(Cpu),
    Any = list_to_tuple([Op || <<Op,_/binary>> <- tuple_to_list(Opcodes),
			       is_opcode(<<Op,0,0,0>>, Cpu),
			       is_opcode(<<Op,16#ff,16#ff,16#ff>>, Cpu)]),
    Results = pmap(fun(I) ->
			   rand:seed(exsss, {6502,Seed,I}),
			   Mem = if I band 1 =:= 0 -> image(Any);
				    true -> instructions(Opcodes, Cpu)
				 end,
			   run(Cpu, Chip, [{0,Mem}], 0, Steps, #{})
		   end, lists:seq(1, Runs)),
    Count = lists:foldl(
	      fun(#{count := C}, Acc) ->
		      maps:merge_with(fun(_,A,B) -> A+B end, C, Acc)
	      end, #{}, Results),
    #{ ran => lists:sum([N || #{ran := N} <- Results]),
       opcodes => maps:size(Count),
       not_run => [Dis:format(element(1, Dis:decode(
					   case Op of
					       <<X,Y,Z>> -> <<X,Y,0,Z>>;
					       _ -> <<Op/binary,0:32>>
					   end)), 0) || Op <- tuple_to_list(Opcodes), not is_map_key(Op, Count)],
       fewest => lists:min(maps:values(Count)),
       illegal => length([1 || #{stop := {illegal,_,_}} <- Results]),
       differ => [D || #{stop := {differ,D}} <- Results] }.

%% The bytes that tell instructions apart: the first, two after a z80 prefix
%% and the first, second and last after dd cb and fd cb
opcode(<<X,16#cb,_,Op,_/binary>>, #{sim := z80_sim})
  when X =:= 16#dd; X =:= 16#fd -> <<X,16#cb,Op>>;
opcode(<<X,Op,_/binary>>, #{sim := z80_sim})
  when X =:= 16#cb; X =:= 16#dd; X =:= 16#ed; X =:= 16#fd -> <<X,Op>>;
opcode(<<Op,_/binary>>, _) -> <<Op>>.

%% number of fetches in the chip for the instruction
fetches(Bin, Cpu) -> min(2, byte_size(opcode(Bin, Cpu))).

is_opcode(Bin, #{dis := Dis, apart := Apart}) ->
    case Dis:decode(Bin) of
	{error,_} -> false;
	{{Name,_},_} -> not lists:member(Name, Apart)
    end.

%% as <<Opcode>>, or with one or two more
opcodes(Cpu) ->
    list_to_tuple(
      lists:usort([opcode(Bin, Cpu) ||
		      A <- lists:seq(0,255),
		      B <- case opcode(<<A,0,0,0>>, Cpu) of
			       <<_>> -> [0];
			       _ -> lists:seq(0,255)
			   end,
		      C <- case opcode(<<A,B,0,0>>, Cpu) of
			       <<_,_,_>> -> lists:seq(0,255);
			       _ -> [0]
			   end,
		      Bin <- [<<A,B,0,C>>], is_opcode(Bin, Cpu)])).

image(Any) ->
    << <<(element(rand:uniform(tuple_size(Any)), Any))>> ||
	_ <- lists:seq(1,16#10000) >>.

instructions(Opcodes, Cpu) ->
    Insns = instructions(0, Opcodes, Cpu),
    Starts = list_to_tuple([A || {A,_} <- Insns]),
    Bin = << <<(jump(Insn, A, Starts, Cpu))/binary>> || {A,Insn} <- Insns >>,
    binary:part(Bin, 0, 16#10000).

%% [{Address,Bytes}]
instructions(A, _, _) when A >= 16#10000 -> [];
instructions(A, Opcodes, Cpu=#{dis := Dis}) ->
    Bin = case element(rand:uniform(tuple_size(Opcodes)), Opcodes) of
	      <<X,Y,Op>> -> <<X,Y,(byte()),Op>>;
	      Op -> <<Op/binary,(byte()),(rand:uniform(256)-1),(byte())>>
	  end,
    {_,Rest} = Dis:decode(Bin),
    N = byte_size(Bin) - byte_size(Rest),
    [{A,binary:part(Bin, 0, N)}|instructions(A+N, Opcodes, Cpu)].

byte() ->
    case rand:uniform(4) of
	1 -> element(rand:uniform(4), {16#ff,16#fe,0,1});
	_ -> rand:uniform(256)-1
    end.

%% To where instructions begin
jump(Insn, A, Starts, #{dis := Dis, jumps := Jumps, endian := Endian}) ->
    N = byte_size(Insn),
    {{Name,Args},_} = Dis:decode(Insn),
    case lists:keymember(rel8, 1, lists:flatten([Args])) of
	true -> <<(binary:part(Insn, 0, N-1))/binary,(branch(A, Starts, 10))>>;
	false when N =:= 3 ->
	    To = element(rand:uniform(tuple_size(Starts)), Starts),
	    case lists:member(Name, Jumps) of
		true when Endian =:= little ->
		    <<(binary:part(Insn, 0, 1))/binary,To:16/little>>;
		true -> <<(binary:part(Insn, 0, 1))/binary,To:16>>;
		false -> Insn
	    end;
	false -> Insn
    end.

%% there are about two bytes to an instruction
branch(_, _, 0) -> 0;
branch(A, Starts, N) ->
    I = max(1, min(tuple_size(Starts), A * tuple_size(Starts) div 16#10000 +
		       rand:uniform(120) - 60)),
    case element(I, Starts) - (A+2) of
	Offset when Offset >= -128, Offset =< 127, Offset =/= -2 -> Offset;
	_ -> branch(A, Starts, N-1)
    end.

%% Text is typed, N is the number of instructions
basic(Text, N) ->
    {ok,Bin} = file:read_file(
		 filename:join(code:priv_dir(trasim), "apple1basic.bin")),
    Args = #{ keyin => 16#e006 },
    program("6502", [{16#e000,Bin}], 16#e000, N,
	    #{ device => {trasim_apple1,Args}, keys => Text }).

%%
%% Side by side
%%

run(Cpu=#{sim := Sim, settle := Settle}, Chip, Load0, Start0, N, Opts) ->
    Dev = maps:with([device], Opts),
    Keys = maps:get(keys, Opts, ""),
    {Load, Start} = start(Cpu, Load0, Start0),
    C0 = trasim_chip:new(Chip, Dev#{ load => Load, start => Start }),
    C1 = to_start(Cpu, Start, C0, 40),
    C2 = lists:foldl(fun trasim_chip:key/2, C1, Keys),
    Mem = maps:from_list([{A,trasim_chip:peek(C2,A)} ||
			     A <- lists:seq(0,16#ffff)]),
    Bus = case Dev of
	      #{ device := {Mod,Args} } ->
		  {Mod, lists:foldl(fun Mod:key/2, Mod:init(Args), Keys)};
	      _ -> {?MODULE, []}
	  end,
    C3 = trasim_chip:step(C2, Settle),
    Regs = [{R,V} || {R,V} <- chip_regs(Cpu, C3)],
    S = Sim:new(#{ mem => Mem, bus => Bus,
		   regs => maps:from_list([{pc,Start}|first(Cpu, Regs)]) }),
    steps(N, Cpu, C3, S, #{}, trasim_chip:cycle(C2)).

%% the z80 always starts at 0
start(#{sim := z80_sim}, Load, Start) when Start =/= 0 ->
    {Load ++ [{0,<<16#c3,Start:16/little>>}], 0};
start(_, Load, Start) -> {Load, Start}.

%% the first fetch is already counted when the registers are looked at
first(#{sim := z80_sim}, Regs) ->
    {_,R} = lists:keyfind(refresh, 1, Regs),
    lists:keyreplace(refresh, 1, Regs,
		     {refresh,R band 16#80 bor ((R-1) band 16#7f)});
first(_, Regs) -> Regs.

%% reset may already have come to the first fetch
to_start(Cpu, Start, C, N) when N > 0 ->
    case trasim_chip:bits(C, ab) =:= Start andalso fetching(Cpu, C) of
	true -> C;
	false -> to_start(Cpu, Start, trasim_chip:step(C), N-1)
    end.

fetching(#{sim := m6502_sim}, C) ->
    trasim_chip:bit(C, sync) =:= 1 andalso trasim_chip:bit(C, clk0) =:= 0;
fetching(#{sim := m6800_sim}, C) ->
    trasim_chip:bit(C, sync) =:= 1 andalso trasim_chip:bit(C, phi2) =:= 1;
fetching(#{sim := z80_sim}, C) ->
    trasim_chip:bit(C, '_m1') =:= 0.

%% The chip is settle half cycles into the instruction S is about to do.
%% Fetch is when that began
steps(0, Cpu, C, S, Count, _Fetch) ->
    done(steps, Cpu, C, S, Count);
steps(N, Cpu=#{sim := Sim, dis := Dis, settle := Settle}, C, S, Count, Fetch) ->
    PC = Sim:reg(pc, S),
    Bin = << <<(Sim:peek((PC+I) band 16#ffff, S))>> || I <- [0,1,2,3] >>,
    case is_opcode(Bin, Cpu) andalso Sim:step(S) of
	false -> done({illegal,PC,Bin}, Cpu, C, S, Count);
	{error,Reason} -> done(Reason, Cpu, C, S, Count);
	{ok,S0} ->
	    {Out, S1} = output(Sim, S0),
	    C1 = lists:foldl(fun(_, Ci) -> trasim_chip:step_instruction(Ci) end,
			     C, lists:seq(1, fetches(Bin, Cpu))),
	    Fetch1 = trasim_chip:cycle(C1),
	    Next = trasim_chip:bits(C1, ab),
	    Writes = maps:to_list(maps:merge(sim_writes(Sim, S1), Out)),
	    Written = [{A,trasim_chip:peek(C1,A)} || {A,_} <- Writes],
	    C2 = trasim_chip:step(C1, Settle),
	    Chip = [{pc,Next},{cycles,(Fetch1-Fetch) div 2},
		    {writes,Written}|first(Cpu, chip_regs(Cpu, C2))],
	    Isa = [{pc,Sim:reg(pc,S1)},{cycles,Sim:cycles(S1)-Sim:cycles(S)},
		   {writes,Writes}|sim_regs(Cpu, S1)],
	    Count1 = maps:update_with(opcode(Bin, Cpu), fun(I) -> I+1 end, 1,
				      Count),
	    if Chip =:= Isa -> steps(N-1, Cpu, C2, S1, Count1, Fetch1);
	       true ->
		    {Insn,_} = Dis:decode(Bin),
		    #{ ran => lists:sum(maps:values(Count)), count => Count,
		       stop => {differ,
				#{ insn => Dis:format(Insn, PC), pc => PC,
				   before => sim_regs(Cpu, S),
				   chip => Chip -- Isa, isa => Isa -- Chip }} }
	    end
    end.

%% trasim_chip does not look at mreq or iorq when wr is low, what the z80
%% writes to a port is also written to the memory. The port and the value are
%% compared as that
read(_, _, _) -> memory.

write({io,Port}, V, Out) -> [{Port,V}|Out];
write(_, _, _) -> memory.

output(Sim, S) ->
    case Sim:bus(S) of
	{?MODULE,[_|_]=Out} ->
	    {maps:from_list(Out),
	     Sim:bus({?MODULE,[]}, lists:foldr(fun({P,V}, Si) -> Sim:poke(P, V, Si) end,
					      S, Out))};
	_ -> {#{}, S}
    end.

%% the last value written, a read-modify-write writes twice in the chip.
%% What is written to a device is not in the memory
sim_writes(Sim, S) ->
    maps:from_list([{A,V} || {A,V} <- Sim:writes(S), Sim:peek(A, S) =:= V]).

sim_regs(#{sim := Sim, regs := Regs}, S) ->
    [{R,Sim:reg(R, S) band Mask} || {R,_,Mask} <- Regs].

chip_regs(#{regs := Regs}, C) ->
    [{R,chip_reg(CR, C) band Mask} || {R,CR,Mask} <- Regs].

%% ex and exx only change which of the two banks is used, see
%% trasim_chip:regs/1
chip_reg({shadow,af}, C) ->
    chip_reg(case trasim_chip:bit(C, ex_af) of
		 0 -> [reg_a,reg_f];
		 1 -> [reg_aa,reg_ff]
	     end, C);
chip_reg({shadow,R}, C) ->
    {BC,DE,HL,Ex} = case trasim_chip:bit(C, ex_bcdehl) of
			1 -> {[reg_b,reg_c],[reg_d,reg_e],[reg_h,reg_l],ex_dehl0};
			0 -> {[reg_bb,reg_cc],[reg_dd,reg_ee],[reg_hh,reg_ll],
			      ex_dehl1}
		    end,
    Swap = trasim_chip:bit(C, Ex) =:= 1,
    chip_reg(case R of
		 bc -> BC;
		 de when Swap -> HL;
		 de -> DE;
		 hl when Swap -> DE;
		 hl -> HL
	     end, C);
chip_reg(Rs, C) when is_list(Rs) ->
    lists:foldl(fun(R, Acc) -> (Acc bsl 8) bor chip_reg({byte,R}, C) end, 0, Rs);
chip_reg({byte,R}, C) when R =:= a; R =:= f -> trasim_chip:reg(C, R);
chip_reg({byte,R}, C) -> trasim_chip:bits(C, R);
chip_reg(R, C) -> trasim_chip:reg(C, R).

%% Also something the chip wrote and the simulator did not is seen here
done(Stop, Cpu=#{sim := Sim}, C, S, Count) ->
    Mem = [{A,trasim_chip:peek(C,A),V} || {A,V} <- maps:to_list(Sim:mem(S)),
					  trasim_chip:peek(C,A) =/= V],
    #{ ran => lists:sum(maps:values(Count)), count => Count,
       screen => trasim_chip:screen(C),
       stop => case Mem of
		   [] -> Stop;
		   _ -> {differ,#{ memory => Mem, now => [{pc,Sim:reg(pc,S)}|sim_regs(Cpu, S)] }}
	       end }.

%% as many at a time as there are schedulers
pmap(F, L) ->
    Self = self(),
    Next = atomics:new(1, []),
    T = list_to_tuple(L),
    Work = fun Work(Acc) ->
		   case atomics:add_get(Next, 1, 1) of
		       I when I =< tuple_size(T) -> Work([{I,F(element(I,T))}|Acc]);
		       _ -> Acc
		   end
	   end,
    Pids = [spawn_monitor(fun() -> Self ! {self(),Work([])} end) ||
	       _ <- lists:seq(1, erlang:system_info(schedulers_online))],
    Out = lists:append([receive
			    {Pid,R} -> demonitor(Ref, [flush]), R;
			    {'DOWN',Ref,_,_,Reason} -> error(Reason)
			end || {Pid,Ref} <- Pids]),
    [R || {_,R} <- lists:sort(Out)].
