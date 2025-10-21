from selenium import webdriver
from selenium.webdriver.firefox.service import Service
from selenium.webdriver.firefox.options import Options
from selenium.webdriver.common.by import By
from webdriver_manager.firefox import GeckoDriverManager
import time
import random
import string

# Set up Firefox options for headless operation
firefox_options = Options()
firefox_options.add_argument("--headless")
firefox_options.add_argument("--no-sandbox")
firefox_options.add_argument("--disable-dev-shm-usage")

# Set up the GeckoDriver service using webdriver-manager
service = Service(GeckoDriverManager().install())

# Create a webdriver instance
driver = webdriver.Firefox(service=service, options=firefox_options)

try:
    # Open Google
    driver.get("https://www.google.com")
    
    # Wait for the page to load
    time.sleep(3)
    
    # Print the title of the page to confirm it loaded
    print(f"Page title: {driver.title}")
    
    print("Successfully opened Google!")
    
finally:
    # Close the browser
    driver.quit()