import os
import random
import string
from datetime import datetime

def generate_random_filename():
    """Generate a random filename with .vba extension"""
    timestamp = str(int(datetime.now().timestamp()))
    random_string = ''.join(random.choices(string.ascii_lowercase + string.digits, k=8))
    return f"macro_{random_string}_{timestamp}.vba"

def copy_macro_to_random_file():
    """Read the original macro and save it to a randomly named .vba file"""
    # Read the original macro content
    with open('/workspace/format_excel_macro.vba', 'r') as original_file:
        macro_content = original_file.read()
    
    # Generate a random filename
    random_filename = generate_random_filename()
    random_file_path = f'/workspace/{random_filename}'
    
    # Write the content to the new file
    with open(random_file_path, 'w') as new_file:
        new_file.write(macro_content)
    
    print(f"VBA macro saved to randomly named file: {random_file_path}")
    return random_file_path

if __name__ == "__main__":
    random_file_path = copy_macro_to_random_file()
    print(f"Successfully created: {os.path.basename(random_file_path)}")