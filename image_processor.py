import cv2
import numpy as np
import os
import random
import string

def load_display_save_image(image_path):
    """
    Load an image, display information about it, and save it with a random filename
    """
    # Load the image
    image = cv2.imread(image_path)
    
    if image is None:
        print(f"Error: Could not load image from {image_path}")
        return
    
    # Print image information instead of displaying in GUI (since we're in headless environment)
    height, width, channels = image.shape
    print(f"Image loaded successfully!")
    print(f"Dimensions: {width}x{height}")
    print(f"Channels: {channels}")
    
    # Generate a random filename
    random_filename = ''.join(random.choices(string.ascii_lowercase + string.digits, k=10)) + '.jpg'
    
    # Save the image with the random filename
    success = cv2.imwrite(random_filename, image)
    
    if success:
        print(f"Image saved as: {random_filename}")
    else:
        print("Error: Could not save image")

if __name__ == "__main__":
    # For this example, we'll create a simple test image if one doesn't exist
    test_image_path = "test_image.jpg"
    
    # Create a simple test image if it doesn't exist
    if not os.path.exists(test_image_path):
        # Create a simple colored image for testing
        test_img = np.zeros((300, 300, 3), dtype=np.uint8)
        test_img[:, :100] = [255, 0, 0]    # Blue region
        test_img[:, 100:200] = [0, 255, 0] # Green region
        test_img[:, 200:] = [0, 0, 255]    # Red region
        cv2.imwrite(test_image_path, test_img)
        print(f"Created test image: {test_image_path}")
    
    load_display_save_image(test_image_path)