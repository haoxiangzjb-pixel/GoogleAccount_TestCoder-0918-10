#!/usr/bin/env python3
"""
Web Scraper for Page Titles
This script scrapes page titles from a given URL using BeautifulSoup.
"""

import requests
from bs4 import BeautifulSoup
import sys


def scrape_page_title(url):
    """
    Scrape the title of a webpage from the given URL.
    
    Args:
        url (str): The URL to scrape
        
    Returns:
        str: The title of the page or an error message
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
            return title_tag.get_text().strip()
        else:
            return "No title found"
            
    except requests.exceptions.RequestException as e:
        return f"Error fetching URL: {e}"
    except Exception as e:
        return f"Error parsing page: {e}"


def scrape_multiple_pages(urls):
    """
    Scrape titles from multiple URLs.
    
    Args:
        urls (list): List of URLs to scrape
        
    Returns:
        dict: Dictionary with URLs as keys and titles as values
    """
    results = {}
    for url in urls:
        print(f"Scraping: {url}")
        title = scrape_page_title(url)
        results[url] = title
        print(f"Title: {title}\n")
    
    return results


if __name__ == "__main__":
    # Example URLs to scrape
    example_urls = [
        "https://httpbin.org/html",  # A test page
        "https://example.com",       # Another test page
    ]
    
    print("Web Page Title Scraper")
    print("=" * 30)
    
    # If command line arguments are provided, use those URLs
    if len(sys.argv) > 1:
        urls_to_scrape = sys.argv[1:]
    else:
        urls_to_scrape = example_urls
    
    # Scrape the titles
    titles = scrape_multiple_pages(urls_to_scrape)
    
    # Optionally save results to a file
    with open("scraped_titles.txt", "w") as f:
        for url, title in titles.items():
            f.write(f"{url}: {title}\n")
    
    print("Results saved to 'scraped_titles.txt'")