from selenium import webdriver
from selenium.webdriver.firefox.options import Options
from selenium.webdriver.firefox.service import Service
import geckodriver_autoinstaller

def test_open_google():
    # Install geckodriver automatically
    geckodriver_autoinstaller.install()
    
    # Set up Firefox options for headless mode
    firefox_options = Options()
    firefox_options.add_argument("--headless")
    
    # Initialize the Firefox driver
    driver = webdriver.Firefox(options=firefox_options)
    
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
