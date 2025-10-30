import cv2
import numpy as np
import random
import string
import os

def generate_random_filename(extension='.py'):
    """Generate a random filename with the specified extension."""
    random_name = ''.join(random.choices(string.ascii_letters + string.digits, k=12))
    return random_name + extension

def main():
    # Create a sample image since we don't know what images are available
    # Create a sample image (a simple colored rectangle)
    sample_img = np.zeros((300, 300, 3), dtype=np.uint8)
    sample_img[:] = [255, 100, 50]  # Blue, Green, Red values
    
    # Draw a rectangle
    cv2.rectangle(sample_img, (50, 50), (250, 250), (0, 255, 0), 3)
    
    # Draw some text
    cv2.putText(sample_img, 'Test Image', (70, 150), cv2.FONT_HERSHEY_SIMPLEX, 1, (255, 255, 255), 2)
    
    # Save the sample image temporarily
    temp_filename = "temp_test_image.jpg"
    cv2.imwrite(temp_filename, sample_img)
    
    print(f"Created test image: {temp_filename}")
    
    # Load the image
    img = cv2.imread(temp_filename)
    
    if img is not None:
        print(f"Successfully loaded image: {temp_filename}")
        
        # Generate a random filename for saving the image
        random_img_filename = generate_random_filename('.jpg')
        
        # Save the image with the random filename
        success = cv2.imwrite(random_img_filename, img)
        
        if success:
            print(f"Image saved as: {random_img_filename}")
        else:
            print("Error: Could not save the image")
    
    # Clean up the temporary file
    if os.path.exists(temp_filename):
        os.remove(temp_filename)
        print(f"Removed temporary file: {temp_filename}")

if __name__ == "__main__":
    main()
    print("OpenCV script executed successfully!")