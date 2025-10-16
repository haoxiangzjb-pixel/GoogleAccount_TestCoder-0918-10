import cv2
import numpy as np
import random
import string
import os

def generate_random_filename(extension=".py"):
    """Generate a random filename with the given extension."""
    random_name = ''.join(random.choices(string.ascii_lowercase + string.digits, k=10))
    return f"{random_name}{extension}"

def process_image(image_path):
    """
    Load an image, display it, and save this script with a random name.
    """
    # Load the image
    image = cv2.imread(image_path)
    
    if image is None:
        print(f"Error: Could not load image from {image_path}")
        return
    
    print(f"Loaded image with shape: {image.shape}")
    
    # Display the image
    cv2.imshow('Loaded Image', image)
    print("Displaying image. Press any key to continue...")
    cv2.waitKey(0)
    cv2.destroyAllWindows()
    
    # Generate a random filename for this script
    random_script_name = generate_random_filename(".py")
    
    # Read the current script content
    with open(__file__, 'r') as f:
        script_content = f.read()
    
    # Write the script content to the new file with random name
    with open(random_script_name, 'w') as f:
        f.write(script_content)
    
    print(f"Saved this script as: {random_script_name}")

if __name__ == "__main__":
    # Create a sample image if no image exists
    sample_image_path = "sample_image.jpg"
    
    # Create a sample image with OpenCV
    sample_image = np.zeros((300, 300, 3), dtype=np.uint8)
    sample_image[:] = [255, 100, 0]  # Blue background
    
    # Add some shapes to make it more interesting
    cv2.rectangle(sample_image, (50, 50), (250, 250), (0, 255, 0), -1)  # Green rectangle
    cv2.circle(sample_image, (150, 150), 50, (0, 0, 255), -1)  # Red circle
    
    # Save the sample image
    cv2.imwrite(sample_image_path, sample_image)
    print(f"Created sample image: {sample_image_path}")
    
    # Process the image
    process_image(sample_image_path)