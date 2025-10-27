#!/usr/bin/env python3
"""
A Python script to scrape page titles from URLs using BeautifulSoup.
This script will take a list of URLs and extract their titles.
"""

import requests
from bs4 import BeautifulSoup
import random
import string


def scrape_page_title(url):
    """
    Scrape the title from a given URL
    
    Args:
        url (str): The URL to scrape
        
    Returns:
        str: The title of the page or an error message
    """
    try:
        # Add protocol if missing
        if not url.startswith(('http://', 'https://')):
            url = 'https://' + url
        
        # Make a request to the website
        headers = {
            'User-Agent': 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/91.0.4472.124 Safari/537.36'
        }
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
        return f"Error fetching URL: {str(e)}"
    except Exception as e:
        return f"Error parsing page: {str(e)}"


def scrape_multiple_pages(urls):
    """
    Scrape titles from multiple URLs
    
    Args:
        urls (list): A list of URLs to scrape
        
    Returns:
        dict: A dictionary mapping URLs to their titles
    """
    results = {}
    for url in urls:
        print(f"Scraping: {url}")
        title = scrape_page_title(url)
        results[url] = title
        print(f"Title: {title}\n")
    
    return results


def generate_random_filename():
    """
    Generate a random filename with .py extension
    
    Returns:
        str: A random filename
    """
    letters = string.ascii_lowercase + string.digits
    random_name = ''.join(random.choice(letters) for _ in range(10))
    return f"{random_name}.py"


if __name__ == "__main__":
    # Example URLs to scrape
    urls_to_scrape = [
        "https://example.com",
        "https://httpbin.org/html",
        "github.com"
    ]
    
    print("Starting web scraping...")
    results = scrape_multiple_pages(urls_to_scrape)
    
    print("\nScraping completed! Results:")
    for url, title in results.items():
        print(f"{url}: {title}")
    
    # Generate a random filename and save results
    random_filename = generate_random_filename()
    print(f"\nSaving results to: {random_filename}")
    
    with open(random_filename, 'w') as f:
        f.write("# Scraped Page Titles\n\n")
        f.write("page_titles = {\n")
        for url, title in results.items():
            f.write(f"    '{url}': '{title}',\n")
        f.write("}\n")
    
    print(f"Results saved to {random_filename}")