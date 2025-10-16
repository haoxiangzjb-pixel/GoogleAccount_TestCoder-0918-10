import random
import string

def generate_random_filename():
    """Generate a random filename with .py extension"""
    random_name = ''.join(random.choices(string.ascii_lowercase + string.digits, k=10)) + '.py'
    return random_name

def create_opencv_script():
    """Create the OpenCV script content"""
    script_content = '''import cv2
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
'''
    return script_content

def main():
    # Generate a random filename for the Python script
    random_script_name = generate_random_filename()
    script_path = f'/workspace/{random_script_name}'
    
    # Get the OpenCV script content
    script_content = create_opencv_script()
    
    # Write the script to the randomly named file
    with open(script_path, 'w') as f:
        f.write(script_content)
    
    print(f"OpenCV script saved to: {script_path}")

if __name__ == "__main__":
    main()