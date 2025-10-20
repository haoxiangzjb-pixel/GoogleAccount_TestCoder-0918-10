import uuid
from selenium import webdriver
from selenium.webdriver.chrome.service import Service
from selenium.webdriver.common.by import By
import time
import os

# Create a random filename
random_filename = f"test_{str(uuid.uuid4())}.py"

# Selenium test code that opens Google
selenium_code = '''from selenium import webdriver
from selenium.webdriver.common.by import By
import time

# Initialize the Chrome driver
driver = webdriver.Chrome()

try:
    # Open Google
    driver.get("https://www.google.com")
    
    # Wait for the page to load
    time.sleep(3)
    
    print("Successfully opened Google!")
    
finally:
    # Close the browser
    driver.quit()
'''

# Write the selenium code to the randomly named file
with open(random_filename, 'w') as f:
    f.write(selenium_code)

print(f"Selenium test saved to: {random_filename}")