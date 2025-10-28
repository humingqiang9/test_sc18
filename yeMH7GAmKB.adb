--  Ada package body for mathematical operations
package body Math_Operations is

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
   
   function Power(Base : Float; Exponent : Integer) return Float is
      Result : Float := 1.0;
      Abs_Exponent : Natural := abs Exponent;
   begin
      for I in 1 .. Abs_Exponent loop
         Result := Result * Base;
      end loop;
      
      if Exponent < 0 then
         Result := 1.0 / Result;
      end if;
      
      return Result;
   end Power;
   
   function Square_Root(Value : Float) return Float is
      X : Float := Value;
      Tolerance : constant Float := 0.00001;
      Iterations : constant Natural := 100;
   begin
      if Value < 0.0 then
         raise Constraint_Error with "Square root of negative number";
      end if;
      
      for I in 1 .. Iterations loop
         X := 0.5 * (X + Value / X);
      end loop;
      
      return X;
   end Square_Root;

end Math_Operations;