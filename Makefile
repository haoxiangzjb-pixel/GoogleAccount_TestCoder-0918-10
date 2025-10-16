# Makefile for C++ project

# Compiler
CXX = g++

# Compiler flags
CXXFLAGS = -Wall -Wextra -std=c++17 -g

# Source directory
SRCDIR = src

# Build directory
BUILDDIR = build

# Test directory
TESTDIR = test

# Executable name
TARGET = main

# Source files (adjust these based on your actual source files)
SOURCES = $(wildcard $(SRCDIR)/*.cpp)
OBJECTS = $(SOURCES:$(SRCDIR)/%.cpp=$(BUILDDIR)/%.o)

# Test source files (adjust these based on your actual test files)
TEST_SOURCES = $(wildcard $(TESTDIR)/*.cpp)
TEST_TARGET = test_runner

.PHONY: all build test clean run

# Default target
all: build

# Build target
build: $(TARGET)
	@echo "Build completed."

# Link the executable
$(TARGET): $(OBJECTS)
	$(CXX) $(OBJECTS) -o $(BUILDDIR)/$(TARGET)

# Compile source files
$(BUILDDIR)/%.o: $(SRCDIR)/%.cpp | $(BUILDDIR)
	$(CXX) $(CXXFLAGS) -c $< -o $@

# Create build directory
$(BUILDDIR):
	mkdir -p $(BUILDDIR)

# Test target
test: build-tests run-tests

# Build test executable
build-tests: $(OBJECTS)
	@if [ -n "$(TEST_SOURCES)" ]; then \
		$(CXX) $(CXXFLAGS) $(OBJECTS) $(TEST_SOURCES) -o $(BUILDDIR)/$(TEST_TARGET); \
		echo "Tests built successfully."; \
	else \
		echo "No test files found in $(TESTDIR)"; \
	fi

# Run tests
run-tests:
	@if [ -f "$(BUILDDIR)/$(TEST_TARGET)" ]; then \
		echo "Running tests..."; \
		$(BUILDDIR)/$(TEST_TARGET); \
	else \
		echo "No test executable found. Run 'make build-tests' first."; \
	fi

# Clean target
clean:
	rm -rf $(BUILDDIR)/*

# Run the executable
run: build
	./$(BUILDDIR)/$(TARGET)

# Install dependencies (if needed)
install-deps:
	@echo "Installing dependencies (if any)..."
	# Add commands to install dependencies here if needed

help:
	@echo "Available targets:"
	@echo "  all      - Build the project (default)"
	@echo "  build    - Build the project"
	@echo "  test     - Build and run tests"
	@echo "  clean    - Remove build artifacts"
	@echo "  run      - Build and run the executable"
	@echo "  help     - Show this help message"