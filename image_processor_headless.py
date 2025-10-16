import cv2
import numpy as np
import random
import string
import os

def generate_random_filename(extension=".py"):
    """Generate a random filename with the given extension."""
    random_string = ''.join(random.choices(string.ascii_lowercase + string.digits, k=10))
    return f"{random_string}{extension}"

def load_image_and_save_script():
    """
    Load an image, process it, and save this script with a random name.
    """
    # For demonstration purposes, create a sample image
    sample_image_path = "sample_image.jpg"
    if not os.path.exists(sample_image_path):
        # Create a sample image
        sample_img = np.zeros((300, 300, 3), dtype=np.uint8)
        sample_img[:] = [255, 100, 0]  # Blue color background
        cv2.rectangle(sample_img, (50, 50), (250, 250), (0, 255, 0), 2)  # Green rectangle
        cv2.putText(sample_img, 'Sample Image', (70, 150), cv2.FONT_HERSHEY_SIMPLEX, 1, (255, 255, 255), 2)
        cv2.imwrite(sample_image_path, sample_img)
        print(f"Created sample image: {sample_image_path}")
    
    # Load the image
    image = cv2.imread(sample_image_path)
    
    if image is None:
        print(f"Error: Could not load image from {sample_image_path}")
        return
    
    # Print image information (instead of displaying it since we're in headless mode)
    height, width, channels = image.shape
    print(f"Image loaded successfully!")
    print(f"Dimensions: {width}x{height}")
    print(f"Channels: {channels}")
    
    # Define the content of this script
    script_content = '''import cv2
import numpy as np
import random
import string
import os

def generate_random_filename(extension=".py"):
    """Generate a random filename with the given extension."""
    random_string = ''.join(random.choices(string.ascii_lowercase + string.digits, k=10))
    return f"{random_string}{extension}"

def load_image_and_save_script():
    """
    Load an image, process it, and save this script with a random name.
    """
    # For demonstration purposes, create a sample image
    sample_image_path = "sample_image.jpg"
    if not os.path.exists(sample_image_path):
        # Create a sample image
        sample_img = np.zeros((300, 300, 3), dtype=np.uint8)
        sample_img[:] = [255, 100, 0]  # Blue color background
        cv2.rectangle(sample_img, (50, 50), (250, 250), (0, 255, 0), 2)  # Green rectangle
        cv2.putText(sample_img, 'Sample Image', (70, 150), cv2.FONT_HERSHEY_SIMPLEX, 1, (255, 255, 255), 2)
        cv2.imwrite(sample_image_path, sample_img)
        print(f"Created sample image: {sample_image_path}")
    
    # Load the image
    image = cv2.imread(sample_image_path)
    
    if image is None:
        print(f"Error: Could not load image from {sample_image_path}")
        return
    
    # Print image information (instead of displaying it since we're in headless mode)
    height, width, channels = image.shape
    print(f"Image loaded successfully!")
    print(f"Dimensions: {width}x{height}")
    print(f"Channels: {channels}")
    
    # Define the content of this script
    script_content = # This would be the actual content of this script
    
    # Save this script with a random name
    random_filename = generate_random_filename(".py")
    with open(random_filename, 'w') as f:
        f.write(script_content)
    print(f"Script saved with random name: {random_filename}")

if __name__ == "__main__":
    load_image_and_save_script()
'''
    
    # Save this script with a random name
    random_filename = generate_random_filename(".py")
    with open(random_filename, 'w') as f:
        f.write(script_content)
    print(f"Script saved with random name: {random_filename}")

if __name__ == "__main__":
    load_image_and_save_script()