import cv2
import numpy as np
import os
import sys
from datetime import datetime
import random
import string

def generate_random_filename():
    """Generate a random filename with .py extension"""
    random_string = ''.join(random.choices(string.ascii_lowercase + string.digits, k=10))
    return f"{random_string}.py"

def load_and_display_image(image_path):
    """
    Load an image, display it (if possible), and save the script with a random name
    """
    # Load the image
    img = cv2.imread(image_path)
    
    if img is None:
        print(f"Error: Could not load image from {image_path}")
        return
    
    # Print image information
    height, width, channels = img.shape
    print(f"Image loaded successfully!")
    print(f"Dimensions: {width}x{height}")
    print(f"Channels: {channels}")
    
    # Check if we're in a headless environment before trying to display
    import os
    if os.getenv('DISPLAY'):
        try:
            cv2.imshow('Loaded Image', img)
            print("Displaying image. Press any key in the image window to close it...")
            cv2.waitKey(0)  # Wait for a key press
            cv2.destroyAllWindows()  # Close the window
            print("Image displayed successfully (in compatible environment)")
        except cv2.error as e:
            print(f"Could not display image: {e}")
    else:
        print("Running in headless environment, skipping image display")
        print("Image data loaded successfully in memory")
    
    # Generate a random filename for this script
    random_filename = generate_random_filename()
    
    # Read the current script content
    with open(__file__, 'r') as f:
        script_content = f.read()
    
    # Write the script content to the new random filename
    with open(random_filename, 'w') as f:
        f.write(script_content)
    
    print(f"Script saved with random name: {random_filename}")

if __name__ == "__main__":
    # For demonstration, let's create a simple image if no image path is provided
    if len(sys.argv) < 2:
        # Create a sample image
        sample_img = np.zeros((300, 300, 3), dtype=np.uint8)
        sample_img[:] = [255, 100, 0]  # Blue background
        
        # Draw some shapes
        cv2.rectangle(sample_img, (50, 50), (250, 250), (0, 255, 0), 2)
        cv2.circle(sample_img, (150, 150), 50, (0, 0, 255), -1)
        cv2.putText(sample_img, 'Sample Image', (60, 100), cv2.FONT_HERSHEY_SIMPLEX, 0.7, (255, 255, 255), 2)
        
        # Save the sample image temporarily
        temp_image_path = "temp_sample_image.jpg"
        cv2.imwrite(temp_image_path, sample_img)
        print(f"Created a sample image: {temp_image_path}")
        load_and_display_image(temp_image_path)
        
        # Clean up the temporary image
        if os.path.exists(temp_image_path):
            os.remove(temp_image_path)
    else:
        # Use the provided image path
        image_path = sys.argv[1]
        load_and_display_image(image_path)