import cv2
import numpy as np
import random
import string
import os

def generate_random_filename(ext='.py'):
    """Generate a random filename with the specified extension."""
    letters = string.ascii_lowercase + string.digits
    random_string = ''.join(random.choice(letters) for i in range(10))
    return random_string + ext

def load_and_save_image(image_path=None):
    """
    Load an image (or create a test image) and save this script with a random name.
    If no image is provided, create a simple test image.
    """
    # If no image path provided, create a simple test image
    if image_path is None:
        # Create a simple test image
        image = np.zeros((300, 300, 3), dtype=np.uint8)
        # Add some color to the test image
        image[50:150, 50:150] = [255, 0, 0]  # Blue square
        image[150:250, 150:250] = [0, 255, 0]  # Green square
        image[50:150, 150:250] = [0, 0, 255]  # Red square
        print("Created a test image")
    else:
        # Load the image from the provided path
        image = cv2.imread(image_path)
        if image is None:
            print(f"Could not load image from {image_path}")
            # Create a test image instead
            image = np.zeros((300, 300, 3), dtype=np.uint8)
            image[50:150, 50:150] = [255, 0, 0]  # Blue square
            image[150:250, 150:250] = [0, 255, 0]  # Green square
            image[50:150, 150:250] = [0, 0, 255]  # Red square
            print("Created a test image instead")
    
    # Instead of displaying the image, just save it to a file (this works in headless environments)
    cv2.imwrite('loaded_image.jpg', image)
    print("Image loaded and saved as 'loaded_image.jpg'")
    
    # Get the current script content
    with open(__file__, 'r') as f:
        script_content = f.read()
    
    # Save this script with a random filename
    random_filename = generate_random_filename()
    with open(random_filename, 'w') as f:
        f.write(script_content)
    print(f"Script saved as {random_filename}")

if __name__ == "__main__":
    # You can specify an image path as an argument, or leave it as None to use a test image
    load_and_save_image()  # Change to load_and_save_image('your_image.jpg') to load a specific image