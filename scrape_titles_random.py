#!/usr/bin/env python3
"""
Web Scraper for Page Titles
This script scrapes page titles from URLs using BeautifulSoup
"""

import requests
from bs4 import BeautifulSoup
import random
import string

def get_page_title(url):
    """
    Fetches and returns the title of a webpage
    
    Args:
        url (str): The URL to scrape
        
    Returns:
        str: The title of the webpage or an error message
    """
    try:
        # Add http:// if not present
        if not url.startswith(('http://', 'https://')):
            url = 'http://' + url
        
        # Send GET request
        response = requests.get(url, headers={'User-Agent': 'Mozilla/5.0 (compatible; Web Scraper)'})

        # Check if request was successful
        if response.status_code == 200:
            # Parse HTML content
            soup = BeautifulSoup(response.text, 'html.parser')
            
            # Find title tag
            title_tag = soup.find('title')
            
            if title_tag:
                return title_tag.get_text().strip()
            else:
                return "No title found"
        else:
            return f"Error: Status code {response.status_code}"
    
    except requests.exceptions.RequestException as e:
        return f"Request error: {str(e)}"
    except Exception as e:
        return f"Error: {str(e)}"

def generate_random_filename():
    """Generate a random filename with .py extension"""
    random_chars = ''.join(random.choices(string.ascii_lowercase + string.digits, k=10))
    return f"scraped_titles_{random_chars}.py"

def main():
    """Main function to demonstrate the scraping functionality"""
    print("Web Page Title Scraper")
    print("=" * 30)
    
    # Example URLs to scrape
    urls = [
        "https://httpbin.org/html",  # Test URL that returns HTML
        "https://example.com",
        "https://httpbin.org/json"  # This will likely not have a title
    ]
    
    titles = {}
    
    for url in urls:
        print(f"Scraping: {url}")
        title = get_page_title(url)
        titles[url] = title
        print(f"Title: {title}")
        print("-" * 40)
    
    # Save results to a file
    filename = generate_random_filename()
    with open(filename, 'w') as f:
        f.write("# Scraped Page Titles\n")
        f.write("titles = {\n")
        for url, title in titles.items():
            f.write(f"    '{url}': '{title}',\n")
        f.write("}\n")
        
        f.write("\nif __name__ == '__main__':\n")
        f.write("    for url, title in titles.items():\n")
        f.write("        print(f'{url}: {title}')\n")
    
    print(f"\nResults saved to: {filename}")

if __name__ == "__main__":
    main()