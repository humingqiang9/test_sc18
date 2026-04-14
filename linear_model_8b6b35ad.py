import tensorflow as tf
import numpy as np

# Generate synthetic data for linear regression
# y = 2x + 1 + noise
np.random.seed(42)
X_train = np.random.rand(100, 1).astype(np.float32)
y_train = 2 * X_train + 1 + 0.1 * np.random.randn(100, 1).astype(np.float32)

# Build a simple linear regression model
model = tf.keras.Sequential([
    tf.keras.layers.Dense(units=1, input_shape=[1])
])

# Compile the model
model.compile(optimizer='sgd', loss='mean_squared_error')

# Train the model
print("Training the model...")
history = model.fit(X_train, y_train, epochs=100, verbose=0)

# Evaluate the model
print("\nModel trained successfully!")
print(f"Learned weights: {model.get_weights()[0][0][0]:.4f}")
print(f"Learned bias: {model.get_weights()[1][0]:.4f}")
print("\nExpected: y = 2x + 1")

# Make predictions
X_test = np.array([[0.5], [1.0], [1.5]], dtype=np.float32)
predictions = model.predict(X_test, verbose=0)
print(f"\nPredictions for X={X_test.flatten()}:")
for x, pred in zip(X_test.flatten(), predictions.flatten()):
    print(f"  x={x:.1f} -> y={pred:.4f}")
