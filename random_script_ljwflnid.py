import cv2
import numpy as np
import os
import sys
from datetime import datetime
import random
import string

def load_display_save_image(image_path):
    """
    Load an image, display it (in a headless environment we'll just save a copy), and save it with a random filename
    """
    # Load the image
    image = cv2.imread(image_path)
    
    if image is None:
        print(f"Error: Could not load image from {image_path}")
        return None
    
    # In a headless environment, we'll skip the display and just save a copy with a random name
    # Generate a random filename for the saved image
    random_name = ''.join(random.choices(string.ascii_lowercase + string.digits, k=10))
    output_filename = f"random_image_{random_name}.jpg"
    
    # Save the image with the random name
    success = cv2.imwrite(output_filename, image)
    
    if success:
        print(f"Image loaded from {image_path} and saved as: {output_filename}")
        return output_filename
    else:
        print("Error: Could not save image")
        return None

def create_sample_image():
    """
    Create a sample image if no image is provided
    """
    # Create a sample image with a simple pattern
    sample_img = np.zeros((300, 300, 3), dtype=np.uint8)
    
    # Draw some shapes to make it interesting
    cv2.rectangle(sample_img, (50, 50), (250, 250), (0, 255, 0), -1)  # Green square
    cv2.circle(sample_img, (150, 150), 50, (255, 0, 0), -1)  # Blue circle
    cv2.putText(sample_img, 'Sample Image', (70, 270), cv2.FONT_HERSHEY_SIMPLEX, 0.7, (255, 255, 255), 2)
    
    cv2.imwrite('sample_image.jpg', sample_img)
    print("Created sample image: sample_image.jpg")
    return 'sample_image.jpg'

if __name__ == "__main__":
    if len(sys.argv) > 1:
        image_path = sys.argv[1]
        if not os.path.exists(image_path):
            print(f"Image file {image_path} does not exist. Creating a sample image instead.")
            image_path = create_sample_image()
    else:
        # Create a sample image if no argument provided
        image_path = create_sample_image()
    
    # Process the image
    result = load_display_save_image(image_path)
    
    if result:
        print(f"Successfully processed and saved image as {result}")
    else:
        print("Failed to process image")