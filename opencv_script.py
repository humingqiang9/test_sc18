import cv2
import numpy as np
import os
import sys
from random import randint

def load_and_display_image(image_path):
    """
    Load an image, display it, and save it with a random filename
    """
    # Load the image
    img = cv2.imread(image_path)
    
    if img is None:
        print(f"Error: Could not load image from {image_path}")
        return
    
    # Display the image
    cv2.imshow('Loaded Image', img)
    
    # Wait for a key press
    print("Press any key to continue...")
    cv2.waitKey(0)
    cv2.destroyAllWindows()
    
    # Generate a random filename for the output image
    random_name = f"output_{randint(1000, 9999)}.jpg"
    
    # Save the image with the random name
    success = cv2.imwrite(random_name, img)
    
    if success:
        print(f"Image saved as {random_name}")
    else:
        print("Error saving image")

if __name__ == "__main__":
    # For demonstration purposes, we'll create a simple image if no file is provided
    # In a real scenario, you would pass an image file as an argument
    if len(sys.argv) > 1:
        image_path = sys.argv[1]
    else:
        # Create a sample image if no file is provided
        sample_img = np.zeros((300, 300, 3), dtype=np.uint8)
        sample_img[:] = [255, 100, 0]  # Blue background
        cv2.rectangle(sample_img, (50, 50), (250, 250), (0, 255, 0), 2)  # Green rectangle
        cv2.putText(sample_img, 'Sample Image', (70, 150), cv2.FONT_HERSHEY_SIMPLEX, 1, (255, 255, 255), 2)
        
        # Save the sample image temporarily
        temp_path = "temp_sample.jpg"
        cv2.imwrite(temp_path, sample_img)
        image_path = temp_path
    
    load_and_display_image(image_path)
    
    # Clean up the temporary file if we created one
    if 'temp_path' in locals() and os.path.exists(temp_path):
        os.remove(temp_path)