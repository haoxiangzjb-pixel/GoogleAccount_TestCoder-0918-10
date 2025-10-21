from selenium import webdriver
from selenium.webdriver.chrome.service import Service
from selenium.webdriver.chrome.options import Options
from selenium.webdriver.common.by import By
from webdriver_manager.chrome import ChromeDriverManager, ChromeType
import time
import random
import string

# Set up Chrome options for headless operation
chrome_options = Options()
chrome_options.add_argument("--headless")
chrome_options.add_argument("--no-sandbox")
chrome_options.add_argument("--disable-dev-shm-usage")
chrome_options.add_argument("--disable-gpu")
chrome_options.add_argument("--remote-debugging-port=9222")

# Set up the ChromeDriver service using webdriver-manager for Chromium
service = Service(ChromeDriverManager(chrome_type=ChromeType.CHROMIUM).install())

# Create a webdriver instance
driver = webdriver.Chrome(service=service, options=chrome_options)

try:
    # Open Google
    driver.get("https://www.google.com")
    
    # Wait for the page to load
    time.sleep(3)
    
    # Print the title of the page to confirm it loaded
    print(f"Page title: {driver.title}")
    
    # Additional interactions can be added here if needed
    # For example, you could interact with the search box:
    # search_box = driver.find_element(By.NAME, "q")
    # search_box.send_keys("Selenium test")
    
    print("Successfully opened Google!")
    
finally:
    # Close the browser
    driver.quit()