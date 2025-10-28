import cv2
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
