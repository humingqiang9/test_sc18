import matplotlib.pyplot as plt
import numpy as np
import random
import string

# Generate some random data for the scatter plot
np.random.seed(42)  # for reproducible results
x = np.random.normal(50, 15, 100)
y = np.random.normal(60, 10, 100)

# Create a random filename
random_name = ''.join(random.choices(string.ascii_lowercase + string.digits, k=10))
filename = f"scatter_plot_{random_name}.png"

# Create the scatter plot
plt.figure(figsize=(10, 8))
plt.scatter(x, y, alpha=0.6, c='blue')
plt.title('Scatter Plot')
plt.xlabel('X Values')
plt.ylabel('Y Values')

# Add a trend line
z = np.polyfit(x, y, 1)
p = np.poly1d(z)
plt.plot(x, p(x), "r--", linewidth=2)

# Save the plot
plt.savefig(filename)
plt.close()

print(f"Scatter plot saved as: {filename}")