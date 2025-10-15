import requests
import random
import string
import os

def call_rest_api_and_save():
    """
    Function to call a REST API and save the response to a randomly named .py file
    """
    try:
        # Making a GET request to a sample API
        response = requests.get('https://jsonplaceholder.typicode.com/posts/1')
        
        # Check if the request was successful
        if response.status_code == 200:
            data = response.json()
            
            # Generate a random filename
            random_filename = ''.join(random.choices(string.ascii_lowercase + string.digits, k=10)) + '.py'
            
            # Write the API response to the randomly named file
            with open(random_filename, 'w') as file:
                file.write(f"# API Response Data\n")
                file.write(f"api_data = {repr(data)}\n")
                file.write(f"\n# This file was randomly generated\n")
            
            print(f"API response saved to: {random_filename}")
            return random_filename
        else:
            print(f"Failed to retrieve data. Status code: {response.status_code}")
            return None
            
    except requests.exceptions.RequestException as e:
        print(f"An error occurred while making the API request: {e}")
        return None

if __name__ == "__main__":
    call_rest_api_and_save()