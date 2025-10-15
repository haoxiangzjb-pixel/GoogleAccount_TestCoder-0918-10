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

# Linking
$(TARGET): $(OBJECTS)
	$(CC) $(OBJECTS) -o $(TARGET)

# Compilation
%.o: %.c
	$(CC) $(CFLAGS) -c $< -o $@

# Clean target
clean:
	rm -f $(OBJECTS) $(TARGET)

# Clean all (including any backup files)
cleanall: clean
	rm -f *~ *.bak *.o

# Help target
help:
	@echo "Available targets:"
	@echo "  all     - Build the program"
	@echo "  clean   - Remove object files and executable"
	@echo "  cleanall - Remove all build files and backups"
	@echo "  help    - Show this help message"