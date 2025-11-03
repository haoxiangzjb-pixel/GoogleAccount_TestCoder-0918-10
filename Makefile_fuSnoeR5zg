# Makefile for C++ project
CXX = g++
CXXFLAGS = -Wall -Wextra -std=c++17
DEBUG_FLAGS = -g -O0
RELEASE_FLAGS = -O2
LDFLAGS = 
SOURCES = $(wildcard *.cpp)
OBJECTS = $(SOURCES:.cpp=.o)
TARGET = main

# Default target
all: build

# Build target
build: $(TARGET)

$(TARGET): $(OBJECTS)
	$(CXX) $(LDFLAGS) -o $@ $^

%.o: %.cpp
	$(CXX) $(CXXFLAGS) $(RELEASE_FLAGS) -c $< -o $@

# Debug build target
debug: CXXFLAGS += $(DEBUG_FLAGS)
debug: TARGET = main_debug
debug: $(OBJECTS)
	$(CXX) $(LDFLAGS) -o $(TARGET) $(OBJECTS)
	@echo "Debug build completed"

# Test target (assumes you have test files)
test: build
	@echo "Running tests..."
	# Add your test command here, for example:
	# ./test_runner
	# Or if you have unit tests:
	# ./unit_tests
	@echo "Tests completed"

# Clean target
clean:
	rm -f *.o $(TARGET) main_debug
	@echo "Build artifacts cleaned"

# Phony targets
.PHONY: all build test clean debug