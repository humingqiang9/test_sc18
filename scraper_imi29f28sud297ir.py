#!/usr/bin/env python3
"""
Web Scraper for Page Titles
This script scrapes page titles from a given URL using BeautifulSoup.
"""

import requests
from bs4 import BeautifulSoup
import sys
import time


def scrape_page_titles(urls):
    """
    Scrape page titles from a list of URLs
    
    Args:
        urls (list): List of URLs to scrape titles from
    
    Returns:
        dict: Dictionary with URLs as keys and titles as values
    """
    titles = {}
    
    for url in urls:
        try:
            # Add protocol if missing
            if not url.startswith(('http://', 'https://')):
                url = 'https://' + url
            
            # Make request to the URL
            headers = {
                'User-Agent': 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/91.0.4472.124 Safari/537.36'
            }
            response = requests.get(url, headers=headers, timeout=10)
            response.raise_for_status()  # Raise an exception for bad status codes
            
            # Parse the HTML content
            soup = BeautifulSoup(response.content, 'html.parser')
            
            # Find the title tag
            title_tag = soup.find('title')
            if title_tag:
                title = title_tag.get_text().strip()
            else:
                title = "No title found"
                
            titles[url] = title
            print(f"Title for {url}: {title}")
            
            # Be respectful - add a small delay between requests
            time.sleep(1)
            
        except requests.RequestException as e:
            print(f"Error fetching {url}: {str(e)}")
            titles[url] = f"Error: {str(e)}"
        except Exception as e:
            print(f"Error parsing {url}: {str(e)}")
            titles[url] = f"Error: {str(e)}"
    
    return titles


def save_titles_to_file(titles, filename="scraped_titles.txt"):
    """
    Save the scraped titles to a text file
    
    Args:
        titles (dict): Dictionary of URLs and their titles
        filename (str): Name of the output file
    """
    with open(filename, 'w', encoding='utf-8') as f:
        f.write("Scraped Page Titles\n")
        f.write("=" * 50 + "\n\n")
        
        for url, title in titles.items():
            f.write(f"URL: {url}\n")
            f.write(f"Title: {title}\n")
            f.write("-" * 50 + "\n")
    
    print(f"\nTitles saved to {filename}")


def main():
    # Example URLs to scrape
    urls = [
        "https://www.python.org",
        "https://www.wikipedia.org",
        "https://www.github.com"
    ]
    
    print("Starting to scrape page titles...")
    titles = scrape_page_titles(urls)
    
    if titles:
        save_titles_to_file(titles, "scraped_titles.txt")
    else:
        print("No titles were scraped successfully.")


if __name__ == "__main__":
    main()