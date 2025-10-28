import cv2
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
