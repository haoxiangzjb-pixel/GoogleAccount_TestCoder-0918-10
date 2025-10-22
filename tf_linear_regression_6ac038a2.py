import tensorflow as tf
import numpy as np

# Create a simple linear regression model
model = tf.keras.Sequential([
    tf.keras.layers.Input(shape=(1,)),
    tf.keras.layers.Dense(1)
])

# Compile the model
model.compile(optimizer='adam', loss='mean_squared_error', metrics=['mae'])

# Generate sample data
X = np.random.rand(100, 1).astype(np.float32)
y = 2 * X.flatten() + 1 + np.random.normal(0, 0.1, size=100).astype(np.float32)

# Train the model
print("Training the linear regression model...")
model.fit(X, y, epochs=50, verbose=0)

# Print model summary
print("\nModel Summary:")
model.summary()

# Print final loss
print(f"\nFinal training loss: {model.evaluate(X, y, verbose=0):.4f}")

print("\nLinear regression model created and trained successfully!")
