import random
import string
import os

# Read the original PyMongo script
with open('/workspace/pymongo_insert_script.py', 'r') as original_file:
    script_content = original_file.read()

# Generate a random filename with .py extension
random_filename = ''.join(random.choices(string.ascii_lowercase + string.digits, k=10)) + '.py'
random_filepath = f'/workspace/{random_filename}'

# Write the script content to the randomly named file
with open(random_filepath, 'w') as random_file:
    random_file.write(script_content)

print(f"PyMongo script saved to randomly named file: {random_filepath}")