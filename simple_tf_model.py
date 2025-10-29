import tensorflow as tf
import numpy as np

# Print TensorFlow version
print(f"TensorFlow version: {tf.__version__}")

# Generate minimal sample data for linear regression
X = np.array([[1.0], [2.0], [3.0]], dtype=np.float32)
y = np.array([[3.0], [5.0], [7.0]], dtype=np.float32)  # y = 2*x + 1

print(f"Input data shape: {X.shape}")
print(f"Output data shape: {y.shape}")

# Create a simple linear regression model
model = tf.keras.Sequential([
    tf.keras.layers.Dense(1, input_shape=(1,))
])

# Compile the model
model.compile(optimizer='sgd', loss='mse')

print("Model built successfully")

# Show initial weights
initial_weights = model.get_weights()
print(f"Initial weights: {initial_weights[0][0][0]:.3f}, bias: {initial_weights[1][0]:.3f}")

# Train for just 1 epoch to keep it fast
print("Training model...")
model.fit(X, y, epochs=1, verbose=0)

# Show final weights
final_weights = model.get_weights()
print(f"Final weights: {final_weights[0][0][0]:.3f}, bias: {final_weights[1][0]:.3f}")

# Make a prediction
prediction = model.predict(np.array([[4.0]]), verbose=0)
print(f"Prediction for x=4.0: {prediction[0][0]:.3f}")
print(f"Expected (2*4+1): 9.000")

print("Simple linear regression model completed successfully!")