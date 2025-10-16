import requests
import json

def fetch_api_data():
    """
    Calls a REST API and prints the response
    """
    try:
        # Using JSONPlaceholder API as an example
        url = "https://jsonplaceholder.typicode.com/posts/1"
        response = requests.get(url)
        
        # Raise an exception for bad status codes
        response.raise_for_status()
        
        # Parse the JSON response
        data = response.json()
        
        print("API Response:")
        print(json.dumps(data, indent=2))
        
        return data
    except requests.exceptions.RequestException as e:
        print(f"An error occurred: {e}")
        return None

if __name__ == "__main__":
    fetch_api_data()