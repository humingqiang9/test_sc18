import cv2
import numpy as np
import random
import string

def create_sample_image():
    """Create a sample image for demonstration"""
    # Create a blank image (white background)
    img = np.ones((300, 300, 3), dtype=np.uint8) * 255
    
    # Draw some shapes to make it interesting
    cv2.rectangle(img, (50, 50), (250, 250), (0, 255, 0), -1)  # Green square
    cv2.circle(img, (150, 150), 50, (255, 0, 0), -1)  # Blue circle
    cv2.putText(img, 'Sample Image', (70, 280), cv2.FONT_HERSHEY_SIMPLEX, 0.7, (0, 0, 0), 2)
    
    return img

def main():
    # Create a sample image
    img = create_sample_image()
    
    # Generate a random filename for the saved image
    random_name = ''.join(random.choices(string.ascii_lowercase + string.digits, k=10))
    output_filename = f"{random_name}.jpg"
    
    # Save the image
    success = cv2.imwrite(output_filename, img)
    
    if success:
        print(f"Image saved as {output_filename}")
    else:
        print("Failed to save image")
    
    # Also save the original Python script with a random name
    random_script_name = ''.join(random.choices(string.ascii_lowercase + string.digits, k=10)) + ".py"
    
    # Read this script's content and save it with the random name
    with open(__file__, 'r') as f:
        script_content = f.read()
    
    with open(random_script_name, 'w') as f:
        f.write(script_content)
    
    print(f"Python script saved as {random_script_name}")

if __name__ == "__main__":
    main()