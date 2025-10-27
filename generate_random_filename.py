import random
import string
import os
import shutil

def generate_random_filename():
    # Generate a random filename with .m extension for MATLAB
    letters = string.ascii_lowercase
    random_name = ''.join(random.choice(letters) for i in range(10)) + '.m'
    return random_name

# Generate random filename
random_filename = generate_random_filename()
print(f"Generated random filename: {random_filename}")

# Copy the original function file to the new random filename
original_file = '/workspace/calculate_mean.m'
random_file_path = f'/workspace/{random_filename}'

shutil.copy2(original_file, random_file_path)
print(f"Function saved as: {random_file_path}")