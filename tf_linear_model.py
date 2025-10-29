import tensorflow as tf
import numpy as np

print("TensorFlow version:", tf.__version__)

# Generate sample data for linear regression
np.random.seed(42)
X = np.random.randn(100, 1).astype(np.float32)
y = 2 * X + 1 + 0.1 * np.random.randn(100, 1).astype(np.float32)

print("Data shape:", X.shape, y.shape)

# Create a simple linear regression model using the functional API
inputs = tf.keras.Input(shape=(1,))
outputs = tf.keras.layers.Dense(1)(inputs)
model = tf.keras.Model(inputs=inputs, outputs=outputs)

# Compile the model
model.compile(optimizer='adam',
              loss='mean_squared_error',
              metrics=['mae'])

# Display model summary
print("\nModel Summary:")
model.summary()

# Train the model for just a few epochs
print("\nTraining the model...")
history = model.fit(X, y, epochs=5, verbose=1)

# Get the learned weights and bias
weights, bias = model.layers[1].get_weights()  # Dense layer is at index 1
print(f"\nLearned weight: {weights[0][0]:.3f}")
print(f"Learned bias: {bias[0]:.3f}")
print(f"True weight: 2.0, True bias: 1.0")

# Make predictions on first 5 samples
predictions = model.predict(X[:5])
print(f"\nFirst 5 predictions: {predictions.flatten()}")
print(f"First 5 actual values: {y.flatten()[:5]}")

print("\nModel training completed successfully!")