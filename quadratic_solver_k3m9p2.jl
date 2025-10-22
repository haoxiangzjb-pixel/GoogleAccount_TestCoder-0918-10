# Julia function to solve quadratic equations
# Solves equations of the form ax^2 + bx + c = 0

function solve_quadratic(a, b, c)
    """
    Solves a quadratic equation ax^2 + bx + c = 0
    Returns a tuple of the two solutions (or the same value twice if discriminant is 0)
    Returns complex numbers if discriminant is negative
    """
    
    # Calculate discriminant
    discriminant = b^2 - 4*a*c
    
    # Calculate solutions using quadratic formula
    sqrt_discriminant = sqrt(complex(discriminant))  # Using complex to handle negative discriminants
    
    x1 = (-b + sqrt_discriminant) / (2*a)
    x2 = (-b - sqrt_discriminant) / (2*a)
    
    return x1, x2
end

# Example usage:
println("Example: Solving x^2 - 5x + 6 = 0")
a, b, c = 1, -5, 6
x1, x2 = solve_quadratic(a, b, c)
println("x1 = ", x1)
println("x2 = ", x2)

println("\nExample: Solving x^2 + 2x + 5 = 0 (complex solutions)")
a, b, c = 1, 2, 5
x1, x2 = solve_quadratic(a, b, c)
println("x1 = ", x1)
println("x2 = ", x2)

println("\nExample: Solving x^2 - 4x + 4 = 0 (repeated root)")
a, b, c = 1, -4, 4
x1, x2 = solve_quadratic(a, b, c)
println("x1 = ", x1)
println("x2 = ", x2)