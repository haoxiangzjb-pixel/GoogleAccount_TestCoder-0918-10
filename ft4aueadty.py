#!/usr/bin/env python3
"""
Web Scraper for Page Titles
This script uses BeautifulSoup to scrape page titles from a given URL.
"""

import requests
from bs4 import BeautifulSoup
import sys


def scrape_page_titles(url):
    """
    Scrape all page titles from the given URL
    
    Args:
        url (str): The URL to scrape titles from
    
    Returns:
        list: A list of page titles found on the page
    """
    try:
        # Add http:// if no protocol is specified
        if not url.startswith(('http://', 'https://')):
            url = 'http://' + url
        
        # Send a GET request to the URL
        response = requests.get(url)
        response.raise_for_status()  # Raise an exception for bad status codes
        
        # Parse the HTML content using BeautifulSoup
        soup = BeautifulSoup(response.content, 'html.parser')
        
        # Find all title tags
        title_tags = soup.find_all('title')
        titles = [title.get_text().strip() for title in title_tags]
        
        # Also find h1, h2, h3 tags as they often contain important titles
        heading_tags = soup.find_all(['h1', 'h2', 'h3'])
        headings = [heading.get_text().strip() for heading in heading_tags]
        
        return titles, headings
        
    except requests.RequestException as e:
        print(f"Error fetching the URL: {e}")
        return [], []
    except Exception as e:
        print(f"An error occurred: {e}")
        return [], []


def main():
    # Example URL to scrape - you can change this to any URL
    url = input("Enter the URL to scrape titles from (e.g., example.com): ").strip()
    
    if not url:
        print("No URL provided. Using example.com as default.")
        url = "http://example.com"
    
    print(f"Scraping page titles from: {url}")
    
    titles, headings = scrape_page_titles(url)
    
    if titles:
        print("\nFound the following page titles (<title> tags):")
        for i, title in enumerate(titles, 1):
            print(f"{i}. {title}")
    else:
        print("No page titles found.")
    
    if headings:
        print(f"\nFound {len(headings)} headings (h1, h2, h3 tags):")
        for i, heading in enumerate(headings, 1):
            print(f"{i}. {heading}")
    else:
        print("No headings found.")


if __name__ == "__main__":
    main()