-- Функция для вычисления площади круга
-- @param r радиус круга
-- @return площадь круга
function circle_area(r)
    if type(r) ~= "number" or r <= 0 then
        error("Радиус должен быть положительным числом")
    end
    return math.pi * r * r
end

return circle_area
