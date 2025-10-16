import cv2
import numpy as np
import random
import string
import os

def generate_random_filename(extension=".py"):
    """Generate a random filename with the given extension."""
    random_string = ''.join(random.choices(string.ascii_lowercase + string.digits, k=10))
    return f"{random_string}{extension}"

def load_and_display_image(image_path):
    """
    Load an image from the given path, display it, and save this script with a random name.
    """
    # Load the image
    image = cv2.imread(image_path)
    
    if image is None:
        print(f"Error: Could not load image from {image_path}")
        return
    
    # Display the image
    cv2.imshow('Loaded Image', image)
    print("Press any key in the image window to close it and continue...")
    cv2.waitKey(0)
    cv2.destroyAllWindows()
    
    # Print image information
    height, width, channels = image.shape
    print(f"Image loaded successfully!")
    print(f"Dimensions: {width}x{height}")
    print(f"Channels: {channels}")
    
    # Save this script with a random name
    script_content = '''import cv2
import numpy as np
import random
import string
import os

def generate_random_filename(extension=".py"):
    """Generate a random filename with the given extension."""
    random_string = ''.join(random.choices(string.ascii_lowercase + string.digits, k=10))
    return f"{random_string}{extension}"

def load_and_display_image(image_path):
    """
    Load an image from the given path, display it, and save this script with a random name.
    """
    # Load the image
    image = cv2.imread(image_path)
    
    if image is None:
        print(f"Error: Could not load image from {image_path}")
        return
    
    # Display the image
    cv2.imshow('Loaded Image', image)
    print("Press any key in the image window to close it and continue...")
    cv2.waitKey(0)
    cv2.destroyAllWindows()
    
    # Print image information
    height, width, channels = image.shape
    print(f"Image loaded successfully!")
    print(f"Dimensions: {width}x{height}")
    print(f"Channels: {channels}")
    
    # Save this script with a random name
    script_content = # This would be the actual content of this script
    random_filename = generate_random_filename(".py")
    with open(random_filename, 'w') as f:
        f.write(script_content)
    print(f"Script saved with random name: {random_filename}")

if __name__ == "__main__":
    # Replace 'path_to_your_image.jpg' with the actual image path
    image_path = 'path_to_your_image.jpg'
    load_and_display_image(image_path)
'''
    
    random_filename = generate_random_filename(".py")
    with open(random_filename, 'w') as f:
        f.write(script_content)
    print(f"Script saved with random name: {random_filename}")

if __name__ == "__main__":
    # For demonstration purposes, we'll create a simple image if one doesn't exist
    sample_image_path = "sample_image.jpg"
    if not os.path.exists(sample_image_path):
        # Create a sample image
        sample_img = np.zeros((300, 300, 3), dtype=np.uint8)
        sample_img[:] = [255, 100, 0]  # Blue color
        cv2.rectangle(sample_img, (50, 50), (250, 250), (0, 255, 0), 2)  # Green rectangle
        cv2.putText(sample_img, 'Sample Image', (70, 150), cv2.FONT_HERSHEY_SIMPLEX, 1, (255, 255, 255), 2)
        cv2.imwrite(sample_image_path, sample_img)
        print(f"Created sample image: {sample_image_path}")
    
    load_and_display_image(sample_image_path)