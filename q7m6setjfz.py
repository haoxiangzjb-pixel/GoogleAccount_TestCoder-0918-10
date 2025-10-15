import time
from selenium import webdriver
from selenium.webdriver.chrome.options import Options

# Set up Chrome options (headless for server environments)
chrome_options = Options()
chrome_options.add_argument('--headless')  # Run in background
chrome_options.add_argument('--no-sandbox')
chrome_options.add_argument('--disable-dev-shm-usage')

# Initialize the web driver
driver = None
try:
    driver = webdriver.Chrome(options=chrome_options)
    
    # Open Google
    driver.get('https://www.google.com')
    
    # Wait a bit to see the page load
    time.sleep(2)
    
    # Print the title of the page
    print(f'Page title: {driver.title}')
    
    print('Successfully opened Google!')
    
except Exception as e:
    print(f'An error occurred: {e}')
    
finally:
    # Close the browser
    if driver:
        driver.quit()
