#!/usr/bin/env python3
"""
A Python script that uses Requests to call a REST API.
This script will be saved with a random filename.
"""

import requests
import json
import random
import string
import os


def call_rest_api(url):
    """
    Function to call a REST API and return the response
    """
    try:
        response = requests.get(url)
        response.raise_for_status()  # Raise an exception for bad status codes
        return response.json()  # Return the JSON response
    except requests.exceptions.RequestException as e:
        print(f"Error making API request: {e}")
        return None


def generate_random_filename(extension=".py"):
    """
    Generate a random filename with the given extension
    """
    random_string = ''.join(random.choices(string.ascii_lowercase + string.digits, k=10))
    return f"{random_string}{extension}"


def main():
    # Example API endpoint (JSONPlaceholder is a free testing API)
    api_url = "https://jsonplaceholder.typicode.com/posts/1"
    
    print("Calling REST API...")
    data = call_rest_api(api_url)
    
    if data:
        print("API call successful!")
        print("Data received:", json.dumps(data, indent=2))
        
        # Generate a random filename
        random_filename = generate_random_filename()
        print(f"Saving script with random filename: {random_filename}")
        
        # Read the current script content
        with open(__file__, 'r') as original_file:
            script_content = original_file.read()
        
        # Write the script content to the new file with random name
        with open(random_filename, 'w') as random_file:
            random_file.write(script_content)
        
        print(f"Script saved as {random_filename}")
    else:
        print("Failed to retrieve data from API")


if __name__ == "__main__":
    main()