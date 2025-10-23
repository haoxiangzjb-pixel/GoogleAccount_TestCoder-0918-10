# x86 Assembly function to add two numbers
# Function takes two integer arguments and returns their sum

.section .text
.global add_numbers

add_numbers:
    # Function prologue
    push %rbp
    mov %rsp, %rbp
    
    # Load the two arguments (assuming they're passed in %rdi and %rsi for System V ABI)
    mov %rdi, %rax    # First argument to %rax
    add %rsi, %rax    # Add second argument to %rax
    
    # Function epilogue
    pop %rbp
    ret               # Return value is in %rax