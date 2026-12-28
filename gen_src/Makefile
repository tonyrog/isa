# Compiles what is here. It is only generated on request, see README.md:
#
#   make gen

ERLC=erlc
ERLC_FLAGS=-MMD -MP -MF .$<.d +debug_info
ERL_SOURCES=$(wildcard *.erl)
ERL_OBJECTS=$(ERL_SOURCES:%.erl=../ebin/%.beam)

# Descriptions in ../priv/v1
ISA=6502 6800 z80 riscv riscv64 arm32 arm64 x86_16 x86_32 x86_64

all: $(ERL_OBJECTS)

clean:
	rm -f $(ERL_OBJECTS) .*.d

../ebin/%.beam: %.erl
	$(ERLC) $(ERLC_FLAGS) -o ../ebin $<

gen: $(ISA:%=gen-%)
	$(MAKE) all

gen-%: tools
	erl -noshell -pa ../ebin -eval 'case isa:write("../priv/v1/$*.isa", ".") of {ok,Files} -> io:format("~s~n",[lists:join(" ",Files)]), halt(0); E -> io:format("$*.isa: ~p~n",[E]), halt(1) end.'

tools:
	$(MAKE) -C ../src all

.PHONY: all clean gen tools

-include .*.d
