import cv2
import numpy as np
import random
import string
import os

def generate_random_filename(ext='.png'):
    """Generate a random filename with the given extension."""
    random_name = ''.join(random.choices(string.ascii_letters + string.digits, k=10))
    return f"{random_name}{ext}"

def main():
    # Create a sample image (since we don't know if user has a specific image)
    # This creates a colorful test image
    height, width = 400, 600
    image = np.zeros((height, width, 3), dtype=np.uint8)
    
    # Fill with some colorful patterns for demonstration
    for i in range(0, height, 20):
        for j in range(0, width, 20):
            color = [random.randint(0, 255) for _ in range(3)]
            image[i:i+20, j:j+20] = color
    
    # Skip display in headless environments
    print("Created image in memory (skipping display in headless environment)")
    
    # Generate a random filename and save the image
    random_filename = generate_random_filename('.png')
    cv2.imwrite(random_filename, image)
    print(f"Image saved as: {random_filename}")
    
    # Also save the script itself with a random .py filename
    script_random_name = generate_random_filename('.py')
    
    # Read this script's content
    with open(__file__, 'r') as f:
        script_content = f.read()
    
    # Write the script to a new file with random name
    with open(script_random_name, 'w') as f:
        f.write(script_content)
    
    print(f"Script saved as: {script_random_name}")

if __name__ == "__main__":
    main()