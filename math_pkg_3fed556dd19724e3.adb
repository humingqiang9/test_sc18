-- Ada package for mathematical operations
package Math_Operations is
   -- Function to add two numbers
   function Add(A, B : in Float) return Float;
   
   -- Function to subtract two numbers
   function Subtract(A, B : in Float) return Float;
   
   -- Function to multiply two numbers
   function Multiply(A, B : in Float) return Float;
   
   -- Function to divide two numbers
   function Divide(A, B : in Float) return Float;
   
   -- Function to calculate power of a number
   function Power(Base, Exponent : in Float) return Float;
   
   -- Function to calculate square root
   function Square_Root(Value : in Float) return Float;
end Math_Operations;

-- Package body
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
   
   function Power(Base, Exponent : in Float) return Float is
      Result : Float := 1.0;
      I : Integer := Integer(Exponent);
   begin
      if Exponent = 0.0 then
         return 1.0;
      end if;
      
      if Exponent = Float(I) then  -- Integer exponent
         if I > 0 then
            for J in 1..I loop
               Result := Result * Base;
            end loop;
         elsif I < 0 then
            Result := Power(Base, Float(-I));
            Result := 1.0 / Result;
         end if;
      else  -- Non-integer exponent, use logarithms
         -- For simplicity, we'll use the integer version for positive bases
         -- A full implementation would use math libraries
         if Base > 0.0 then
            Result := Base ** Exponent;
         else
            raise Constraint_Error with "Non-integer power of negative number";
         end if;
      end if;
      
      return Result;
   end Power;
   
   function Square_Root(Value : in Float) return Float is
      Result : Float;
      Temp : Float;
      Precision : constant Float := 0.00001;
   begin
      if Value < 0.0 then
         raise Constraint_Error with "Square root of negative number";
      end if;
      
      if Value = 0.0 then
         return 0.0;
      end if;
      
      Result := Value;  -- Initial guess
      
      loop
         Temp := Result;
         Result := 0.5 * (Result + Value / Result);  -- Newton's method
         exit when abs(Result - Temp) < Precision;
      end loop;
      
      return Result;
   end Square_Root;
end Math_Operations;