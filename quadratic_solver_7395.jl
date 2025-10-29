# Julia function to solve quadratic equations
# Solves equations of the form ax^2 + bx + c = 0

function solve_quadratic(a, b, c)
    # Check if 'a' is zero, which would make it a linear equation
    if a == 0
        if b == 0
            # If both a and b are zero, there is no solution or infinite solutions
            if c == 0
                println("Infinite solutions (all x satisfy the equation)")
                return []
            else
                println("No solution (inconsistent equation)")
                return []
            end
        else
            # Linear equation: bx + c = 0
            x = -c / b
            println("Linear equation solution: x = $x")
            return [x]
        end
    end

    # Calculate the discriminant
    discriminant = b^2 - 4*a*c
    
    if discriminant > 0
        # Two real solutions
        x1 = (-b + sqrt(discriminant)) / (2*a)
        x2 = (-b - sqrt(discriminant)) / (2*a)
        println("Two real solutions:")
        println("x1 = $x1")
        println("x2 = $x2")
        return [x1, x2]
    elseif discriminant == 0
        # One real solution (repeated root)
        x = -b / (2*a)
        println("One real solution (repeated root): x = $x")
        return [x]
    else
        # Complex solutions
        real_part = -b / (2*a)
        imaginary_part = sqrt(-discriminant) / (2*a)
        x1 = complex(real_part, imaginary_part)
        x2 = complex(real_part, -imaginary_part)
        println("Two complex solutions:")
        println("x1 = $x1")
        println("x2 = $x2")
        return [x1, x2]
    end
end

# Example usage:
# solve_quadratic(1, -5, 6)  # Should give x = 2, 3
# solve_quadratic(1, -2, 1)  # Should give x = 1 (repeated root)
# solve_quadratic(1, 0, 1)   # Should give complex solutions