#!/usr/bin/env python3
"""
Script to save the API call script to a randomly named .py file.
"""

import os
import random
import string

def generate_random_filename(extension=".py"):
    """Generate a random filename with the given extension."""
    random_name = ''.join(random.choices(string.ascii_lowercase + string.digits, k=10))
    return random_name + extension

def save_script_to_random_file():
    """Save the API call script to a randomly named .py file."""
    # Content of the API call script
    api_script_content = '''#!/usr/bin/env python3
"""
A Python script that uses the Requests library to call a REST API.
This script fetches data from a public API and prints the response.
"""

import requests
import json

def call_rest_api():
    """
    Function to call a REST API and return the response
    """
    # Using JSONPlaceholder as a demo API
    url = "https://jsonplaceholder.typicode.com/posts/1"
    
    try:
        # Make a GET request to the API
        response = requests.get(url)
        
        # Raise an exception for bad status codes
        response.raise_for_status()
        
        # Parse the JSON response
        data = response.json()
        
        print("API Response:")
        print(json.dumps(data, indent=2))
        
        return data
        
    except requests.exceptions.RequestException as e:
        print(f"An error occurred while calling the API: {e}")
        return None

if __name__ == "__main__":
    call_rest_api()
'''
    
    # Generate a random filename
    random_filename = generate_random_filename()
    
    # Write the content to the randomly named file
    with open(random_filename, 'w') as f:
        f.write(api_script_content)
    
    print(f"API call script saved to: {random_filename}")
    return random_filename

if __name__ == "__main__":
    save_script_to_random_file()