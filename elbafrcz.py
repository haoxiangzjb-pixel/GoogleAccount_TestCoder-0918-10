from selenium import webdriver
from selenium.webdriver.common.by import By
from selenium.webdriver.firefox.service import Service
from selenium.webdriver.firefox.options import Options
from webdriver_manager.firefox import GeckoDriverManager
import pytest

def test_open_google():
    """Selenium test to open Google and verify the page title."""
    # Set up Firefox options for headless mode
    options = Options()
    options.add_argument("--headless")
    
    # Initialize the Firefox driver with webdriver-manager
    driver = webdriver.Firefox(
        service=Service(GeckoDriverManager().install()),
        options=options
    )
    
    try:
        # Open Google
        driver.get("https://www.google.com")
        
        # Verify the page title contains "Google"
        assert "Google" in driver.title, f"Expected 'Google' in title, got: {driver.title}"
        
        print(f"Successfully opened Google. Page title: {driver.title}")
        
    finally:
        # Close the browser
        driver.quit()

if __name__ == "__main__":
    test_open_google()
