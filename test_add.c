#include <stdio.h>

// Declare the assembly function
extern int add_numbers(long a, long b);

int main() {
    long num1 = 15;
    long num2 = 25;
    
    int result = add_numbers(num1, num2);
    
    printf("The sum of %ld and %ld is %d\n", num1, num2, result);
    
    return 0;
}