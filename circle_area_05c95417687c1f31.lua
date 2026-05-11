-- Функция для вычисления площади круга
-- @param radius радиус круга
-- @return площадь круга
function circle_area(radius)
    if type(radius) ~= "number" or radius <= 0 then
        error("Радиус должен быть положительным числом")
    end
    return math.pi * radius * radius
end

return circle_area
