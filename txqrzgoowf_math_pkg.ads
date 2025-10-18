-- Ada package specification for mathematical operations
-- File: txqrzgoowf_math_pkg.ads

package Math_Pkg is

   function Add(A, B : Integer) return Integer;
   function Subtract(A, B : Integer) return Integer;
   function Multiply(A, B : Integer) return Integer;
   function Divide(A, B : Integer) return Integer;
   function Power(Base : Integer; Exponent : Integer) return Integer;
   function Modulo(A, B : Integer) return Integer;
   function Factorial(N : Integer) return Integer;

end Math_Pkg;