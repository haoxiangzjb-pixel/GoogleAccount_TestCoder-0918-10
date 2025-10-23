import tensorflow as tf
import numpy as np
import random
import string
import os

print("Creating a simple linear regression model with TensorFlow...")

# Set environment variables to avoid threading issues
os.environ['TF_NUM_INTEROP_THREADS'] = '1'
os.environ['TF_NUM_INTRAOP_THREADS'] = '1'

# Generate a small dataset for linear regression
X_train = np.array([[1.0], [2.0], [3.0], [4.0]], dtype=np.float32)
y_train = np.array([[3.0], [5.0], [7.0], [9.0]], dtype=np.float32)  # y = 2x + 1

# Create a simple model with explicit input layer to avoid warnings
model = tf.keras.Sequential([
    tf.keras.layers.Input(shape=(1,)),
    tf.keras.layers.Dense(1)
])

# Compile the model
model.compile(optimizer='sgd', loss='mean_squared_error')

print("Training the model...")
# Train for just 1 epoch with minimal verbosity
model.fit(X_train, y_train, epochs=1, verbose=0)

print("Model training completed!")

# Generate a random filename for the saved model
random_name = 'model_' + ''.join(random.choices(string.ascii_lowercase + string.digits, k=10)) + '.h5'

# Save the model
model.save(random_name)
print(f"Model saved as: {random_name}")

# Print model summary
print("\nModel Summary:")
model.summary()

# Test prediction
test_input = np.array([[5.0]], dtype=np.float32)
prediction = model.predict(test_input, verbose=0)
print(f"\nTest: Input=5.0, Predicted={prediction[0][0]:.2f} (should be close to 11.0)")

print("\nScript completed successfully!")