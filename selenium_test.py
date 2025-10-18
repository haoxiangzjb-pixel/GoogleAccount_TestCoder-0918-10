import random
import string
from selenium import webdriver
from selenium.webdriver.common.by import By
from selenium.webdriver.chrome.options import Options
import time

def generate_random_filename():
    """Generate a random filename with .py extension"""
    random_name = ''.join(random.choices(string.ascii_lowercase + string.digits, k=10))
    return f"{random_name}.py"

def create_selenium_test_file():
    """Create the Selenium test file with a random name"""
    # Selenium test code
    selenium_test_code = '''
from selenium import webdriver
from selenium.webdriver.common.by import By
import time

# Initialize the Chrome driver
driver = webdriver.Chrome()

try:
    # Open Google
    driver.get("https://www.google.com")
    
    # Wait for a few seconds to see the page
    time.sleep(3)
    
    print("Successfully opened Google!")
    
    # Get the page title
    print(f"Page title: {driver.title}")
    
finally:
    # Close the browser
    driver.quit()
'''
    
    # Generate random filename
    filename = generate_random_filename()
    
    # Write the test code to the randomly named file
    with open(filename, 'w') as f:
        f.write(selenium_test_code.strip())
    
    print(f"Selenium test saved to: {filename}")
    return filename

if __name__ == "__main__":
    create_selenium_test_file()