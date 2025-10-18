package body Math_Operations is
   
   function Add(A, B : in Float) return Float is
   begin
      return A + B;
   end Add;
   
   function Subtract(A, B : in Float) return Float is
   begin
      return A - B;
   end Subtract;
   
   function Multiply(A, B : in Float) return Float is
   begin
      return A * B;
   end Multiply;
   
   function Divide(A, B : in Float) return Float is
   begin
      if B = 0.0 then
         raise Constraint_Error with "Division by zero";
      end if;
      return A / B;
   end Divide;
   
   function Power(Base : in Float; Exponent : in Integer) return Float is
      Result : Float := 1.0;
      Abs_Exponent : Integer := Exponent;
   begin
      if Exponent < 0 then
         Abs_Exponent := -Exponent;
         for I in 1..Abs_Exponent loop
            Result := Result * Base;
         end loop;
         return 1.0 / Result;
      else
         for I in 1..Abs_Exponent loop
            Result := Result * Base;
         end loop;
         return Result;
      end if;
   end Power;
   
   function Square_Root(Value : in Float) return Float is
      X : Float := Value;
      Y : Float;
   begin
      if Value < 0.0 then
         raise Constraint_Error with "Square root of negative number";
      end if;
      
      if Value = 0.0 then
         return 0.0;
      end if;
      
      loop
         Y := (X + Value / X) / 2.0;
         exit when abs(Y - X) < 1.0E-7;
         X := Y;
      end loop;
      
      return X;
   end Square_Root;
   
   function Absolute_Value(Value : in Float) return Float is
   begin
      if Value < 0.0 then
         return -Value;
      else
         return Value;
      end if;
   end Absolute_Value;

end Math_Operations;