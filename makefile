EXE	     := $(shell basename $$PWD)
DEBUG    := $(EXE)-dbg
CXX      := $(HOME)/local/gcc-16.2.0/bin/g++
TAGFILE  := cxxtags.vi
BOOST    := ~/local/boost_1_92_0
CXXFLAGS :=             \
    -D_GLIBCXX_DEBUG    \
    -fsanitize=address  \
    -g                  \
    -ggdb               \
    -O0                 \
    -I $(BOOST)/include \
    -std=c++23          \
    -W                  \
    -Wall               \
    -Wcast-align        \
    -Werror             \
    -Wextra             \
    -Wno-uninitialized  \
    -Wunused            \

%: %.cpp
	$(CXX) -DDEBUG=0 $(CXXFLAGS) $< -o $@

%-dbg: %.cpp
	$(CXX) -DDEBUG=1 $(CXXFLAGS) $< -o $@

.PHONY: clean all tags exe debug

exe: $(EXE)

debug: $(DEBUG)

tags:
	rm -f $(TAGFILE) && ctags --excmd=number  --recurse --sort=1 --c++-kinds=+p --fields=+iaS --extras=+q --language-force=C++ -f $(TAGFILE) $(realpath -m .)

all: exe debug tags

clean:
	-rm -f $(EXE)
	-rm -f $(DEBUG)
	-rm -f $(TAGFILE)

