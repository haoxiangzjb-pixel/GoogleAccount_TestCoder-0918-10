#!/usr/bin/env python3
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
        
        print("\nResponse saved to api_response.json")
        
    except requests.exceptions.RequestException as e:
        print(f"Error occurred: {e}")
    except json.JSONDecodeError as e:
        print(f"Error decoding JSON response: {e}")

if __name__ == "__main__":
    main()
