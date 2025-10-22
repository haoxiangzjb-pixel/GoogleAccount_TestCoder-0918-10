import random
import string
import os
from datetime import datetime

def generate_random_vba_file():
    # Read the original VBA content
    with open('/workspace/format_excel_sheet.bas', 'r') as f:
        vba_content = f.read()
    
    # Generate a random filename with .vba extension
    random_name = ''.join(random.choices(string.ascii_letters + string.digits, k=10))
    random_filename = f"{random_name}.vba"
    
    # Write the content to the new randomly named file
    with open(f'/workspace/{random_filename}', 'w') as f:
        f.write(vba_content)
    
    print(f"Created randomly named VBA file: {random_filename}")
    return random_filename

if __name__ == "__main__":
    generate_random_vba_file()