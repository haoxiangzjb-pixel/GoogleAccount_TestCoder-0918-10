import tensorflow as tf
import numpy as np
import random
import string
import os

print("Creating a simple linear regression model with TensorFlow...")

# Disable threading to avoid pthread issues
os.environ['TF_NUM_INTEROP_THREADS'] = '1'
os.environ['TF_NUM_INTRAOP_THREADS'] = '1'

# Generate a minimal dataset
X_train = np.array([[1.0], [2.0], [3.0], [4.0]], dtype=np.float32)
y_train = np.array([[3.0], [5.0], [7.0], [9.0]], dtype=np.float32)  # y = 2x + 1

# Create a simple model
model = tf.keras.Sequential([
    tf.keras.layers.Dense(1, input_shape=(1,))
])

# Compile with a simple optimizer
model.compile(optimizer=tf.keras.optimizers.SGD(learning_rate=0.01), 
              loss='mean_squared_error')

print("Training the model with minimal settings...")
# Train with minimal configuration
model.fit(X_train, y_train, epochs=1, verbose=0, batch_size=4)

print("Model training completed!")

# Generate a random filename for the saved model
random_name = 'model_' + ''.join(random.choices(string.ascii_lowercase + string.digits, k=12)) + '.h5'

# Save the model
model.save(random_name)
print(f"Model saved as: {random_name}")

# Verify the file was created
import os
if os.path.exists(random_name):
    print(f"File {random_name} exists and was created successfully!")
else:
    print(f"Error: File {random_name} was not created.")

print("\nScript completed successfully!")