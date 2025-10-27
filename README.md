# Hello Assembly Program

This directory contains an x86 assembly program that prints 'Hello'.

## File
- `hello_5f2b8a.asm`: The assembly program that prints 'Hello'

## How to Assemble and Run

To assemble and run the program:

```bash
# Assemble the program
nasm -f elf32 hello_5f2b8a.asm -o hello_5f2b8a.o

# Link the object file
ld -m elf_i386 hello_5f2b8a.o -o hello_5f2b8a

# Run the executable
./hello_5f2b8a
```

This will output:
```
Hello
```