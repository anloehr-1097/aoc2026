CXX      :=clang++
CXXFLAGS := -std=c++20 -O2 -Wall -Wextra

SRCS := $(wildcard day*/main.cpp)
BINS := $(patsubst %/main.cpp,%.out,$(SRCS))
DIRS := $(filter %/,$(wildcard day*/))

.PHONY: all clean run

all: $(BINS) compile_commands.json

# `make run 01` (or `make run 1`) builds and runs that day's binary.
ifeq (run,$(firstword $(MAKECMDGOALS)))
  RUN_ARG := $(word 2,$(MAKECMDGOALS))
  ifeq ($(RUN_ARG),)
    $(error Usage: make run <day>  (e.g. make run 01))
  endif
  DAY := $(shell printf '%02d' $(RUN_ARG))
  # Treat the day argument as a no-op goal so make doesn't complain about it.
  $(eval $(RUN_ARG):;@:)
endif

run: day$(DAY).out
	cd day$(DAY) && ../day$(DAY).out

%.out: %/main.cpp
	$(CXX) $(CXXFLAGS) -o $@ $<

# One entry per day folder, so clangd works even before main.cpp is written.
compile_commands.json: Makefile $(DIRS)
	@{ echo '['; \
	sep=''; \
	for dir in $(DIRS); do \
		dir=$${dir%/}; \
		printf '%b  {"directory": "$(CURDIR)", "command": "$(CXX) $(CXXFLAGS) -c %s/main.cpp", "file": "%s/main.cpp"}' \
			"$$sep" "$$dir" "$$dir"; \
		sep=',\n'; \
	done; \
	echo; echo ']'; } > $@

clean:
	rm -f $(BINS)
