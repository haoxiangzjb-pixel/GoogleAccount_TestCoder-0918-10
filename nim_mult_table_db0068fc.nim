import strutils

proc printMultiplicationTable(n: int) =
  for i in 1..n:
    for j in 1..n:
      stdout.write align($(i * j), 4)
    echo ""

# Example usage
printMultiplicationTable(10)