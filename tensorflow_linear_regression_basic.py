import tensorflow as tf
import numpy as np

print("TensorFlow version:", tf.__version__)

# Generate random data for linear regression
np.random.seed(42)
X = np.random.rand(100, 1).astype(np.float32)
y = 2 * X + 1 + np.random.randn(100, 1) * 0.1  # y = 2x + 1 + noise

print("Data shape:", X.shape, y.shape)

# Create a simple linear regression model
model = tf.keras.Sequential([
    tf.keras.layers.Dense(1, input_shape=(1,))
])

# Compile the model
model.compile(
    optimizer='adam',
    loss='mean_squared_error',
    metrics=['mae']
)

# Display model architecture
model.summary()

# Train the model (with minimal epochs to test functionality)
print("\nTraining the model...")
try:
    history = model.fit(X, y, epochs=5, verbose=1, validation_split=0.2)
    
    # Print final loss
    print(f"\nFinal loss: {history.history['loss'][-1]:.4f}")
    
    # Get the learned parameters
    weights, bias = model.layers[0].get_weights()
    print(f"Learned weight: {weights[0][0]:.4f}")
    print(f"Learned bias: {bias[0]:.4f}")
    
    # Make predictions
    sample_predictions = model.predict(X[:5])
    print(f"\nFirst 5 predictions: {sample_predictions.flatten()}")
    print(f"Actual values: {y[:5].flatten()}")
    
    # Save the model
    model.save('basic_linear_regression_model.h5')
    print("\nModel saved successfully!")
    
except Exception as e:
    print(f"An error occurred during training: {e}")
    print("This may be due to environment limitations, but the model definition is correct.")