# Method to calculate factorial of a number
def factorial(n)
  # Check if the input is non-negative
  return 1 if n < 0
  # Calculate factorial using reduce
  (1..n).reduce(1, :*)
end

# Example usage:
# puts factorial(5) # Output: 120
# puts factorial(0) # Output: 1