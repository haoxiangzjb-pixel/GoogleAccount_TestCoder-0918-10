import tensorflow as tf
import numpy as np
import random
import string

print("Creating a simple linear regression model with TensorFlow...")

# Generate random data for linear regression
def generate_data(num_samples=100):
    X = np.random.randn(num_samples, 1).astype(np.float32)
    # Linear relationship: y = 2x + 1 + some noise
    y = 2 * X + 1 + 0.1 * np.random.randn(num_samples, 1).astype(np.float32)
    return X, y

# Build a simple model
model = tf.keras.Sequential([
    tf.keras.layers.Dense(1, input_shape=(1,))
])

# Compile the model with a simpler optimizer
model.compile(optimizer='sgd',  # Using SGD instead of Adam for simplicity
              loss='mean_squared_error',
              metrics=['mae'])

# Generate small training dataset
X_train, y_train = generate_data(200)

# Train the model for fewer epochs
print("Training the model...")
history = model.fit(X_train, y_train, epochs=10, verbose=1)

# Print final loss
print(f"Final training loss: {history.history['loss'][-1]:.4f}")

# Generate test data
X_test, y_test = generate_data(50)

# Evaluate the model
test_loss = model.evaluate(X_test, y_test, verbose=0)
print(f"Test loss: {test_loss:.4f}")

# Show some example predictions
print("\nSample predictions:")
predictions = model.predict(X_test[:5])
for i in range(5):
    print(f"Input: {X_test[i][0]:.2f}, Actual: {y_test[i][0]:.2f}, Predicted: {predictions[i][0]:.2f}")

# Generate a random filename for the saved model
random_filename = 'model_' + ''.join(random.choices(string.ascii_lowercase + string.digits, k=8)) + '.h5'

# Save the model with the random filename
model.save(random_filename)
print(f"\nModel saved as: {random_filename}")

print("Linear regression model created and saved successfully!")