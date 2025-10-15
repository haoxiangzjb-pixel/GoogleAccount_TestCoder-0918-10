# Makefile for a simple C++ project

# Compiler
CXX = g++

# Compiler flags
CXXFLAGS = -Wall -Wextra -std=c++17

# Source files
SOURCES = main.cpp

# Object files
OBJECTS = $(SOURCES:.cpp=.o)

# Executable name
TARGET = my_program

# Test executable name
TEST_TARGET = test_$(TARGET)

# Default target
all: $(TARGET)

# Build the main executable
$(TARGET): $(OBJECTS)
	$(CXX) $(OBJECTS) -o $(TARGET)

# Compile source files into object files
%.o: %.cpp
	$(CXX) $(CXXFLAGS) -c $< -o $@

# Build the test executable (example using a hypothetical test source)
test: CXXFLAGS += -DTESTING
test: $(TEST_TARGET)
	./$(TEST_TARGET)

$(TEST_TARGET): test_main.cpp $(OBJECTS)
	$(CXX) $(CXXFLAGS) $^ -o $(TEST_TARGET)

# Clean build artifacts
clean:
	rm -f $(OBJECTS) $(TARGET) $(TEST_TARGET)

# Declare phony targets
.PHONY: all test clean