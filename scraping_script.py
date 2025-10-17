#!/usr/bin/env python3
"""
Web scraper to extract page titles from URLs using BeautifulSoup.
"""

import requests
from bs4 import BeautifulSoup
import random
import string


def get_page_title(url):
    """
    Fetch the title of a webpage given its URL.
    
    Args:
        url (str): The URL to scrape
        
    Returns:
        str: The title of the page or an error message
    """
    try:
        headers = {
            'User-Agent': 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/91.0.4472.124 Safari/537.36'
        }
        response = requests.get(url, headers=headers, timeout=10)
        response.raise_for_status()  # Raise an exception for bad status codes
        
        soup = BeautifulSoup(response.text, 'html.parser')
        
        # Try to find the title tag
        title_tag = soup.find('title')
        if title_tag:
            return title_tag.get_text().strip()
        else:
            return f"No title found for {url}"
            
    except requests.exceptions.RequestException as e:
        return f"Error fetching {url}: {str(e)}"
    except Exception as e:
        return f"Error parsing {url}: {str(e)}"


def generate_random_filename():
    """
    Generate a random Python filename.
    
    Returns:
        str: A random filename with .py extension
    """
    random_chars = ''.join(random.choices(string.ascii_lowercase + string.digits, k=8))
    return f"scraped_titles_{random_chars}.py"


def main():
    """
    Main function to demonstrate the web scraping functionality.
    """
    # Example URLs to scrape
    urls = [
        "https://httpbin.org/html",
        "https://example.com",
        "https://httpbin.org/robots.txt"  # This won't have a title
    ]
    
    print("Scraping page titles...")
    titles = {}
    
    for url in urls:
        title = get_page_title(url)
        titles[url] = title
        print(f"{url} -> {title}")
    
    # Generate a random filename
    random_filename = generate_random_filename()
    
    # Save the results to a file
    with open(random_filename, 'w') as f:
        f.write("# Scraped page titles\n\n")
        f.write("page_titles = {\n")
        for url, title in titles.items():
            f.write(f"    '{url}': '{title}',\n")
        f.write("}\n")
        
    print(f"\nResults saved to {random_filename}")


if __name__ == "__main__":
    main()