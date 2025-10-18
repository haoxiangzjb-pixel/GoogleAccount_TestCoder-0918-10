import cv2
import numpy as np
import os
import random
import string

def generate_random_filename(extension=".jpg"):
    """Generate a random filename with the specified extension."""
    letters = string.ascii_lowercase + string.digits
    random_name = ''.join(random.choice(letters) for i in range(10))
    return random_name + extension

def main():
    # Load an existing image
    input_filename = 'sample_image.jpg'
    image = cv2.imread(input_filename)
    
    if image is None:
        print(f"Could not load image: {input_filename}")
        return
    
    print(f"Loaded image shape: {image.shape}")
    print("Image loaded successfully")
    
    # In a non-headless environment, you would display the image like this:
    # cv2.imshow('Loaded Image', image)
    # cv2.waitKey(0)  # Wait for a key press
    # cv2.destroyAllWindows()  # Close the window
    
    # Generate a random filename
    random_filename = generate_random_filename(".jpg")
    
    # Save the image with the random filename
    success = cv2.imwrite(random_filename, image)
    
    if success:
        print(f"Image saved successfully as: {random_filename}")
    else:
        print("Failed to save the image")
    
    # Also create a version that loads and displays an image file if it exists
    print("\nTo use with an existing image, you would:")
    print("1. Replace the sample image creation with: img = cv2.imread('your_image.jpg')")
    print("2. Display with: cv2.imshow('Loaded Image', img)")
    print("3. Save with a random name as shown above")

if __name__ == "__main__":
    main()