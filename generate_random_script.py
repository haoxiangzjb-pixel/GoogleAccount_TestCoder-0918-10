import os
import random
import string

def generate_random_filename():
    """Generate a random filename with .py extension."""
    random_name = ''.join(random.choices(string.ascii_lowercase + string.digits, k=10))
    return f"{random_name}.py"

def main():
    # Content of the API script
    api_script_content = '''import requests
import random
import string

def call_rest_api():
    """
    Makes a GET request to a REST API and prints the response.
    """
    # Example API endpoint (JSONPlaceholder is a free testing API)
    api_url = "https://jsonplaceholder.typicode.com/posts/1"
    
    try:
        # Make the API request
        response = requests.get(api_url)
        
        # Check if the request was successful
        if response.status_code == 200:
            print("API call successful!")
            print("Response data:")
            print(response.json())
        else:
            print(f"API call failed with status code: {response.status_code}")
            
    except requests.exceptions.RequestException as e:
        print(f"An error occurred: {e}")

if __name__ == "__main__":
    call_rest_api()
'''
    
    # Generate a random filename
    random_filename = generate_random_filename()
    
    # Write the content to the randomly named file
    filepath = os.path.join("/workspace", random_filename)
    with open(filepath, 'w') as file:
        file.write(api_script_content)
    
    print(f"API script saved to: {filepath}")

if __name__ == "__main__":
    main()