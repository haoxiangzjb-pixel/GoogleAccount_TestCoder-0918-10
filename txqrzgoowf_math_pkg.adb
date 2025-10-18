-- Ada package for mathematical operations
-- File: txqrzgoowf_math_pkg.adb

with Ada.Text_IO; use Ada.Text_IO;

package body Math_Pkg is

   function Add(A, B : Integer) return Integer is
   begin
      return A + B;
   end Add;

   function Subtract(A, B : Integer) return Integer is
   begin
      return A - B;
   end Subtract;

   function Multiply(A, B : Integer) return Integer is
   begin
      return A * B;
   end Multiply;

   function Divide(A, B : Integer) return Integer is
   begin
      if B = 0 then
         Put_Line("Error: Division by zero");
         return 0;
      else
         return A / B;
      end if;
   end Divide;

   function Power(Base : Integer; Exponent : Integer) return Integer is
      Result : Integer := 1;
      I : Integer;
   begin
      for I in 1..Exponent loop
         Result := Result * Base;
      end loop;
      return Result;
   end Power;

   function Modulo(A, B : Integer) return Integer is
   begin
      return A mod B;
   end Modulo;

   function Factorial(N : Integer) return Integer is
      Result : Integer := 1;
      I : Integer;
   begin
      if N <= 1 then
         return 1;
      end if;
      
      for I in 2..N loop
         Result := Result * I;
      end loop;
      return Result;
   end Factorial;

end Math_Pkg;