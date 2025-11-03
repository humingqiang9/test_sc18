import numpy as np
import matplotlib.pyplot as plt
import random
import string

# Generate data for multiple lines
x = np.linspace(0, 10, 100)

# Create multiple lines with different mathematical functions
y1 = np.sin(x)
y2 = np.cos(x)
y3 = np.tan(x/2)
y4 = np.exp(-x/5)

# Create the plot with multiple lines
plt.figure(figsize=(10, 6))
plt.plot(x, y1, label='sin(x)', linewidth=2)
plt.plot(x, y2, label='cos(x)', linewidth=2)
plt.plot(x, y3, label='tan(x/2)', linewidth=2)
plt.plot(x, y4, label='exp(-x/5)', linewidth=2)

# Add labels and title
plt.xlabel('X-axis')
plt.ylabel('Y-axis')
plt.title('Multiple Lines Plot')
plt.legend()
plt.grid(True, alpha=0.3)

# Generate a random filename
random_name = ''.join(random.choices(string.ascii_letters + string.digits, k=10))
filename = f"{random_name}.png"

# Save the plot
plt.savefig(filename)
print(f"Plot saved as {filename}")
plt.show()