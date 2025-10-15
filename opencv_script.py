import cv2
import numpy as np
import os
import sys
from datetime import datetime
import random
import string

def generate_random_filename(ext=".py"):
    """Generate a random filename with the specified extension."""
    timestamp = datetime.now().strftime("%Y%m%d_%H%M%S")
    random_string = ''.join(random.choices(string.ascii_lowercase + string.digits, k=8))
    return f"random_script_{timestamp}_{random_string}{ext}"

def main():
    # Create a sample image (since we don't know if user has a specific image)
    # This creates a colored rectangle pattern
    height, width = 400, 600
    image = np.zeros((height, width, 3), dtype=np.uint8)
    
    # Create some colorful rectangles to make the image interesting
    image[50:150, 50:250] = [255, 0, 0]    # Blue rectangle
    image[100:200, 300:500] = [0, 255, 0]  # Green rectangle
    image[250:350, 100:400] = [0, 0, 255]  # Red rectangle
    
    # Check if we're in a headless environment
    try:
        # Try to display the generated image
        cv2.imshow('Generated Image', image)
        
        # Wait for a key press
        print("Press any key on the image window to continue...")
        cv2.waitKey(0)
        cv2.destroyAllWindows()
    except cv2.error as e:
        # If display fails (e.g., in headless environment), continue without showing image
        print(f"Display not available (headless environment): {e}")
        print("Continuing with file creation...")
    
    # Generate a random filename
    random_filename = generate_random_filename(".py")
    
    # Save this script to the randomly named .py file
    script_content = '''import cv2
import numpy as np

def main():
    # Create a sample image
    height, width = 400, 600
    image = np.zeros((height, width, 3), dtype=np.uint8)
    
    # Create some colorful rectangles
    image[50:150, 50:250] = [255, 0, 0]    # Blue rectangle
    image[100:200, 300:500] = [0, 255, 0]  # Green rectangle
    image[250:350, 100:400] = [0, 0, 255]  # Red rectangle
    
    # Display the generated image
    cv2.imshow('Sample Image', image)
    print("Press any key on the image window to continue...")
    cv2.waitKey(0)
    cv2.destroyAllWindows()

if __name__ == "__main__":
    main()
'''
    
    with open(random_filename, 'w') as f:
        f.write(script_content)
    
    print(f"Script saved to randomly named file: {random_filename}")

if __name__ == "__main__":
    main()