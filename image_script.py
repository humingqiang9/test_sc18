import cv2
import numpy as np
import random
import string
import os

def generate_random_filename(extension='.py'):
    """Generate a random filename with the given extension."""
    random_name = ''.join(random.choices(string.ascii_lowercase + string.digits, k=10))
    return f"{random_name}{extension}"

def main():
    # Create a sample image for demonstration (since we don't know if a specific image exists)
    # In a real scenario, you would load an existing image with cv2.imread()
    sample_image = np.zeros((300, 300, 3), dtype=np.uint8)
    sample_image[:] = [255, 100, 0]  # Blue color background
    
    # Draw some shapes to make the image more interesting
    cv2.rectangle(sample_image, (50, 50), (250, 250), (0, 255, 0), 2)
    cv2.putText(sample_image, 'Sample Image', (70, 150), cv2.FONT_HERSHEY_SIMPLEX, 1, (255, 255, 255), 2)
    
    # Check if we're in a headless environment before trying to display
    import os
    if os.getenv('DISPLAY'):
        # Try to display the image, but handle the case where no display is available
        try:
            cv2.imshow('Sample Image', sample_image)
            print("Displaying image. Press any key to continue...")
            cv2.waitKey(0)
            cv2.destroyAllWindows()
        except cv2.error as e:
            print(f"Could not display image: {e}")
            print("Image was created successfully in memory.")
    else:
        print("Running in headless environment, skipping image display.")
        print("Image was created successfully in memory.")
    
    # Save the script itself to a randomly named .py file
    random_filename = generate_random_filename()
    script_content = '''import cv2
import numpy as np

# Load and display an image
# For this example, we create a sample image
sample_image = np.zeros((300, 300, 3), dtype=np.uint8)
sample_image[:] = [255, 100, 0]  # Blue color background
cv2.rectangle(sample_image, (50, 50), (250, 250), (0, 255, 0), 2)
cv2.putText(sample_image, 'Sample Image', (70, 150), cv2.FONT_HERSHEY_SIMPLEX, 1, (255, 255, 255), 2)

# Display the image
cv2.imshow('Sample Image', sample_image)
print("Displaying image. Press any key to continue...")
cv2.waitKey(0)
cv2.destroyAllWindows()
'''
    
    with open(random_filename, 'w') as f:
        f.write(script_content)
    
    print(f"Script saved to randomly named file: {random_filename}")

if __name__ == "__main__":
    main()