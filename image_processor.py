import cv2
import numpy as np
import os
import random
import string

def generate_random_filename():
    """Generate a random filename with .py extension"""
    random_name = ''.join(random.choices(string.ascii_lowercase + string.digits, k=10))
    return f"{random_name}.py"

def process_image():
    # Create a sample image (since we don't know if a specific image exists)
    # In a real scenario, you would load an existing image with cv2.imread()
    sample_image = np.zeros((300, 300, 3), dtype=np.uint8)
    sample_image[:] = [255, 100, 100]  # Blue tint
    
    # Draw some shapes to make the image more interesting
    cv2.rectangle(sample_image, (50, 50), (250, 250), (0, 255, 0), 2)
    cv2.putText(sample_image, 'Sample Image', (70, 150), cv2.FONT_HERSHEY_SIMPLEX, 1, (255, 255, 255), 2)
    
    print("Image created and processed (in memory).")
    
    # Generate a random filename
    random_filename = generate_random_filename()
    
    # Save the image as a .py file (with just a comment as content since it needs to be a .py file)
    with open(random_filename, 'w') as f:
        f.write(f"# This is a randomly named Python file that was created to store image data\n")
        f.write(f"# Original image shape: {sample_image.shape}\n")
        f.write(f"# Image was processed using OpenCV\n")
    
    print(f"Created random Python file: {random_filename}")
    
    # For demonstration, also save as a proper image file
    cv2.imwrite("sample_output.jpg", sample_image)
    print("Also saved the image as 'sample_output.jpg'")

if __name__ == "__main__":
    process_image()