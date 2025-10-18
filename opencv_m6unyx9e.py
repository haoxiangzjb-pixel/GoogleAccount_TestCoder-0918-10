#!/usr/bin/env python3
"""
OpenCV script to load, display, and save an image
"""
import cv2
import numpy as np
import os
import sys
import random
import string


def load_and_display_image(image_path=None):
    """
    Load an image, display it, and save it with a random name
    """
    # If no image path is provided, create a simple test image
    if image_path is None or not os.path.exists(image_path):
        print("No input image provided or found. Creating a test image...")
        # Create a simple test image
        img = np.zeros((300, 300, 3), dtype=np.uint8)
        # Add some shapes to make it interesting
        cv2.rectangle(img, (50, 50), (250, 250), (0, 255, 0), -1)  # Green square
        cv2.circle(img, (150, 150), 50, (255, 0, 0), -1)  # Blue circle
        cv2.putText(img, 'OpenCV Test', (70, 270), cv2.FONT_HERSHEY_SIMPLEX, 0.7, (255, 255, 255), 2)
    else:
        # Load the provided image
        img = cv2.imread(image_path)
        if img is None:
            print(f"Could not load image from {image_path}")
            return
    
    # Display the image
    cv2.imshow('Loaded Image', img)
    print("Displaying image. Press any key to continue...")
    cv2.waitKey(0)
    cv2.destroyAllWindows()
    
    # Generate a random filename for saving
    random_filename = 'output_' + ''.join(random.choices(string.ascii_lowercase + string.digits, k=10)) + '.png'
    
    # Save the image with the random filename
    success = cv2.imwrite(random_filename, img)
    
    if success:
        print(f"Image saved as: {random_filename}")
    else:
        print("Failed to save image")


if __name__ == "__main__":
    # If command line argument is provided, use it as the image path
    image_path = sys.argv[1] if len(sys.argv) > 1 else None
    load_and_display_image(image_path)