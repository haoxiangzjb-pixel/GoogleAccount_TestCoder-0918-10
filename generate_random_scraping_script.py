#!/usr/bin/env python3
"""
Script to create a Python script using BeautifulSoup to scrape page titles
and save it to a randomly named .py file.
"""

import random
import string
import os

# The content of the BeautifulSoup scraping script
scraping_script_content = '''#!/usr/bin/env python3
"""
Web Scraper for Page Titles
This script scrapes page titles from a given URL using BeautifulSoup.
"""

import requests
from bs4 import BeautifulSoup
import random
import string


def scrape_page_title(url):
    """
    Scrapes the title of a webpage from the given URL.
    
    Args:
        url (str): The URL to scrape
        
    Returns:
        str: The title of the webpage or an error message
    """
    try:
        # Send a GET request to the URL
        headers = {
            'User-Agent': 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/91.0.4472.124 Safari/537.36'
        }
        response = requests.get(url, headers=headers)
        response.raise_for_status()  # Raise an exception for bad status codes
        
        # Parse the HTML content
        soup = BeautifulSoup(response.text, 'html.parser')
        
        # Find the title tag
        title_tag = soup.find('title')
        
        if title_tag:
            return title_tag.get_text().strip()
        else:
            return "No title found"
            
    except requests.RequestException as e:
        return f"Error fetching the URL: {e}"
    except Exception as e:
        return f"An error occurred: {e}"


def generate_random_filename():
    """
    Generates a random filename with a .py extension.
    
    Returns:
        str: A random filename
    """
    letters = string.ascii_lowercase + string.digits
    random_part = ''.join(random.choice(letters) for _ in range(8))
    return f"scraped_titles_{random_part}.py"


def main():
    # Example URLs to scrape
    urls = [
        "https://httpbin.org/html",
        "https://example.com",
        "https://httpbin.org/robots.txt"
    ]
    
    print("Scraping page titles...")
    for url in urls:
        title = scrape_page_title(url)
        print(f"URL: {url}")
        print(f"Title: {title}")
        print("-" * 50)
    
    # Generate a random filename
    random_filename = generate_random_filename()
    print(f"Random filename generated: {random_filename}")


if __name__ == "__main__":
    main()
'''

def generate_random_script_filename():
    """
    Generates a random filename with a .py extension for the scraping script.
    
    Returns:
        str: A random filename
    """
    letters = string.ascii_lowercase + string.digits
    random_part = ''.join(random.choice(letters) for _ in range(10))
    return f"scraping_script_{random_part}.py"


def main():
    # Generate a random filename for the script
    random_script_filename = generate_random_script_filename()
    
    # Write the scraping script to the randomly named file
    with open(random_script_filename, 'w') as file:
        file.write(scraping_script_content)
    
    print(f"BeautifulSoup scraping script created successfully as: {random_script_filename}")
    print("The script can scrape page titles from URLs as requested.")


if __name__ == "__main__":
    main()