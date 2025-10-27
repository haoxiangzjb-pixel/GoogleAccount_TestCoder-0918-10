# Makefile for C++ project
# Standard naming convention is 'Makefile' without extension

CXX = g++
CXXFLAGS = -Wall -Wextra -std=c++17
LDFLAGS = 
SOURCES = $(wildcard *.cpp)
OBJECTS = $(SOURCES:.cpp=.o)
TARGET = app

# Default target
all: build

# Build target
build: $(TARGET)

$(TARGET): $(OBJECTS)
	$(CXX) $(OBJECTS) -o $(TARGET) $(LDFLAGS)

%.o: %.cpp
	$(CXX) $(CXXFLAGS) -c $< -o $@

# Test target (assumes you have test files)
test: build
	@echo "Running tests..."
	# Add your test command here, for example:
	# ./test_runner
	# Or if you have a separate test target:
	# make -C tests run
	@echo "Tests completed."

# Clean target
clean:
	rm -f $(OBJECTS) $(TARGET)
	@echo "Cleaned build artifacts."

# Additional helpful targets
.PHONY: all build test clean