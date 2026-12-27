#@BEGIN-DIR-DEFAULT-RULES@
all:
	@if [ -d "src" -a -f "src/Makefile" ]; then (cd src && $(MAKE) all); fi
	@if [ -d "c_src" -a -f "c_src/Makefile" ]; then (cd c_src && $(MAKE) all); fi
	@if [ -d "test" -a -f "test/Makefile" ]; then (cd test && $(MAKE) all); fi

clean:
	@if [ -d "src" -a -f "src/Makefile" ]; then (cd src && $(MAKE) clean); fi
	@if [ -d "c_src" -a -f "c_src/Makefile" ]; then (cd c_src && $(MAKE) clean); fi
	@if [ -d "test" -a -f "test/Makefile" ]; then (cd test && $(MAKE) clean); fi
#@END-DIR-DEFAULT-RULES@

# gen_src is generated from priv/v1, and checked in. This only compiles it,
# make -C gen_src gen generates it again
all: all-gen_src
clean: clean-gen_src

all-gen_src:
	$(MAKE) -C gen_src all

clean-gen_src:
	$(MAKE) -C gen_src clean

.PHONY: all clean all-gen_src clean-gen_src
