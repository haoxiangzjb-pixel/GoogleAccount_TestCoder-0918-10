function calculate_circle_area(radius)
    return math.pi * radius * radius
end

-- Пример использования
local radius = 5
local area = calculate_circle_area(radius)
print("Площадь круга с радиусом " .. radius .. " равна " .. area)