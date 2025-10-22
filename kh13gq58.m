function avg = compute_mean(vec)
%COMPUTE_MEAN Вычисляет среднее значение вектора
%   AVG = COMPUTE_MEAN(VEC) возвращает среднее значение элементов вектора VEC.
%   Входной аргумент VEC должен быть вектором чисел.
%   Возвращаемое значение AVG - это скаляр, представляющий среднее значение.

    if isempty(vec)
        avg = NaN; % Возвращаем NaN, если вектор пуст
    else
        avg = sum(vec) / length(vec); % Вычисляем среднее значение
    end
end