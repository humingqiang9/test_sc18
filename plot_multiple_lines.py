import matplotlib.pyplot as plt
import numpy as np
import random
import string

# Generate random filename
def random_filename():
    letters = string.ascii_lowercase
    return ''.join(random.choice(letters) for i in range(10)) + '.png'

# Generate data for multiple lines
x = np.linspace(0, 10, 100)
y1 = np.sin(x)
y2 = np.cos(x)
y3 = np.tan(x)
y4 = np.exp(-x)

# Create the plot with multiple lines
plt.figure(figsize=(10, 6))
plt.plot(x, y1, label='sin(x)', linewidth=2)
plt.plot(x, y2, label='cos(x)', linewidth=2)
plt.plot(x, y3, label='tan(x)', linewidth=2)
plt.plot(x, y4, label='exp(-x)', linewidth=2)

# Add labels and title
plt.xlabel('X values')
plt.ylabel('Y values')
plt.title('Multiple Lines Plot')
plt.legend()
plt.grid(True)

# Generate random filename and save the plot
filename = random_filename()
plt.savefig(filename)
print(f"Plot saved as {filename}")
plt.show()