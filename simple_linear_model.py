import tensorflow as tf
import numpy as np
import random

# Set random seed for reproducibility
random.seed(42)
np.random.seed(42)
tf.random.set_seed(42)

# Limit threading to avoid issues in constrained environments
tf.config.threading.set_inter_op_parallelism_threads(1)
tf.config.threading.set_intra_op_parallelism_threads(1)

# Generate simple data for linear regression
X = np.array([[1.0], [2.0], [3.0], [4.0], [5.0]], dtype=np.float32)
y = np.array([[2.1], [3.9], [6.1], [8.0], [9.9]], dtype=np.float32)  # Approximately y = 2*x + 0.1

# Create a simple model
model = tf.keras.Sequential([
    tf.keras.layers.Dense(1, input_shape=(1,))
])

# Compile the model
model.compile(optimizer='sgd', loss='mean_squared_error')

print("Model created successfully!")
print("Training model...")

# Train for just a few epochs to avoid timeout issues
model.fit(X, y, epochs=10, verbose=0)

# Make a prediction
prediction = model.predict(np.array([[6.0]], dtype=np.float32), verbose=0)
print(f"Prediction for input 6.0: {prediction[0][0]:.2f}")

# Get learned parameters
weights, bias = model.layers[0].get_weights()
print(f"Learned weight: {weights[0][0]:.2f}, bias: {bias[0]:.2f}")
print("Simple linear regression model completed!")