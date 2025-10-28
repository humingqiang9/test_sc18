import strutils

proc toCenter(s: string, width: int): string =
  let padding = width - s.len
  if padding <= 0:
    return s
  let leftPad = padding div 2
  let rightPad = padding - leftPad
  return " ".repeat(leftPad) & s & " ".repeat(rightPad)

proc printMultiplicationTable(n: int) =
  ## Prints a multiplication table of size n x n
  # Print header
  stdout.write("    ")
  for i in 1..n:
    stdout.write(toCenter($i, 4))
  stdout.write("\n")
  
  # Print separator
  stdout.write("    ")
  for i in 1..n:
    stdout.write("----")
  stdout.write("\n")
  
  # Print rows
  for i in 1..n:
    stdout.write(toCenter($i, 4))
    for j in 1..n:
      stdout.write(toCenter($(i * j), 4))
    stdout.write("\n")

# Example usage
printMultiplicationTable(10)