#!/usr/bin/env python3
"""
A Python script that uses the Requests library to call a REST API.
This script fetches data from a public API and displays the results.
"""

import requests
import json
import random
import string

def fetch_api_data(url):
    """
    Fetch data from the specified API URL.
    
    Args:
        url (str): The API endpoint to call
        
    Returns:
        dict: JSON response from the API
    """
    try:
        response = requests.get(url)
        response.raise_for_status()  # Raises an HTTPError for bad responses
        return response.json()
    except requests.exceptions.RequestException as e:
        print(f"Error making API request: {e}")
        return None

def generate_random_filename():
    """
    Generate a random filename with .py extension.
    
    Returns:
        str: Random filename with .py extension
    """
    random_name = ''.join(random.choices(string.ascii_lowercase + string.digits, k=10))
    return f"{random_name}.py"

def main():
    # Example API endpoint - JSONPlaceholder (a fake REST API for testing)
    api_url = "https://jsonplaceholder.typicode.com/posts/1"
    
    print(f"Fetching data from: {api_url}")
    
    # Fetch data from the API
    data = fetch_api_data(api_url)
    
    if data:
        print("API Response:")
        print(json.dumps(data, indent=2))
        
        # Generate a random filename
        random_filename = generate_random_filename()
        print(f"\nSaving this script to a randomly named file: {random_filename}")
        
        # Read the current script content
        with open(__file__, 'r') as source_file:
            script_content = source_file.read()
        
        # Write the script content to the new random filename
        with open(random_filename, 'w') as dest_file:
            dest_file.write(script_content)
        
        print(f"Script successfully saved as {random_filename}")
    else:
        print("Failed to fetch data from the API")

if __name__ == "__main__":
    main()