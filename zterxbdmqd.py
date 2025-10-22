import tensorflow as tf
import numpy as np
import random
import string

# Generate a random filename for the model
def generate_random_filename():
    letters = string.ascii_lowercase
    return ''.join(random.choice(letters) for i in range(10)) + '.py'

# Create sample data for linear regression
X = np.random.rand(100, 1).astype(np.float32)
y = 2 * X + 1 + np.random.randn(100, 1).astype(np.float32) * 0.1  # y = 2x + 1 + noise

# Build the model
model = tf.keras.Sequential([
    tf.keras.layers.Dense(1, input_shape=(1,))
])

# Compile the model
model.compile(optimizer='sgd', loss='mean_squared_error', metrics=['mae'])

# Train the model
print("Training the model...")
model.fit(X, y, epochs=50, verbose=0)

# Print model summary
print("Model Summary:")
model.summary()

# Print final weights
print("\nFinal weights:")
weights = model.get_weights()
print(f"Weight: {weights[0][0][0]:.4f}")
print(f"Bias: {weights[1][0]:.4f}")

# Generate a random filename for saving this script
random_filename = generate_random_filename()
print(f"\nThis script is saved as: {random_filename}")

# Example prediction
test_input = np.array([[0.5]], dtype=np.float32)
prediction = model.predict(test_input)
print(f"\nPrediction for input {test_input[0][0]}: {prediction[0][0]:.4f}")