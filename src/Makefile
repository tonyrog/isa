#@BEGIN-APP-DEFAULT-RULES@
APP=$(shell basename `cd ..; pwd`)
ERLC="$(shell which erlc)"
ERLC_FLAGS=-MMD -MP -MF .$<.d -I ../.. +debug_info
YRL_SRC=$(wildcard *.yrl)
XRL_SRC=$(wildcard *.xrl)
ERL_SOURCES=$(wildcard *.erl) $(YRL_SRC:%.yrl=%.erl) $(XRL_SRC:%.xrl=%.erl)
ERL_OBJECTS=$(ERL_SOURCES:%.erl=../ebin/%.beam)
ALL_OBJECTS=$(ERL_OBJECTS)
ERL_MODULES=$(ERL_SOURCES:%.erl=%)
comma=,
empty=
space = $(empty) $(empty)
MODULES=$(subst $(space),$(comma),$(ERL_MODULES))
VERSION=$(shell git describe --always --tags)
APP_SRC=$(APP).app.src
APP_TARGET=../ebin/$(APP).app

.PRECIOUS: $(YRL_SRC:%.yrl=%.erl) $(XRL_SRC:%.xrl=%.erl)

all: $(APP_TARGET) $(ALL_OBJECTS)

clean:
	rm -f $(ALL_OBJECTS) *.core .*.d

../ebin/%.beam: %.erl
	$(ERLC) $(ERLC_FLAGS) -o ../ebin $<

%.erl: %.yrl
	$(ERLC) $<

%.erl: %.xrl
	$(ERLC) $<

$(APP_TARGET): $(APP_SRC)
	sed -e 's;{vsn,.*git};{vsn,"$(VERSION)"};' -e 's;"@@MODULES@@";$(MODULES);' $(APP_SRC) > $(APP_TARGET)

.%.d: ;

-include .*.d
#@END-APP-DEFAULT-RULES@

# Modules generated from the descriptions in priv/v1
ISA_GEN=../ebin/isa.beam ../ebin/isa_parse.beam ../ebin/isa_scan.beam \
	../ebin/isa_sem.beam ../ebin/isa_asm.beam ../ebin/isa_dis_generate.beam \
	../ebin/isa_asm_generate.beam ../ebin/isa_sim_generate.beam
M6502=m6502_dis m6502_asm m6502_sim
M6800=m6800_dis m6800_asm m6800_sim
Z80=z80_dis z80_asm z80_sim
RISCV=riscv32_dis riscv32_asm riscv32_sim
ARM=arm32_dis arm32_asm arm32_sim
GENERATED=$(M6502) $(M6800) $(Z80) $(RISCV) $(ARM)

all: $(GENERATED:%=../ebin/%.beam)

$(M6502:%=%.erl): ../priv/v1/6502.isa $(ISA_GEN)
	$(GENERATE)

$(M6800:%=%.erl): ../priv/v1/6800.isa $(ISA_GEN)
	$(GENERATE)

$(Z80:%=%.erl): ../priv/v1/z80.isa $(ISA_GEN)
	$(GENERATE)

$(RISCV:%=%.erl): ../priv/v1/riscv.isa $(ISA_GEN)
	$(GENERATE)

$(ARM:%=%.erl): ../priv/v1/arm32.isa $(ISA_GEN)
	$(GENERATE)

# m6502_dis.erl is dis from the description
GENERATE=erl -noshell -pa ../ebin -eval 'case isa:write("$<", ".", [$(lastword $(subst _, ,$(basename $@)))]) of {ok,_} -> halt(0); E -> io:format("$<: ~p~n",[E]), halt(1) end.'
