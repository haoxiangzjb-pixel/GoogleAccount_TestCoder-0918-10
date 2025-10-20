import math

def factorial_math(n):
    """
    Calculate the factorial of a number using the math library.
    
    Args:
        n (int): A non-negative integer
    
    Returns:
        int: The factorial of n
    
    Raises:
        ValueError: If n is negative
        TypeError: If n is not an integer
    """
    if not isinstance(n, int):
        raise TypeError("Input must be an integer")
    
    if n < 0:
        raise ValueError("Factorial is not defined for negative numbers")
    
    return math.factorial(n)


# Example usage
if __name__ == "__main__":
    print(f"Factorial of 5 (math lib) is: {factorial_math(5)}")
    print(f"Factorial of 0 (math lib) is: {factorial_math(0)}")
    print(f"Factorial of 12 (math lib) is: {factorial_math(12)}")