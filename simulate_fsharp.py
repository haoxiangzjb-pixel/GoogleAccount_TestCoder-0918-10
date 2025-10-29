import random
import string

# Simulate the F# program's functionality
numbers = [1, 2, 3, 4, 5, 6, 7, 8, 9, 10]

# Calculate sum
sum_result = sum(numbers)

# Calculate average
average_result = sum(numbers) / len(numbers)

# Get even numbers
even_numbers = [x for x in numbers if x % 2 == 0]

# Get odd numbers
odd_numbers = [x for x in numbers if x % 2 != 0]

# Square each number
squared_numbers = [x * x for x in numbers]

# Find max and min
max_number = max(numbers)
min_number = min(numbers)

# Create output string that matches the F# program's output
output = f"""Original list: {numbers}
Sum: {sum_result}
Average: {average_result:.2f}
Even numbers: {even_numbers}
Odd numbers: {odd_numbers}
Squared numbers: {squared_numbers}
Maximum: {max_number}
Minimum: {min_number}
"""

# Generate a random filename
random_name = ''.join(random.choices(string.ascii_lowercase + string.digits, k=16)) + '.txt'

# Write the output to the randomly named file
with open(random_name, 'w') as f:
    f.write(output)

print(f"Output saved to: {random_name}")
print(output)