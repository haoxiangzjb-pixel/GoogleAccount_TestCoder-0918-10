# Makefile for compilation and cleanup

# Compiler and flags
CC = gcc
CFLAGS = -Wall -Wextra -std=c99
TARGET = program
SOURCES = $(wildcard *.c)
OBJECTS = $(SOURCES:.c=.o)

# Define the name of the executable as a separate variable
EXECUTABLE_NAME := my_executable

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

# Clean all (including dependencies)
clean-all: clean
	rm -f *.d

# Run the program
run: $(TARGET)
	./$(TARGET)

# Phony targets
.PHONY: all clean clean-all run

# Target to save the executable name to a file with a random name
save_random_name:
	@random_file=random_name_file_$$$$.txt; \
	echo $(EXECUTABLE_NAME) > $$random_file; \
	echo "Executable name saved to $$random_file"

# Additional phony target for the new functionality
.PHONY: all clean clean-all run save_random_name