# Function to solve quadratic equations in Julia
# Solves ax² + bx + c = 0
function solve_quadratic(a, b, c)
    # Check if it's actually a quadratic equation
    if a == 0
        if b == 0
            if c == 0
                return "Infinite solutions (0=0)"
            else
                return "No solution (contradiction)"
            end
        else
            # Linear equation: bx + c = 0
            return [-c/b]
        end
    end
    
    # Calculate discriminant
    discriminant = b^2 - 4*a*c
    
    if discriminant > 0
        # Two real roots
        sqrt_discriminant = sqrt(discriminant)
        root1 = (-b + sqrt_discriminant) / (2*a)
        root2 = (-b - sqrt_discriminant) / (2*a)
        return [root1, root2]
    elseif discriminant == 0
        # One repeated root
        root = -b / (2*a)
        return [root]
    else
        # Complex roots
        real_part = -b / (2*a)
        imaginary_part = sqrt(-discriminant) / (2*a)
        root1 = complex(real_part, imaginary_part)
        root2 = complex(real_part, -imaginary_part)
        return [root1, root2]
    end
end

# Example usage:
println("Example: Solve x² - 5x + 6 = 0")
roots = solve_quadratic(1, -5, 6)
println("Roots: ", roots)

println("\nExample: Solve x² + 2x + 1 = 0")
roots = solve_quadratic(1, 2, 1)
println("Roots: ", roots)

println("\nExample: Solve x² + x + 1 = 0 (complex roots)")
roots = solve_quadratic(1, 1, 1)
println("Roots: ", roots)