import random
import string
import os

def generate_random_filename():
    """Generate a random filename with .py extension"""
    random_name = ''.join(random.choices(string.ascii_lowercase + string.digits, k=10))
    return f"{random_name}.py"

def read_source_script():
    """Read the content of the API script"""
    with open('/workspace/api_script.py', 'r') as f:
        return f.read()

def save_to_random_file():
    """Save the API script to a randomly named file"""
    content = read_source_script()
    
    # Generate a random filename until we find one that doesn't exist
    random_filename = generate_random_filename()
    while os.path.exists(random_filename):
        random_filename = generate_random_filename()
    
    # Save the content to the randomly named file
    with open(random_filename, 'w') as f:
        f.write(content)
    
    print(f"API script saved to: {random_filename}")

if __name__ == "__main__":
    save_to_random_file()