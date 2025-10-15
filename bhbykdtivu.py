#!/usr/bin/env python3
"""
Web Scraper for Page Titles
This script scrapes page titles from a given URL using BeautifulSoup.
"""

import requests
from bs4 import BeautifulSoup
import sys
import time

def scrape_page_title(url):
    """
    Scrape the title of a webpage given its URL.
    
    Args:
        url (str): The URL of the webpage to scrape
        
    Returns:
        str: The title of the webpage or an error message
    """
    try:
        # Add headers to avoid being blocked by some websites
        headers = {
            'User-Agent': 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/91.0.4472.124 Safari/537.36'
        }
        
        # Make a request to the URL
        response = requests.get(url, headers=headers)
        response.raise_for_status()  # Raise an exception for bad status codes
        
        # Parse the HTML content
        soup = BeautifulSoup(response.content, 'html.parser')
        
        # Find the title tag
        title_tag = soup.find('title')
        
        if title_tag:
            # Extract and return the title text
            return title_tag.get_text().strip()
        else:
            return "No title found"
            
    except requests.exceptions.RequestException as e:
        return f"Error fetching the URL: {str(e)}"
    except Exception as e:
        return f"An error occurred: {str(e)}"

def scrape_multiple_pages(urls):
    """
    Scrape titles from multiple URLs.
    
    Args:
        urls (list): A list of URLs to scrape
        
    Returns:
        dict: A dictionary mapping URLs to their titles
    """
    results = {}
    
    for i, url in enumerate(urls, 1):
        print(f"Scraping {i}/{len(urls)}: {url}")
        title = scrape_page_title(url)
        results[url] = title
        # Be respectful and add a small delay between requests
        time.sleep(1)
    
    return results

def main():
    # Example URLs to scrape
    urls = [
        "https://httpbin.org/html",  # A test page
        "https://example.com",       # Another test page
    ]
    
    print("Web Page Title Scraper")
    print("=" * 30)
    
    # Scrape multiple pages
    results = scrape_multiple_pages(urls)
    
    # Print results
    for url, title in results.items():
        print(f"\nURL: {url}")
        print(f"Title: {title}")
    
    # Optionally, save results to a file
    with open("scraped_titles.txt", "w", encoding="utf-8") as f:
        for url, title in results.items():
            f.write(f"URL: {url}\n")
            f.write(f"Title: {title}\n")
            f.write("-" * 50 + "\n")

if __name__ == "__main__":
    main()