import tensorflow as tf
import numpy as np

# Simple linear regression example
# Generate data: y = 2x + 1 + noise
np.random.seed(42)
X = np.random.randn(100, 1).astype(np.float32)
y = 2 * X + 1 + 0.1 * np.random.randn(100, 1).astype(np.float32)

# Create a simple linear model
model = tf.keras.Sequential([
    tf.keras.layers.Dense(units=1, input_shape=(1,))
])

# Compile the model
model.compile(optimizer='sgd', loss='mean_squared_error')

# Train the model
print("Training the model...")
model.fit(X, y, epochs=50, verbose=0)

# Test the model
test_x = np.array([[0.5], [1.0], [-0.5]], dtype=np.float32)
predictions = model.predict(test_x)
print(f"Test predictions: {predictions.flatten()}")
print(f"Expected (approx): {2 * test_x.flatten() + 1}")

