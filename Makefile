# Makefile with compile and clean targets

CC = gcc
CFLAGS = -Wall -g
TARGET = program
SOURCES = $(wildcard *.c)
OBJECTS = $(SOURCES:.c=.o)

# Default target
all: $(TARGET)

# Compile target
$(TARGET): $(OBJECTS)
	$(CC) $(OBJECTS) -o $(TARGET)

# Compile .c files to .o files
%.o: %.c
	$(CC) $(CFLAGS) -c $< -o $@

# Clean target - removes object files and executable
clean:
	rm -f $(OBJECTS) $(TARGET)

# Clean all - removes object files, executable, and other generated files
clean-all: clean
	rm -f *.out *.log *~

# Help target
help:
	@echo "Available targets:"
	@echo "  all      - Build the program (default)"
	@echo "  clean    - Remove object files and executable"
	@echo "  clean-all - Remove all generated files"
	@echo "  help     - Show this help message"