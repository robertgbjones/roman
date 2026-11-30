EXE	:= $(shell basename $$PWD)

GCC = ~/local/gcc-16.2.0
CXX = $(GCC)/bin/g++
CC = $(GCC)/bin/g++
BOOST = ~/local/boost_1_92_0

CXXFLAGS = \
		-g \
		-std=c++0x \
		-Werror \
		-W \
		-fno-strict-aliasing \
		-fno-inline \
		-Wall \
		-Wno-uninitialized \
		-Wcast-align \
		-Wwrite-strings \
		-Wunused \
		-Wnon-virtual-dtor \
		-Wextra \
		-I $(BOOST)/include \

.PHONY: memo

memo: $(EXE)
	@echo "*** Running Requires export LD_LIBRARY_PATH=$(BOOST)/lib ***"

$(EXE):

.PHONY: clean
clean:
	-rm -f *.o
	-rm -f $(EXE)
