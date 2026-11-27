CXXFLAGS ?= -std=c++17 -O0 -g -Wall -Wextra
SOURCES := $(wildcard sources/*.cpp)
HEADERS := $(wildcard headers/*.h)

.PHONY: all clean
all: stack

stack: $(SOURCES) $(HEADERS)
	$(CXX) $(CPPFLAGS) $(CXXFLAGS) $(LDFLAGS) $(SOURCES) $(LDLIBS) -o $@

clean:
	$(RM) stack
