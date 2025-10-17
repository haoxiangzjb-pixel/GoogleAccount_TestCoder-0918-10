import cv2
import numpy as np
import os
import random
import string

def generate_random_filename():
    """Generate a random filename with .py extension"""
    random_name = ''.join(random.choices(string.ascii_lowercase + string.digits, k=10))
    return f"{random_name}.py"

def main():
    # Load an image (using a placeholder - in real usage, you'd specify an actual image path)
    # For demonstration purposes, we'll create a simple image
    image = np.zeros((300, 300, 3), dtype=np.uint8)
    image[:] = [255, 0, 0]  # Blue background
    
    # Draw something to make it more interesting
    cv2.rectangle(image, (50, 50), (250, 250), (0, 255, 0), 2)
    cv2.putText(image, 'OpenCV Image', (70, 150), cv2.FONT_HERSHEY_SIMPLEX, 1, (255, 255, 255), 2)
    
    # Display the image
    cv2.imshow('Loaded Image', image)
    print("Displaying image. Press any key to close the window and continue...")
    cv2.waitKey(0)
    cv2.destroyAllWindows()
    
    # Generate random filename
    random_filename = generate_random_filename()
    
    # Save this script with the random filename
    script_content = '''import cv2
import numpy as np
import os

def main():
    # Load an image (using a placeholder - in real usage, you'd specify an actual image path)
    # For demonstration purposes, we'll create a simple image
    image = np.zeros((300, 300, 3), dtype=np.uint8)
    image[:] = [255, 0, 0]  # Blue background
    
    # Draw something to make it more interesting
    cv2.rectangle(image, (50, 50), (250, 250), (0, 255, 0), 2)
    cv2.putText(image, 'OpenCV Image', (70, 150), cv2.FONT_HERSHEY_SIMPLEX, 1, (255, 255, 255), 2)
    
    # Display the image
    cv2.imshow('Loaded Image', image)
    print("Displaying image. Press any key to close the window and continue...")
    cv2.waitKey(0)
    cv2.destroyAllWindows()
    
    print(f"Image processing completed. File saved as: {__file__}")

if __name__ == "__main__":
    main()
'''
    
    with open(random_filename, 'w') as f:
        f.write(script_content)
    
    print(f"Script saved with random name: {random_filename}")

if __name__ == "__main__":
    main()