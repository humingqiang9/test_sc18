import cv2
import numpy as np
import random
import string
import os

def generate_random_filename(extension='.jpg'):
    """Generate a random filename with the specified extension."""
    random_name = ''.join(random.choices(string.ascii_letters + string.digits, k=10))
    return random_name + extension

def load_display_save_image(image_path):
    """Load an image, display it, and save it with a random name."""
    # Load the image
    img = cv2.imread(image_path)
    
    if img is None:
        print(f"Error: Could not load image from {image_path}")
        return
    
    # Display the image
    cv2.imshow('Loaded Image', img)
    print("Displaying image. Press any key to close the window and continue...")
    cv2.waitKey(0)  # Wait for a key press
    cv2.destroyAllWindows()  # Close the display window
    
    # Generate a random filename for saving
    random_filename = generate_random_filename('.jpg')
    
    # Save the image with the random filename
    success = cv2.imwrite(random_filename, img)
    
    if success:
        print(f"Image saved as: {random_filename}")
    else:
        print("Error: Could not save the image")
    
    return random_filename

# Example usage
if __name__ == "__main__":
    # For this example, we'll create a simple test image since we don't know what images are available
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
    
    # Now load, display, and save with random name
    random_saved_name = load_display_save_image(temp_filename)
    
    # Clean up the temporary file
    if os.path.exists(temp_filename):
        os.remove(temp_filename)
        print(f"Removed temporary file: {temp_filename}")
    
    print("Script completed successfully!")