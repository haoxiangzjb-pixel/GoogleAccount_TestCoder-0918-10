# Функция для решения квадратного уравнения ax^2 + bx + c = 0
function solve_quadratic(a, b, c)
    if a == 0
        error("Коэффициент 'a' не может быть равен нулю")
    end
    
    D = b^2 - 4*a*c
    
    if D > 0
        x1 = (-b + sqrt(D)) / (2*a)
        x2 = (-b - sqrt(D)) / (2*a)
        return (x1, x2)
    elseif D == 0
        x = -b / (2*a)
        return (x,)
    else
        real_part = -b / (2*a)
        imag_part = sqrt(-D) / (2*a)
        return (complex(real_part, imag_part), complex(real_part, -imag_part))
    end
end

# Пример использования:
# println(solve_quadratic(1, -3, 2))   # Корни: 2.0 и 1.0
# println(solve_quadratic(1, 2, 1))    # Один корень: -1.0
# println(solve_quadratic(1, 0, 1))    # Комплексные корни