%%% @author Tony Rogvall <tony@rogvall.se>
%%% @copyright (C) 2026, Tony Rogvall
%%% @doc
%%%    Generate disassembler module from ISA description
%%% @end
%%% Created : 19 Apr 2026 by Tony Rogvall <tony@rogvall.se>

-module(isa_dis_generate).

-export([file/1, file/2]).
-export([generate/2]).
-export([format_module/1]).
-export([to_file/2, to_file/3]).
-export([compile/1, compile/2]).

-include("../include/isa.hrl").

-record(gen_state, {
    machine = "unknown" :: string(),
    endian = little :: little | big,
    wordsize = 8 :: integer(),
    addrsize = 16 :: integer(),
    cpu = undefined :: undefined | #cpu{},
    modes = #{} :: #{string() => #mode{}},
    opcodes = [] :: [#opcode{}]
}).

%% Generate disassembler from ISA file
file(IsaFile) ->
    file(IsaFile, []).

file(IsaFile, Opts) ->
    case isa_parse:file(IsaFile) of
        {ok, Directives} ->
            generate(Directives, Opts);
        {error, Reason} ->
            {error, Reason}
    end.

%% Generate from parsed directives
generate(Directives, Opts) ->
    State = collect_definitions(Directives, #gen_state{}),
    DefMod = list_to_atom(State#gen_state.machine ++ "_dis"),
    ModuleName = proplists:get_value(module, Opts, DefMod),
    generate_module(ModuleName, State, Opts).

%% Collect all definitions into state
collect_definitions([], State) ->
    State;
collect_definitions([{machine, _Line, Name} | Rest], State) ->
    collect_definitions(Rest, State#gen_state{machine = Name});
collect_definitions([{endian, _Line, Endian} | Rest], State) ->
    collect_definitions(Rest, State#gen_state{endian = Endian});
collect_definitions([{wordsize, _Line, {num, Size, _, _}} | Rest], State) ->
    collect_definitions(Rest, State#gen_state{wordsize = Size});
collect_definitions([{addrsize, _Line, {num, Size, _, _}} | Rest], State) ->
    collect_definitions(Rest, State#gen_state{addrsize = Size});
collect_definitions([#cpu{} = Cpu | Rest], State) ->
    collect_definitions(Rest, State#gen_state{cpu = Cpu});
collect_definitions([#mode{} = Mode | Rest], State) ->
    Modes = maps:put(Mode#mode.name, Mode, State#gen_state.modes),
    collect_definitions(Rest, State#gen_state{modes = Modes});
collect_definitions([#opcode{} = Opcode | Rest], State) ->
    Opcodes = State#gen_state.opcodes ++ [Opcode],
    collect_definitions(Rest, State#gen_state{opcodes = Opcodes});
collect_definitions([_ | Rest], State) ->
    collect_definitions(Rest, State).

%% Generate the module - now returns source code directly
generate_module(ModuleName, State, _Opts) ->
    Clauses = generate_decode_clauses(State),
    Source = format_source(ModuleName, Clauses),
    {ok, ModuleName, Source, State}.

%% Generate decode clause data
generate_decode_clauses(State) ->
    Opcodes = State#gen_state.opcodes,
    Modes = State#gen_state.modes,
    Endian = State#gen_state.endian,
    lists:map(fun(Opcode) ->
        generate_opcode_clause(Opcode, Modes, Endian)
    end, Opcodes).

generate_opcode_clause(#opcode{pattern = Pattern, body = Body}, Modes, Endian) ->
    Name = get_opcode_name(Body),
    {BinElems, ModeInfo} = pattern_to_binary(Pattern, Modes, Endian),
    OpcodeOperands = extract_opcode_operands(Body),
    FinalInfo = merge_operand_info(ModeInfo, OpcodeOperands),
    {Name, BinElems, FinalInfo}.

%% Extract operand info from opcode body (reg statements etc.)
extract_opcode_operands([]) ->
    [];
extract_opcode_operands([{operand, reg, {id, RegName}} | Rest]) ->
    [{reg, list_to_atom(RegName)} | extract_opcode_operands(Rest)];
extract_opcode_operands([{operand, reg, {id, RegName, "+"}} | Rest]) ->
    [{reg, list_to_atom(RegName ++ "+")} | extract_opcode_operands(Rest)];
extract_opcode_operands([_ | Rest]) ->
    extract_opcode_operands(Rest).

%% Merge mode info with opcode operands
merge_operand_info(none, []) ->
    none;
merge_operand_info(none, OpcodeOps) ->
    {none, OpcodeOps};
merge_operand_info({ModeName, ModeOps}, []) ->
    {ModeName, ModeOps};
merge_operand_info({ModeName, ModeOps}, OpcodeOps) ->
    {ModeName, ModeOps, OpcodeOps}.

get_opcode_name([]) ->
    unknown;
get_opcode_name([{name, _Line, Name} | _]) when is_atom(Name) ->
    Name;
get_opcode_name([{name, _Line, Name} | _]) when is_list(Name) ->
    list_to_atom(Name);
get_opcode_name([{name, _Line, {lookup, _Table, _Var}} | _]) ->
    lookup;
get_opcode_name([_ | Rest]) ->
    get_opcode_name(Rest).

%% Convert ISA pattern to binary pattern elements
pattern_to_binary(Pattern, Modes, Endian) ->
    pattern_to_binary(Pattern, Modes, Endian, [], none).

pattern_to_binary([], _Modes, _Endian, AccBin, ModeInfo) ->
    {lists:reverse(AccBin), ModeInfo};
pattern_to_binary([{mode, ModeName} | Rest], Modes, Endian, AccBin, _ModeInfo) ->
    case maps:get(ModeName, Modes, undefined) of
        undefined ->
            pattern_to_binary(Rest, Modes, Endian, AccBin, none);
        #mode{pattern = ModePattern, body = ModeBody} ->
            {ModeBin, _} = pattern_to_binary(ModePattern, Modes, Endian, [], none),
            OperandInfo = extract_operand_info(ModeBody),
            pattern_to_binary(Rest, Modes, Endian,
                              lists:reverse(ModeBin) ++ AccBin,
                              {ModeName, OperandInfo})
    end;
pattern_to_binary([{Num, {num, Size, _, _}, Opts} | Rest],
                  Modes, Endian, AccBin, ModeInfo) when is_tuple(Num) ->
    {num, Value, Base, Str} = Num,
    BinElem = {fixed, Value, Base, Str, Size, merge_opts(Opts, Endian)},
    pattern_to_binary(Rest, Modes, Endian, [BinElem | AccBin], ModeInfo);
pattern_to_binary([{VarName, {num, Size, _, _}, Opts} | Rest],
                  Modes, Endian, AccBin, ModeInfo) when is_list(VarName) ->
    BinElem = {var, VarName, Size, merge_opts(Opts, Endian)},
    pattern_to_binary(Rest, Modes, Endian, [BinElem | AccBin], ModeInfo);
pattern_to_binary([_ | Rest], Modes, Endian, AccBin, ModeInfo) ->
    pattern_to_binary(Rest, Modes, Endian, AccBin, ModeInfo).

%% Extract operand info from mode body
extract_operand_info(Body) ->
    extract_operand_info(Body, undefined, undefined).

extract_operand_info([], Operand, Reg) ->
    combine_operand_info(Operand, Reg);
extract_operand_info([{operand, reg, {id, RegName}} | Rest], Operand, _Reg) ->
    extract_operand_info(Rest, Operand, list_to_atom(RegName));
extract_operand_info([{operand, mem, Type, {ind, Components}} | Rest], _Operand, _Reg)
  when is_list(Components) ->
    % Pre-indexed: [v,x] -> {ind, [v, x]}
    Indices = extract_ind_components(Components),
    extract_operand_info(Rest, {mem, Type, {ind, Indices}}, undefined);
extract_operand_info([{operand, mem, Type, {ind, _Base}, {id, Idx}} | Rest], _Operand, _Reg) ->
    % Post-indexed: [v],y -> {ind, v}, y
    extract_operand_info(Rest, {mem, Type, {ind, list_to_atom(Idx)}}, undefined);
extract_operand_info([{operand, Kind, Type, _Expr} | Rest], _Operand, Reg) ->
    extract_operand_info(Rest, {Kind, Type, none}, Reg);
extract_operand_info([_ | Rest], Operand, Reg) ->
    extract_operand_info(Rest, Operand, Reg).

extract_ind_components(Components) ->
    lists:map(fun
        ({id, Name}) -> list_to_atom(Name);
        (Other) -> Other
    end, Components).

combine_operand_info(undefined, _Reg) ->
    undefined;
combine_operand_info({Kind, Type, {IndType, Idx}}, _Reg) ->
    % Indirect mode - indexing is part of operand
    {Kind, Type, {IndType, Idx}};
combine_operand_info({Kind, Type, none}, undefined) ->
    % No indexing
    {Kind, Type, none};
combine_operand_info({Kind, Type, none}, Reg) ->
    % Indexed by register
    {Kind, Type, Reg}.

merge_opts(Opts, DefaultEndian) ->
    Endian = case lists:member(little, Opts) of
        true -> little;
        false ->
            case lists:member(big, Opts) of
                true -> big;
                false -> DefaultEndian
            end
    end,
    Signed = lists:member(signed, Opts),
    {Endian, Signed}.

%% Format as source code
format_source(ModuleName, Clauses) ->
    Header = io_lib:format(
        "%%% @doc\n"
        "%%%    Auto-generated disassembler for ~s\n"
        "%%%    Generated by isa_dis_generate\n"
        "%%% @end\n\n"
        "-module(~s).\n\n"
        "-export([decode/1, disassemble/1]).\n\n",
        [ModuleName, ModuleName]),
    DecodeFun = format_decode_function(Clauses),
    DisassembleFun = format_disassemble_function(),
    iolist_to_binary([Header, DecodeFun, DisassembleFun]).

format_decode_function(Clauses) ->
    ClauseStrs = lists:map(fun format_decode_clause/1, Clauses),
    ErrorClause = "decode(Bin) ->\n    {error, {unknown_opcode, Bin}}.\n",
    [lists:join(";\n", ClauseStrs), ";\n", ErrorClause].

format_decode_clause({Name, BinElems, ModeInfo}) ->
    BinPat = format_bin_pattern(BinElems),
    Result = format_result(Name, BinElems, ModeInfo),
    io_lib:format("decode(<<~s, Rest/binary>>) ->\n    {~s, Rest}", [BinPat, Result]).

format_bin_pattern(BinElems) ->
    Parts = lists:map(fun
        ({fixed, Value, Base, _Str, Size, _Opts}) ->
            io_lib:format("~s:~B", [format_number(Value, Base), Size]);
        ({var, VarName, Size, {Endian, Signed}}) ->
            VarUpper = string:to_upper(VarName),
            TypeSpec = format_type_spec(Endian, Signed),
            io_lib:format("~s:~B~s", [VarUpper, Size, TypeSpec])
    end, BinElems),
    lists:join(", ", Parts).

format_number(Value, 16) ->
    io_lib:format("16#~.16B", [Value]);
format_number(Value, 2) ->
    io_lib:format("2#~.2B", [Value]);
format_number(Value, _Base) ->
    integer_to_list(Value).

format_type_spec(little, true) -> "/signed-little";
format_type_spec(big, true) -> "/signed-big";
format_type_spec(little, false) -> "/little";
format_type_spec(big, false) -> "/big".

format_result(Name, BinElems, ModeInfo) ->
    Vars = [VarName || {var, VarName, _, _} <- BinElems],
    NameStr = format_atom(Name),
    case ModeInfo of
        none ->
            io_lib:format("{~s, []}", [NameStr]);
        %% Opcode-only operands (e.g., ASL A -> reg a)
        {none, OpcodeOps} ->
            OpsStr = format_opcode_operands(OpcodeOps),
            io_lib:format("{~s, [~s]}", [NameStr, OpsStr]);
        %% Mode operand only
        {_ModeName, undefined} when Vars =:= [] ->
            io_lib:format("{~s, []}", [NameStr]);
        {_ModeName, undefined} ->
            VarStr = format_vars(Vars),
            io_lib:format("{~s, [~s]}", [NameStr, VarStr]);
        {_ModeName, OperandInfo} when Vars =:= [] ->
            OpStr = format_operand_type(OperandInfo),
            io_lib:format("{~s, {~s}}", [NameStr, OpStr]);
        {_ModeName, OperandInfo} ->
            VarStr = format_vars(Vars),
            OpStr = format_operand_type(OperandInfo),
            io_lib:format("{~s, {~s, ~s}}", [NameStr, OpStr, VarStr]);
        %% Mode + opcode operands combined
        {_ModeName, OperandInfo, _OpcodeOps} when Vars =:= [] ->
            OpStr = format_operand_type(OperandInfo),
            io_lib:format("{~s, {~s}}", [NameStr, OpStr]);
        {_ModeName, OperandInfo, _OpcodeOps} ->
            VarStr = format_vars(Vars),
            OpStr = format_operand_type(OperandInfo),
            io_lib:format("{~s, {~s, ~s}}", [NameStr, OpStr, VarStr])
    end.

format_opcode_operands(Ops) ->
    Parts = lists:map(fun
        ({reg, RegName}) -> io_lib:format("{reg, ~s}", [RegName])
    end, Ops),
    lists:join(", ", Parts).

format_operand_type({Kind, Type, Index}) ->
    TypeStr = format_type(Type),
    case Index of
        none ->
            io_lib:format("~s, ~s", [Kind, TypeStr]);
        {ind, Components} when is_list(Components) ->
            % Pre-indexed: {ind, [v, x]}
            CompStr = lists:join(", ", [atom_to_list(C) || C <- Components]),
            io_lib:format("~s, ~s, {ind, [~s]}", [Kind, TypeStr, CompStr]);
        {ind, Reg} when is_atom(Reg) ->
            % Post-indexed: {ind, y}
            io_lib:format("~s, ~s, {ind, ~s}", [Kind, TypeStr, Reg]);
        Reg when is_atom(Reg) ->
            io_lib:format("~s, ~s, ~s", [Kind, TypeStr, Reg])
    end.

format_type({Sign, Size}) ->
    case {Sign, Size} of
        {unsigned, 8} -> "u8";
        {unsigned, 16} -> "u16";
        {unsigned, 32} -> "u32";
        {signed, 8} -> "s8";
        {signed, 16} -> "s16";
        {signed, 32} -> "s32";
        _ -> io_lib:format("~w_~w", [Sign, Size])
    end.

format_atom(Atom) when is_atom(Atom) ->
    case is_reserved_word(Atom) of
        true -> io_lib:format("'~s'", [Atom]);
        false -> atom_to_list(Atom)
    end.

is_reserved_word(Atom) ->
    lists:member(Atom, [
        'after', 'and', 'andalso', 'band', 'begin', 'bnot', 'bor', 'bsl',
        'bsr', 'bxor', 'case', 'catch', 'cond', 'div', 'end', 'fun', 'if',
        'let', 'not', 'of', 'or', 'orelse', 'receive', 'rem', 'try', 'when',
        'xor'
    ]).

format_vars([]) ->
    "";
format_vars([V]) ->
    string:to_upper(V);
format_vars(Vars) ->
    VarStrs = [string:to_upper(V) || V <- Vars],
    ["{", lists:join(", ", VarStrs), "}"].

format_disassemble_function() ->
    "\n"
    "disassemble(Bin) ->\n"
    "    disassemble(Bin, []).\n\n"
    "disassemble(<<>>, Acc) ->\n"
    "    lists:reverse(Acc);\n"
    "disassemble(Bin, Acc) ->\n"
    "    case decode(Bin) of\n"
    "        {error, _} = Err ->\n"
    "            {error, {lists:reverse(Acc), Err, Bin}};\n"
    "        {Instr, Rest} ->\n"
    "            disassemble(Rest, [Instr | Acc])\n"
    "    end.\n".

%% Format module - now just returns source
format_module({ok, _ModuleName, Source, _State}) ->
    Source;
format_module({error, Reason}) ->
    {error, Reason}.

%% Write generated module to file
to_file(IsaFile, OutputFile) ->
    to_file(IsaFile, OutputFile, []).

to_file(IsaFile, OutputFile, Opts) ->
    case file(IsaFile, Opts) of
        {ok, _ModuleName, Source, _State} ->
            case file:write_file(OutputFile, Source) of
                ok -> {ok, OutputFile};
                {error, Reason} -> {error, {write_failed, Reason}}
            end;
        {error, Reason} ->
            {error, Reason}
    end.

%% Compile ISA directly to beam
compile(IsaFile) ->
    compile(IsaFile, []).

compile(IsaFile, Opts) ->
    case file(IsaFile, Opts) of
        {ok, ModuleName, Source, _State} ->
            TmpFile = "/tmp/" ++ atom_to_list(ModuleName) ++ ".erl",
            ok = file:write_file(TmpFile, Source),
            case compile:file(TmpFile, [binary, return_errors]) of
                {ok, ModuleName, Binary} ->
                    code:purge(ModuleName),
                    case code:load_binary(ModuleName, TmpFile, Binary) of
                        {module, ModuleName} ->
                            {ok, ModuleName};
                        {error, Reason} ->
                            {error, {load_failed, Reason}}
                    end;
                {error, Errors, Warnings} ->
                    {error, {compile_failed, Errors, Warnings}}
            end;
        {error, Reason} ->
            {error, Reason}
    end.
