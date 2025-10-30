# Función para resolver una ecuación lineal de la forma ax + b = 0
function solve_linear_eq(a, b)
    if a == 0
        if b == 0
            return "Infinitas soluciones (cualquier x satisface la ecuación)"
        else
            return "No tiene solución (ecuación inconsistente)"
        end
    else
        x = -b / a
        return x
    end
end

# Ejemplo de uso
println("Ejemplos de resolución de ecuaciones lineales:")
println("Ecuación 2x + 6 = 0, solución: ", solve_linear_eq(2, 6))
println("Ecuación 5x - 10 = 0, solución: ", solve_linear_eq(5, -10))
println("Ecuación 0x + 0 = 0, solución: ", solve_linear_eq(0, 0))
println("Ecuación 0x + 5 = 0, solución: ", solve_linear_eq(0, 5))