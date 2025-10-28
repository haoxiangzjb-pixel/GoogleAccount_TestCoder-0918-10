#!/usr/bin/env python3
"""
A Python script that uses Requests to call a REST API
and demonstrates how to work with the response.
"""

import requests
import json
import random
import string

def generate_random_filename():
    """Generate a random filename with .py extension."""
    random_string = ''.join(random.choices(string.ascii_lowercase + string.digits, k=10))
    return f"{random_string}.py"

def fetch_api_data(url):
    """Fetch data from the given API URL."""
    try:
        response = requests.get(url)
        response.raise_for_status()  # Raises an HTTPError for bad responses
        return response.json()
    except requests.exceptions.RequestException as e:
        print(f"Error occurred while fetching data: {e}")
        return None

def save_script_to_random_file():
    """Create and save a REST API script with a random filename."""
    # Generate a random filename
    random_filename = generate_random_filename()
    
    # Create the script content
    script_content = '''#!/usr/bin/env python3
"""
REST API Client Script
Generated with random filename
"""

import requests
import json

def main():
    # Example API call - using JSONPlaceholder as a demo API
    api_url = "https://jsonplaceholder.typicode.com/posts/1"
    
    try:
        print(f"Calling API: {api_url}")
        response = requests.get(api_url)
        response.raise_for_status()
        
        data = response.json()
        
        print("API Response:")
        print(json.dumps(data, indent=2))
        
        # Save the response to a file
        with open("api_response.json", "w") as f:
            json.dump(data, f, indent=2)
        
        print("\\nResponse saved to api_response.json")
        
    except requests.exceptions.RequestException as e:
        print(f"Error occurred: {e}")
    except json.JSONDecodeError as e:
        print(f"Error decoding JSON response: {e}")

if __name__ == "__main__":
    main()
'''
    
    # Write the script to the randomly named file
    with open(random_filename, 'w') as f:
        f.write(script_content)
    
    print(f"Script saved to: {random_filename}")
    return random_filename

if __name__ == "__main__":
    random_file = save_script_to_random_file()
    
    # Optionally run the generated script
    print(f"\\nThe script '{random_file}' has been created successfully!")
    print("You can run it with: python3 " + random_file)