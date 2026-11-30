EXE	:= $(shell basename $$PWD)

GCC = ~/local/gcc-16.2.0
CXX = $(GCC)/bin/g++
CC = $(GCC)/bin/g++
BOOST = ~/local/boost_1_92_0

CXXFLAGS = \
		-fno-inline \
		-fno-strict-aliasing \
		-g \
		-I $(BOOST)/include \
		-std=c++0x \
		-W \
		-Wall \
		-Wcast-align \
		-Werror \
		-Wextra \
		-Wnon-virtual-dtor \
		-Wno-uninitialized \
		-Wunused \
		-Wwrite-strings \

.PHONY: memo

memo: $(EXE)
	@echo "*** Running Requires export LD_LIBRARY_PATH=$(BOOST)/lib ***"

$(EXE):

.PHONY: clean
clean:
	-rm -f *.o
	-rm -f $(EXE)
