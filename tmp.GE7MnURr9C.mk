# Makefile for compilation and cleanup

# Compiler
CC = gcc

# Compiler flags
CFLAGS = -Wall -g

# Source files
SOURCES = $(wildcard *.c)

# Object files
OBJECTS = $(SOURCES:.c=.o)

# Executable name
TARGET = program

# Default target
all: $(TARGET)

# Link object files to create executable
$(TARGET): $(OBJECTS)
	$(CC) $(OBJECTS) -o $(TARGET)

# Compile source files to object files
%.o: %.c
	$(CC) $(CFLAGS) -c $< -o $@

# Clean compiled files
clean:
	rm -f $(OBJECTS) $(TARGET)

# Clean all including backup files
distclean: clean
	rm -f *~ *.bak

# Help target
help:
	@echo "Available targets:"
	@echo "  all      - Compile the program (default)"
	@echo "  clean    - Remove object files and executable"
	@echo "  distclean - Remove all generated files"
	@echo "  help     - Show this help message"

.PHONY: all clean distclean help