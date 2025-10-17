package body Math_Pkg is
   
   function Add(A, B : Float) return Float is
   begin
      return A + B;
   end Add;
   
   function Subtract(A, B : Float) return Float is
   begin
      return A - B;
   end Subtract;
   
   function Multiply(A, B : Float) return Float is
   begin
      return A * B;
   end Multiply;
   
   function Divide(A, B : Float) return Float is
   begin
      if B = 0.0 then
         raise Constraint_Error with "Division by zero";
      end if;
      return A / B;
   end Divide;
   
   function Power(Base, Exponent : Float) return Float is
      Result : Float := 1.0;
      Abs_Exponent : Integer := Integer(abs Exponent);
   begin
      -- Simple implementation for integer exponents
      for I in 1 .. Abs_Exponent loop
         Result := Result * Base;
      end loop;
      
      if Exponent < 0.0 then
         return 1.0 / Result;
      else
         return Result;
      end if;
   end Power;
   
   function Square_Root(Value : Float) return Float is
      X : Float := Value;
      Y : Float := 0.0;
   begin
      if Value < 0.0 then
         raise Constraint_Error with "Square root of negative number";
      elsif Value = 0.0 then
         return 0.0;
      else
         -- Newton's method for finding square root
         loop
            Y := (X + Value / X) / 2.0;
            exit when abs(Y - X) < 0.00001;
            X := Y;
         end loop;
         return X;
      end if;
   end Square_Root;
   
   function Absolute_Value(Value : Float) return Float is
   begin
      if Value < 0.0 then
         return -Value;
      else
         return Value;
      end if;
   end Absolute_Value;

end Math_Pkg;