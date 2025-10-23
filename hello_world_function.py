import random
import string

def print_hello():
    """Function that prints 'Привет, мир!'"""
    print('Привет, мир!')

# Generate a random filename
random_filename = ''.join(random.choices(string.ascii_lowercase + string.digits, k=10)) + '.py'

# Save the function to a file with random name
with open(random_filename, 'w', encoding='utf-8') as f:
    f.write('''def print_hello():
    """Function that prints 'Привет, мир!'"""
    print('Привет, мир!')

# Call the function
print_hello()
''')

print(f"Function saved to: {random_filename}")