package Math_Operations is

   -- Сложение двух целых чисел
   function Add (A, B : Integer) return Integer;

   -- Вычитание двух целых чисел
   function Subtract (A, B : Integer) return Integer;

   -- Умножение двух целых чисел
   function Multiply (A, B : Integer) return Integer;

   -- Деление двух целых чисел (возвращает 0 при делении на ноль)
   function Divide (A, B : Integer) return Integer;

   -- Возведение в степень (целое число в натуральную степень)
   function Power (Base : Integer; Exponent : Natural) return Integer;

   -- Факториал числа
   function Factorial (N : Natural) return Integer;

   -- Абсолютное значение
   function Absolute_Value (N : Integer) return Integer;

   -- Минимум из двух чисел
   function Min (A, B : Integer) return Integer;

   -- Максимум из двух чисел
   function Max (A, B : Integer) return Integer;

end Math_Operations;
