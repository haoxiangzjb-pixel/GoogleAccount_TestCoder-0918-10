-- Ada package body for mathematical operations
package body Math_Ops is
   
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
   
   function Divide(A, B : Integer) return Float is
   begin
      if B = 0 then
         raise Constraint_Error with "Division by zero";
      end if;
      return Float(A) / Float(B);
   end Divide;
   
   function Power(Base : Integer; Exponent : Natural) return Integer is
      Result : Integer := 1;
      Temp_Base : Integer := Base;
      Temp_Exponent : Natural := Exponent;
   begin
      while Temp_Exponent > 0 loop
         if Temp_Exponent mod 2 = 1 then
            Result := Result * Temp_Base;
         end if;
         Temp_Base := Temp_Base * Temp_Base;
         Temp_Exponent := Temp_Exponent / 2;
      end loop;
      return Result;
   end Power;
   
   function Absolute_Value(Num : Integer) return Integer is
   begin
      if Num < 0 then
         return -Num;
      else
         return Num;
      end if;
   end Absolute_Value;
   
   function Factorial(N : Natural) return Natural is
      Result : Natural := 1;
      I : Natural;
   begin
      for I in 2..N loop
         Result := Result * I;
      end loop;
      return Result;
   end Factorial;
   
   function Max(A, B : Integer) return Integer is
   begin
      if A > B then
         return A;
      else
         return B;
      end if;
   end Max;
   
   function Min(A, B : Integer) return Integer is
   begin
      if A < B then
         return A;
      else
         return B;
      end if;
   end Min;
   
   function Is_Prime(N : Natural) return Boolean is
   begin
      if N <= 1 then
         return False;
      elsif N = 2 then
         return True;
      elsif N mod 2 = 0 then
         return False;
      else
         for I in 3..Natural'Last loop
            if I * I > N then
               exit;
            end if;
            if N mod I = 0 then
               return False;
            end if;
            if I = Integer'Last then -- Prevent overflow
               exit;
            end if;
         end loop;
         return True;
      end if;
   end Is_Prime;

end Math_Ops;