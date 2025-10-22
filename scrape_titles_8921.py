#!/usr/bin/env python3
"""
Web Scraper for Page Titles
This script scrapes page titles from URLs using BeautifulSoup
"""

import requests
from bs4 import BeautifulSoup
import sys
import os
from urllib.parse import urljoin, urlparse


def scrape_page_title(url):
    """
    Scrape the title of a web page given its URL
    """
    try:
        # Add headers to make the request look more like a real browser
        headers = {
            'User-Agent': 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/91.0.4472.124 Safari/537.36'
        }
        
        response = requests.get(url, headers=headers, timeout=10)
        response.raise_for_status()  # Raise an exception for bad status codes
        
        soup = BeautifulSoup(response.text, 'html.parser')
        
        # Find the title tag
        title_tag = soup.find('title')
        if title_tag:
            return title_tag.get_text().strip()
        else:
            # Try to find alternative indicators of page title
            # Check for h1 tags as a fallback
            h1_tag = soup.find('h1')
            if h1_tag:
                return h1_tag.get_text().strip()
            else:
                return "No title found"
            
    except requests.exceptions.RequestException as e:
        print(f"Error fetching {url}: {e}")
        return None
    except Exception as e:
        print(f"Error parsing {url}: {e}")
        return None


def scrape_multiple_pages(urls):
    """
    Scrape titles from multiple URLs
    """
    results = {}
    for url in urls:
        print(f"Scraping: {url}")
        title = scrape_page_title(url)
        results[url] = title
    return results


def save_results_to_file(results, filename="scraped_titles.txt"):
    """
    Save the scraping results to a text file
    """
    with open(filename, 'w', encoding='utf-8') as f:
        for url, title in results.items():
            f.write(f"URL: {url}\n")
            f.write(f"Title: {title}\n")
            f.write("-" * 50 + "\n")
    
    print(f"Results saved to {filename}")


def main():
    # Example URLs to scrape
    urls = [
        "https://example.com",              # Example domain with title
        "https://www.python.org",           # Python.org homepage
        "https://httpbin.org/html"          # Test page with h1 content (as backup)
    ]
    
    print("Starting web scraping for page titles...")
    results = scrape_multiple_pages(urls)
    
    # Print results to console
    print("\nScraping Results:")
    print("=" * 60)
    for url, title in results.items():
        if title:
            print(f"URL: {url}")
            print(f"Title: {title}")
            print("-" * 50)
        else:
            print(f"Failed to scrape: {url}")
    
    # Save results to a file
    save_results_to_file(results)
    
    print("\nScraping completed!")


if __name__ == "__main__":
    main()