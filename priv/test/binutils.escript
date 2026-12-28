#!/usr/bin/env escript
%% -*- erlang -*-
%%! -pa ../../ebin
%%
%% Make the list for isa_cpu_tests, instructions with the bytes from the GNU
%% assembler:
%%
%%    binutils.escript arm32 arm-none-eabi- /tmp/isa_test arm32.lst
%%
%% For every instruction in the description a number of random words are made.
%% They are disassembled by us and assembled by the GNU assembler, and must
%% give the same bytes. What it refuses (r15 in mul, ..) is left out. The list
%% is only written when there are no differences.

-mode(compile).
-include("../../include/isa.hrl").

-define(SEED, 5).
-define(EACH, 12).     %% wanted for each instruction
-define(TRIES, 60).

cpu("riscv32") ->
    #{ isa => "riscv.isa", dis => riscv32_dis, asm => riscv32_asm,
       as => "as -march=rv32imafdcv_zicsr_zifencei -mabi=ilp32",
       head => [".option norelax"],
       %% or addi can be c.addi
       before => #{ 2 => ".option rvc; ", 4 => ".option norvc; " },
       branch => "^(jal|c.j|c.jal|c.beqz|c.bnez|b(?:eq|ne|lt|ge|ltu|geu)) (.*,)?(0x[0-9a-f]+|[0-9]+)$" };
cpu("riscv64") ->
    (cpu("riscv32"))#{ isa => "riscv64.isa", dis => riscv64_dis, asm => riscv64_asm,
		       bits => 64, as => "as -march=rv64imafdcv_zicsr_zifencei -mabi=lp64" };
cpu("arm32") ->
    #{ isa => "arm32.isa", dis => arm32_dis, asm => arm32_asm,
       as => "as",
       head => [".syntax unified",".arm",".arch armv5te"],
       branch => "^(bl?(?:[a-z][a-z])?) ()(0x[0-9a-f]+|[0-9]+)$" }.

main([Name, Prefix, Tmp, Out]) ->
    Cpu = #{isa := File} = cpu(Name),
    rand:seed(exsss, ?SEED),
    {ok,I} = isa:load(filename:join("../../priv/v1", File)),
    All = lists:append([words(X#insn.bits, Cpu, ?EACH, ?TRIES) ||
			   X <- I#isa.insns]),
    ok = filelib:ensure_path(Tmp),
    Base = filename:join(Tmp, Name),
    Refused = refused(assemble(All, Cpu, Prefix, Base)),
    Insns = [X || {N,X} <- lists:enumerate(All), not lists:member(N, Refused)],
    errors(assemble(Insns, Cpu, Prefix, Base)),
    sh([Prefix,"objcopy -O binary -j .text ",Base,".o ",Base,".bin"]),
    {ok,Bin} = file:read_file(Base ++ ".bin"),
    Theirs = split(Bin, [byte_size(W) || {W,_} <- Insns]),
    Differ = [{Text,Ours,W} || {{Ours,Text},W} <- lists:zip(Insns, Theirs),
			       Ours =/= W],
    io:format("~s: ~w the same, ~w differ, ~w refused\n",
	      [Name, length(Insns)-length(Differ), length(Differ),
	       length(Refused)]),
    [io:format("  ~s  we ~s, they ~s\n", [T,hex(A),hex(B)]) ||
	{T,A,B} <- Differ],
    Differ =:= [] orelse stop([Out," is not written"]),
    ok = file:write_file(Out, [[hex(W),"\t",Text,"\n"] || {W,Text} <- Insns]);
main(_) ->
    stop("usage: binutils.escript riscv32|riscv64|arm32 Prefix TmpDir ListFile").

stop(Text) ->
    io:format(standard_error, "~s\n", [Text]),
    halt(1).

hex(<<W:16/little>>) -> io_lib:format("~4.16.0b", [W]);
hex(<<W:32/little>>) -> io_lib:format("~8.16.0b", [W]).

split(Bin, [N|Ns]) when byte_size(Bin) >= N ->
    <<W:N/binary,Rest/binary>> = Bin,
    [W|split(Rest, Ns)];
split(<<>>, []) -> [];
split(_, _) -> stop("not the same size").

%% [{Bytes,Text}], the text is for address 0
words(_, _, N, Tries) when N =:= 0; Tries =:= 0 -> [];
words(Bits, Cpu=#{dis := Dis, asm := Asm}, N, Tries) ->
    W = lists:foldl(fun({fixed,V,Size,_}, A) -> (A bsl Size) bor V;
		       ({var,_,Size,_}, A) -> (A bsl Size) bor value(Size)
		    end, 0, Bits),
    Size = lists:sum([element(3, B) || B <- Bits]),
    case Dis:decode(<<W:Size/little>>) of
	{Instr={_,Args},<<>>} ->
	    case smallest_rotate(Args) of
		true -> [{Asm:encode(Instr),Dis:format(Instr, 0)} |
			 words(Bits, Cpu, N-1, Tries-1)];
		false -> words(Bits, Cpu, N, Tries-1)
	    end;
	{error,_} -> words(Bits, Cpu, N, Tries-1)
    end.

%% all 0 and all 1 more often than others
value(Size) ->
    case rand:uniform(5) of
	1 -> 0;
	2 -> (1 bsl Size) - 1;
	_ -> rand:uniform(1 bsl Size) - 1
    end.

%% An ARM immediate can often be made with many rotates, and assemblers take
%% the smallest
smallest_rotate(Args) ->
    case lists:keyfind(imm_rot, 1, lists:flatten([Args])) of
	{_,{R,Imm}} ->
	    V = rotate_right(Imm, 2*R),
	    not lists:any(fun(Q) -> rotate_right(V, (32-2*Q) rem 32) < 256 end,
			  lists:seq(0, R-1));
	false -> true
    end.

rotate_right(V, N) -> ((V bsr N) bor (V bsl (32-N))) band 16#ffffffff.

%% What the assembler says
assemble(Insns, Cpu=#{as := As, head := Head, branch := Branch}, Prefix, Base) ->
    Bits = maps:get(bits, Cpu, 32),
    Before = maps:get(before, Cpu, #{}),
    ok = file:write_file(Base ++ ".s",
			 [[L,"\n"] || L <- Head ++ [[maps:get(byte_size(W), Before, ""),
						      relative(T, Branch, Bits)] ||
							{W,T} <- Insns]]),
    Offset = length(Head),
    {Offset, os:cmd(lists:concat([Prefix,As," ",Base,".s -o ",Base,".o"]))}.

%% line numbers in Insns
refused({Offset, Said}) ->
    case re:run(Said, ":(\\d+): Error", [global,{capture,[1],list}]) of
	{match,Ls} -> lists:usort([list_to_integer(L) - Offset || [L] <- Ls]);
	nomatch -> []
    end.

errors({_, Said}) ->
    case re:run(Said, "Error|not found") of
	nomatch -> ok;
	_ -> stop(Said)
    end.

%% A target is an address as if the instruction is at 0
relative(Text, Branch, Bits) ->
    case re:run(Text, Branch, [{capture,[1,2,3],list}]) of
	{match,[Name,Regs,To]} ->
	    <<Offset:Bits/signed>> = <<(address(To)):Bits>>,
	    io_lib:format("~s ~s.+(~w)", [Name,Regs,Offset]);
	nomatch -> Text
    end.

address("0x" ++ Hex) -> list_to_integer(Hex, 16);
address(Dec) -> list_to_integer(Dec).

sh(Command) ->
    case os:cmd(lists:flatten(Command)) of
	"" -> ok;
	Said -> stop(Said)
    end.
