import random
import string
import os
from datetime import datetime

def generate_random_vba_filename():
    """Generate a random .vba filename"""
    # Create a random string of 10 characters
    random_string = ''.join(random.choices(string.ascii_lowercase + string.digits, k=10))
    timestamp = datetime.now().strftime("%Y%m%d_%H%M%S")
    return f"macro_{random_string}_{timestamp}.vba"

def main():
    # Read the content of our VBA macro
    with open('/workspace/format_excel_sheet.bas', 'r') as f:
        vba_content = f.read()
    
    # Generate a random filename
    random_filename = generate_random_vba_filename()
    random_filepath = f'/workspace/{random_filename}'
    
    # Write the VBA content to the randomly named file
    with open(random_filepath, 'w') as f:
        f.write(vba_content)
    
    print(f"VBA macro saved to randomly named file: {random_filename}")

if __name__ == "__main__":
    main()