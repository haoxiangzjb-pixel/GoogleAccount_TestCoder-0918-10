import cv2
import numpy as np
import random
import string
import os

def main():
    # Load an image from file
    image_path = '/workspace/sample_image.png'
    image = cv2.imread(image_path)
    
    if image is None:
        print(f"Error: Could not load image from {image_path}")
        return
    
    print(f"Image loaded successfully with shape: {image.shape}")
    
    # Generate a random filename for the saved image
    random_filename = ''.join(random.choices(string.ascii_lowercase + string.digits, k=10)) + '.png'
    output_path = f'/workspace/{random_filename}'
    
    # Save the image with the random filename
    success = cv2.imwrite(output_path, image)
    
    if success:
        print(f"Image saved successfully as: {output_path}")
    else:
        print("Failed to save the image")

if __name__ == "__main__":
    main()
