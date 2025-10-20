-- Ada package body for mathematical operations
package body MlmKgmfqxg is

   -- Function to add two integers
   function Add(A, B : Integer) return Integer is
   begin
      return A + B;
   end Add;
   
   -- Function to subtract two integers
   function Subtract(A, B : Integer) return Integer is
   begin
      return A - B;
   end Subtract;
   
   -- Function to multiply two integers
   function Multiply(A, B : Integer) return Integer is
   begin
      return A * B;
   end Multiply;
   
   -- Function to divide two integers (returns quotient)
   function Divide(A, B : Integer) return Integer is
   begin
      if B = 0 then
         raise Constraint_Error with "Division by zero";
      end if;
      return A / B;
   end Divide;
   
   -- Function to calculate power of a number
   function Power(Base, Exponent : Integer) return Integer is
      Result : Integer := 1;
      Exp : Integer := Exponent;
   begin
      if Exp < 0 then
         raise Constraint_Error with "Negative exponents not supported";
      end if;
      
      for I in 1..Exp loop
         Result := Result * Base;
      end loop;
      
      if Exp = 0 then
         Result := 1;
      end if;
      
      return Result;
   end Power;
   
   -- Function to calculate absolute value
   function Absolute_Value(Value : Integer) return Integer is
   begin
      if Value < 0 then
         return -Value;
      else
         return Value;
      end if;
   end Absolute_Value;
   
   -- Function to find maximum of two numbers
   function Maximum(A, B : Integer) return Integer is
   begin
      if A > B then
         return A;
      else
         return B;
      end if;
   end Maximum;
   
   -- Function to find minimum of two numbers
   function Minimum(A, B : Integer) return Integer is
   begin
      if A < B then
         return A;
      else
         return B;
      end if;
   end Minimum;

end MlmKgmfqxg;