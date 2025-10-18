import random
import string
import os

def generate_random_vba_file():
    # Read the VBA macro content
    with open('format_excel_sheet.bas', 'r') as f:
        vba_content = f.read()
    
    # Generate a random filename with .vba extension
    random_name = ''.join(random.choices(string.ascii_lowercase + string.digits, k=10))
    random_filename = f"{random_name}.vba"
    
    # Write the content to the randomly named file
    with open(random_filename, 'w') as f:
        f.write(vba_content)
    
    print(f"VBA macro saved to: {random_filename}")
    return random_filename

if __name__ == "__main__":
    generate_random_vba_file()