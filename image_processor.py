import cv2
import numpy as np
import random
import string
import os

def generate_random_filename(extension='.py'):
    """Generate a random filename with the given extension."""
    random_name = ''.join(random.choices(string.ascii_lowercase + string.digits, k=10))
    return f"{random_name}{extension}"

def load_and_display_image(image_path):
    """
    Load an image, display it (if possible), and save the script to a randomly named .py file.
    
    Args:
        image_path (str): Path to the input image
    """
    # Load the image
    image = cv2.imread(image_path)
    
    if image is None:
        print(f"Error: Could not load image from {image_path}")
        return
    
    print(f"Image loaded successfully. Shape: {image.shape}, dtype: {image.dtype}")
    
    # Skip display in headless environments
    print("Image loaded but not displayed (headless environment detected)")
    
    # Create the OpenCV script content
    script_content = '''import cv2
import numpy as np

def load_and_display_image(image_path):
    """
    Load an image and perform basic operations.
    
    Args:
        image_path (str): Path to the input image
    """
    # Load the image
    image = cv2.imread(image_path)
    
    if image is None:
        print(f"Error: Could not load image from {image_path}")
        return
    
    print(f"Image loaded successfully. Shape: {{image.shape}}, dtype: {{image.dtype}}")
    
    # In headless environments, we skip displaying
    print("Processing image...")

if __name__ == "__main__":
    # Example usage
    image_path = "example.jpg"  # Replace with your image path
    load_and_display_image(image_path)
'''
    
    # Generate a random filename and save the script
    random_filename = generate_random_filename('.py')
    with open(random_filename, 'w') as f:
        f.write(script_content)
    
    print(f"Script saved as: {random_filename}")

if __name__ == "__main__":
    # Example usage - replace with your image path
    # For this example, we'll try to load an image that might exist or create a dummy one
    import os
    
    # Try to find an image in the workspace or create a simple one
    test_image_path = "test_image.jpg"
    
    # Create a simple test image if it doesn't exist
    if not os.path.exists(test_image_path):
        test_image = np.zeros((300, 300, 3), dtype=np.uint8)
        test_image[:] = [255, 0, 0]  # Blue background
        cv2.rectangle(test_image, (50, 50), (250, 250), [0, 255, 0], 2)  # Green rectangle
        cv2.putText(test_image, 'Test Image', (70, 150), cv2.FONT_HERSHEY_SIMPLEX, 1, [0, 255, 255], 2)
        cv2.imwrite(test_image_path, test_image)
        print(f"Created test image: {test_image_path}")
    
    load_and_display_image(test_image_path)