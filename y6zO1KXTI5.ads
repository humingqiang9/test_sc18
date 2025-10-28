--  Ada package for mathematical operations
package Math_Operations is

   -- Function to add two numbers
   function Add(A, B : Float) return Float;
   
   -- Function to subtract two numbers
   function Subtract(A, B : Float) return Float;
   
   -- Function to multiply two numbers
   function Multiply(A, B : Float) return Float;
   
   -- Function to divide two numbers
   function Divide(A, B : Float) return Float;
   
   -- Function to calculate power of a number
   function Power(Base : Float; Exponent : Integer) return Float;
   
   -- Function to calculate square root
   function Square_Root(Value : Float) return Float;

end Math_Operations;