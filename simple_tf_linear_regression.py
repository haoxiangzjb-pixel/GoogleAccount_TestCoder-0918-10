import tensorflow as tf
import numpy as np
import uuid

# Generate a random filename
random_filename = f"linear_regression_{uuid.uuid4().hex[:8]}.py"

# Create a simple linear regression model
model = tf.keras.Sequential([
    tf.keras.layers.Input(shape=(1,)),
    tf.keras.layers.Dense(1)
])

# Compile the model
model.compile(optimizer='sgd', loss='mean_squared_error')

# Generate sample data
X = np.random.rand(100, 1).astype(np.float32)
y = 3 * X.flatten() + 2 + np.random.normal(0, 0.1, size=100).astype(np.float32)

# Train the model
print("Training the model...")
model.fit(X, y, epochs=10, verbose=0)

# Print model summary
print("Model Summary:")
model.summary()

# Save the model to the randomly named file as source code
model_script = '''import tensorflow as tf
import numpy as np

# Create a simple linear regression model
model = tf.keras.Sequential([
    tf.keras.layers.Input(shape=(1,)),
    tf.keras.layers.Dense(1)
])

# Compile the model
model.compile(optimizer='sgd', loss='mean_squared_error')

# Generate sample data
X = np.random.rand(100, 1).astype(np.float32)
y = 3 * X.flatten() + 2 + np.random.normal(0, 0.1, size=100).astype(np.float32)

# Train the model
print("Training the model...")
model.fit(X, y, epochs=10, verbose=0)

# Print model summary
print("Model Summary:")
model.summary()

print("Linear regression model created and trained successfully!")
'''

# Write the model script to the randomly named file
with open(random_filename, 'w') as f:
    f.write(model_script)

print(f"TensorFlow linear regression script saved to: {random_filename}")
print("Model training completed!")