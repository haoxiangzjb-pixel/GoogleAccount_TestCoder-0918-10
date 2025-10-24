import tensorflow as tf
import numpy as np

# Limit threading to avoid issues in constrained environments
tf.config.threading.set_inter_op_parallelism_threads(1)
tf.config.threading.set_intra_op_parallelism_threads(1)

# Set random seed for reproducibility
np.random.seed(42)
tf.random.set_seed(42)

# Generate synthetic data for linear regression: y = 3*x + 2
X = np.random.randn(100, 1).astype(np.float32)
y = 3 * X + 2 + 0.1 * np.random.randn(100, 1).astype(np.float32)

# Create a simple linear regression model
model = tf.keras.Sequential([
    tf.keras.layers.Dense(1, input_shape=(1,), name='linear_layer')
])

# Compile the model
model.compile(
    optimizer='adam',
    loss='mean_squared_error',
    metrics=['mae']
)

print("TensorFlow Linear Regression Model")
print("==================================")
print(f"TensorFlow version: {tf.__version__}")
print(f"Model has {len(model.layers)} layer(s)")

# Display initial weights
initial_weights, initial_bias = model.layers[0].get_weights()
print(f"Initial weight: {initial_weights[0][0]:.3f}, Initial bias: {initial_bias[0]:.3f}")

# Train the model
print("\nTraining the model...")
history = model.fit(X, y, epochs=50, verbose=0, validation_split=0.2)

# Get final weights
final_weights, final_bias = model.layers[0].get_weights()
print(f"Final weight: {final_weights[0][0]:.3f}, Final bias: {final_bias[0]:.3f}")

# Evaluate the model
loss, mae = model.evaluate(X, y, verbose=0)
print(f"Final loss: {loss:.4f}, Mean Absolute Error: {mae:.4f}")

# Make a prediction
test_input = np.array([[1.5]], dtype=np.float32)
predicted = model.predict(test_input, verbose=0)
expected = 3 * 1.5 + 2  # True value
print(f"\nTest prediction for input {test_input[0][0]}:")
print(f"Predicted: {predicted[0][0]:.3f}, Expected: {expected:.3f}")

print("\nLinear regression model completed successfully!")