import tensorflow as tf
import numpy as np

# Generate random data for linear regression
np.random.seed(42)
X = np.random.rand(100, 1).astype(np.float32)
y = 2 * X + 1 + np.random.randn(100, 1) * 0.1  # y = 2x + 1 + noise

# Create a simple linear regression model using the functional API
inputs = tf.keras.Input(shape=(1,))
outputs = tf.keras.layers.Dense(units=1)(inputs)
model = tf.keras.Model(inputs=inputs, outputs=outputs)

# Compile the model
model.compile(optimizer='sgd', loss='mean_squared_error')

# Train the model
print("Training the model...")
history = model.fit(X, y, epochs=50, verbose=1)

# Print final loss
print(f"Final loss: {history.history['loss'][-1]:.4f}")

# Get the learned parameters
weights, bias = model.layers[1].get_weights()  # Dense layer is the second layer
print(f"Learned weight: {weights[0][0]:.4f}")
print(f"Learned bias: {bias[0]:.4f}")

# Make predictions
predictions = model.predict(X[:5])  # Predict on first 5 samples
print(f"First 5 predictions: {predictions.flatten()}")
print(f"Actual values: {y[:5].flatten()}")

# Save the model
model.save('simple_linear_regression_model.h5')
print("Model saved as 'simple_linear_regression_model.h5'")