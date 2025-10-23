import tensorflow as tf
import numpy as np
import random
import string

# Generate random data for linear regression
def generate_data(num_samples=100):
    X = np.random.randn(num_samples, 1).astype(np.float32)
    y = 2 * X + 1 + 0.1 * np.random.randn(num_samples, 1).astype(np.float32)  # y = 2x + 1 + noise
    return X, y

# Build the model
model = tf.keras.Sequential([
    tf.keras.layers.Dense(1, input_shape=(1,))
])

# Compile the model
model.compile(optimizer='adam',
              loss='mean_squared_error',
              metrics=['mae'])

# Generate training data
X_train, y_train = generate_data(1000)

# Train the model
print("Training the model...")
history = model.fit(X_train, y_train, epochs=50, verbose=0)

# Print final loss
print(f"Final loss: {history.history['loss'][-1]:.4f}")

# Test the model
X_test, y_test = generate_data(100)
predictions = model.predict(X_test)
print(f"Test loss: {model.evaluate(X_test, y_test, verbose=0):.4f}")

# Show some example predictions vs actual values
print("\nSample predictions:")
for i in range(5):
    print(f"Input: {X_test[i][0]:.2f}, Actual: {y_test[i][0]:.2f}, Predicted: {predictions[i][0]:.2f}")

# Save the model
random_name = ''.join(random.choices(string.ascii_lowercase + string.digits, k=10)) + '.h5'
model.save(random_name)
print(f"\nModel saved as {random_name}")