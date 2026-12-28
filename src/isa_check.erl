%%% @author Tony Rogvall <tony@rogvall.se>
%%% @copyright (C) 2026, Tony Rogvall
%%% @doc
%%%    What is missing in an ISA description?
%%%
%%%    isa_check:file("priv/v1/6502.isa")  -> #{ .. }
%%%    isa_check:report(Files)             prints a line for each and why
%%%                                        instructions can not be used
%%%
%%%    opcodes   in the file
%%%    decode    of these that can be in a (dis)assembler
%%%    asm       instructions that can be assembled: the operands can be
%%%              written, and tell it from all others. Two with the same term
%%%              (add al,1 and add ax,1 are both {add,{iv,1}}) are not here
%%%    sem       opcodes with a sem block
%%%    sim       instructions that can be simulated
%%%    errors    definitions that are not understood by the parser, they are
%%%              not in the other numbers
%%%    overlap   pairs of instructions that match the same bytes, those with
%%%              a where condition are not looked at
%%% @end

-module(isa_check).

-export([file/1, report/1]).

-include("../include/isa.hrl").

file(File) ->
    case isa:defs_in(File) of
	{ok,Defs} -> defs(Defs);
	{error,_} ->
	    {ok,Bin} = file:read_file(File),
	    {Defs,Errors} = parts(string:split(Bin, "\n", all), 1, [], [], []),
	    (defs(Defs))#{ errors => why(Errors) }
    end.

%% When there are errors: one definition at a time, to find all of them
parts([Line|Lines], N, Part, Defs, Errs) ->
    case re:run(Line, "^(cpu|table|mode|macro|opcode|prefix|pseudo|alias|"
		"const|include|extend|override|version|machine|endian|"
		"wordsize|addrsize|revision)\\b") of
	{match,_} ->
	    {Defs1,Errs1} = part(Part, N, Defs, Errs),
	    parts(Lines, N+1, [Line], Defs1, Errs1);
	nomatch -> parts(Lines, N+1, [Line|Part], Defs, Errs)
    end;
parts([], N, Part, Defs, Errs) ->
    {Defs1,Errs1} = part(Part, N, Defs, Errs),
    {lists:append(lists:reverse(Defs1)), Errs1}.

part(Part, N, Defs, Errs) ->
    First = N - length(Part),
    Text = [lists:duplicate(First-1, $\n),
	    [[L,$\n] || L <- lists:reverse(Part)]],
    case Part =/= [] andalso
	isa_parse:string(binary_to_list(iolist_to_binary(Text))) of
	false -> {Defs, Errs};
	{ok,New} -> {[New|Defs], Errs};
	{error,{scan_error,{L,_,What}}} -> {Defs, [{L,What}|Errs]};
	{error,{L,_,What}} when is_integer(L) ->
	    %% only comments
	    {Defs, [{L,lists:flatten(What)}|Errs]};
	{error,_} -> {Defs, Errs}
    end.

defs(Defs) ->
    I = #isa{insns=Insns} = isa:model(Defs),
    Ops = [Op || Op=#opcode{} <- Defs],
    Flex = isa:flex(I),
    Sim = case Flex of
	      true ->
		  {_,Not} = isa_flex_generate:sim(I),
		  Not ++ lists:duplicate(length(Insns)-length(Not), ok);
	      false ->
		  [try isa_sem:insn(X, I) of _ -> ok
		   catch throw:{sem,Line,Reason} -> {Line,Reason} end || X <- Insns]
	  end,
    #{ opcodes => length(Ops),
       decode => length(lists:usort([L || #insn{line=L} <- Insns])),
       insns => length(Insns),
       asm => asm(Flex, I),
       sem => length([1 || #opcode{body=B} <- Ops,
			   lists:keymember(sem, 1, B)]),
       cycles => length([1 || #insn{cycles=C} <- Insns, C =/= undefined]),
       sim => length([1 || ok <- Sim]),
       overlap => lists:append(
		    [overlap([X#insn{bits=prefix(X, I) ++ X#insn.bits} ||
				 X <- Insns, (X#insn.size =:= isa:compact(I)) =:= Compact]) ||
			Compact <- [true,false]]),
       skipped => why(I#isa.skipped),
       not_sim => why([E || E={_,_} <- Sim]) }.

%% The fields from prefixes, as if they were bits
prefix(#insn{known=Known}, I) ->
    [case Known of
	 #{ F := V } -> {fixed,V,8,{big,unsigned}};
	 _ -> {var,F,8,{big,unsigned}}
     end || F <- isa_flex_generate:fields(I)].

asm(true, I) -> length(I#isa.insns);
asm(false, I) ->
    length([1 || [_] <- maps:values(
				    maps:groups_from_list(
				      fun({Name,_,_,Args,_}) ->
					      {Name,[case A of
							 {T,Fs} -> {T,[case F of {const,_} -> F; _ -> v end || F <- Fs]};
							 _ -> A
						     end || A <- Args]} end,
				      isa_asm_generate:syntax(I)))]).

%% [{Reason,HowMany,FirstLine}]
why(Es) ->
    Map = maps:groups_from_list(fun({_,R}) -> R end, fun({L,_}) -> L end, Es),
    lists:reverse(lists:keysort(2, [{R,length(Ls),lists:min(Ls)} ||
				       {R,Ls} <- maps:to_list(Map)])).

%% The same bytes match both, and none of them is a special case of the
%% other placed before it. [{Line1,Line2}]
overlap(Insns) ->
    Ms = [{L,mask(Bits, 0, 0, 0)} ||
	     #insn{line=L,bits=Bits,guards=[]} <- Insns,
	     not lists:keymember(ext, 1, Bits)],
    lists:usort([{L1,L2} || {I,{L1,A}} <- lists:enumerate(Ms),
			    {L2,B} <- lists:nthtail(I, Ms), clash(A, B)]).

mask([{fixed,V,Size,_}|Bs], N, M, X) ->
    Ones = (1 bsl Size) - 1,
    mask(Bs, N+Size, (M bsl Size) bor Ones, (X bsl Size) bor (V band Ones));
mask([{var,_,Size,_}|Bs], N, M, X) -> mask(Bs, N+Size, M bsl Size, X bsl Size);
mask([], N, M, X) -> {N,M,X}.

clash({N1,M1,X1}, {N2,M2,X2}) ->
    N = min(N1, N2),
    {MA,XA} = {M1 bsr (N1-N), X1 bsr (N1-N)},
    {MB,XB} = {M2 bsr (N2-N), X2 bsr (N2-N)},
    (XA bxor XB) band MA band MB =:= 0 andalso
	%% first has all the fixed bits of the second and more
	not (MA band MB =:= MB andalso (MA =/= MB orelse N1 > N2)).

report(Files) ->
    io:format("~-12s ~7s ~7s ~7s ~7s ~7s ~7s ~7s~n",
	      ["","opcodes","decode","asm","sem","sim","cycles","overlap"]),
    [case file(F) of
	 M ->
	     io:format("~-12s ~7w ~7w ~3w/~-3w ~7w ~3w/~-3w ~7w ~7w~n",
		       [filename:basename(F, ".isa")] ++
			   [maps:get(K, M) || K <- [opcodes,decode,asm,insns,
						    sem,sim,insns,cycles]] ++
			   [length(maps:get(overlap, M))]),
	     [io:format("    ~s ~w x ~0p (line ~w)~n", [What,N,R,L]) ||
		 {What,Key} <- [{"syntax",errors},{"decode",skipped},
				{"sim   ",not_sim}],
		 {R,N,L} <- lists:sublist(maps:get(Key, M, []), 8)]
     end || F <- Files],
    ok.
