# Makefile for C++ project

# Compiler
CXX = g++

# Compiler flags
CXXFLAGS = -Wall -Wextra -std=c++17 -g

# Target executable name
TARGET = main

# Source files
SOURCES = $(wildcard *.cpp)

# Object files
OBJECTS = $(SOURCES:.cpp=.o)

# Test target
TEST_TARGET = test

# Default target
all: build

# Build target
build: $(TARGET)
	@echo "Build completed successfully!"

# Link object files to create executable
$(TARGET): $(OBJECTS)
	$(CXX) $(OBJECTS) -o $(TARGET)

# Compile source files to object files
%.o: %.cpp
	$(CXX) $(CXXFLAGS) -c $< -o $@

# Test target
test: build
	@echo "Running tests..."
	@if [ -f $(TEST_TARGET) ]; then \
		./$(TEST_TARGET); \
	else \
		@echo "No test executable found. Build your tests first."; \
	fi

# Clean target
clean:
	rm -f $(OBJECTS) $(TARGET)
	@echo "Clean completed!"

# Clean all (including test executable)
clean-all: clean
	rm -f $(TEST_TARGET)
	@echo "Full clean completed!"

# Help target
help:
	@echo "Available targets:"
	@echo "  build     - Compile and build the project"
	@echo "  test      - Run tests"
	@echo "  clean     - Remove object files and executable"
	@echo "  clean-all - Remove all build artifacts including tests"
	@echo "  help      - Show this help message"
	@echo "  all       - Build the project (default)"

.PHONY: all build test clean clean-all help