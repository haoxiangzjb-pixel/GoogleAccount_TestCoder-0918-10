import tensorflow as tf
import numpy as np
import matplotlib.pyplot as plt

# Generate random data for linear regression
np.random.seed(42)
X = np.random.rand(100, 1).astype(np.float32)
y = 2 * X + 1 + np.random.randn(100, 1) * 0.1  # y = 2x + 1 + noise

# Create a simple linear regression model
model = tf.keras.Sequential([
    tf.keras.layers.Dense(units=1, input_shape=(1,))
])

# Compile the model
model.compile(optimizer='sgd', loss='mean_squared_error')

# Train the model
print("Training the model...")
history = model.fit(X, y, epochs=100, verbose=0)

# Print final loss
print(f"Final loss: {history.history['loss'][-1]:.4f}")

# Get the learned parameters
weights, bias = model.layers[0].get_weights()
print(f"Learned weight: {weights[0][0]:.4f}")
print(f"Learned bias: {bias[0]:.4f}")

# Make predictions
predictions = model.predict(X)

# Save the model
model.save('linear_regression_model.h5')
print("Model saved as 'linear_regression_model.h5'")

# Optional: Plot the results
plt.figure(figsize=(10, 6))
plt.scatter(X, y, label='Data', alpha=0.6)
plt.plot(X, predictions, color='red', label='Fitted line')
plt.xlabel('X')
plt.ylabel('y')
plt.title('Linear Regression with TensorFlow')
plt.legend()
plt.savefig('linear_regression_plot.png')
print("Plot saved as 'linear_regression_plot.png'")