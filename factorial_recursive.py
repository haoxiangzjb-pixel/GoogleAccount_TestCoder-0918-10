def factorial_recursive(n):
    """
    Calculate the factorial of a number using recursion.
    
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
    
    if n == 0 or n == 1:
        return 1
    
    return n * factorial_recursive(n - 1)


# Example usage
if __name__ == "__main__":
    print(f"Factorial of 5 (recursive) is: {factorial_recursive(5)}")
    print(f"Factorial of 0 (recursive) is: {factorial_recursive(0)}")
    print(f"Factorial of 7 (recursive) is: {factorial_recursive(7)}")