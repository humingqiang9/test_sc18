# Nim template for generating repetitive code
# This template demonstrates how to create generic functions with repetitive patterns

import macros

# Template to generate getter and setter methods for a type
template generateAccessors(T: type, fieldName: untyped, fieldType: type) =
  proc `get fieldName`()*: fieldType =
    result = T.fieldName

  proc `set fieldName`(value: fieldType) =
    T.fieldName = value

# Template to generate multiple similar functions with different names
template generateSimilarFunctions(funcNamePrefix: string, types: tuple) =
  proc `funcNamePrefix & "Int"`(x: int): int = x * 2
  proc `funcNamePrefix & "Float"`(x: float): float = x * 2.0
  proc `funcNamePrefix & "String"`(x: string): string = x & x

# Example usage of the template
type
  Person = object
    name: string
    age: int

# Generate accessor functions for Person type
proc newPerson(): Person =
  Person(name: "Default", age: 0)

var p = newPerson()

# Template to generate repetitive enum-related code
template generateEnumOps(EnumType: type) =
  proc toString(e: EnumType): string =
    case e
    of EnumType.low..EnumType.high:
      $e

# Example enum
type
  Color = enum
    red, green, blue

# Generate operations for Color enum
generateEnumOps(Color)

# Template for generating repetitive validation functions
template createValidator(name: string, condition: untyped) =
  proc `validate & name.capitalizeAscii`()*(value: int): bool =
    result = condition

# Example validators
createValidator("positive", value > 0)
createValidator("even", value mod 2 == 0)
createValidator("inRange", value >= 1 and value <= 100)

# Template for generating repetitive data structures
template generatePairType(T: type, U: type, name: untyped) =
  type
    `name & "Pair"` = object
      first: T
      second: U

# Generate different pair types
generatePairType(int, string, intString)
generatePairType(float, bool, floatBool)

# Usage examples:
proc main() =
  # Using generated validators
  echo "Is 5 positive? ", validatePositive(5)
  echo "Is 4 even? ", validateEven(4)
  echo "Is 150 in range? ", validateInRange(150)
  
  # Using generated pair types
  var intStrPair: IntStringPair
  intStrPair.first = 42
  intStrPair.second = "Hello"
  
  var floatBoolPair: FloatBoolPair
  floatBoolPair.first = 3.14
  floatBoolPair.second = true
  
  # Using generated enum operations
  echo toString(red)
  echo toString(green)

when isMainModule:
  main()