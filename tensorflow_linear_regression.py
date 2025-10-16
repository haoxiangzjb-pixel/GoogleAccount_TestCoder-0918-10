import tensorflow as tf
import numpy as np
import random
import string

def create_linear_regression_model():
    """
    Creates a simple linear regression model using TensorFlow
    """
    # Generate sample data
    # y = 2x + 1 + noise
    np.random.seed(42)
    X = np.random.randn(1000, 1).astype(np.float32)
    y = 2 * X + 1 + 0.1 * np.random.randn(1000, 1).astype(np.float32)
    
    # Create the model
    model = tf.keras.Sequential([
        tf.keras.layers.Dense(units=1, input_shape=(1,))
    ])
    
    # Compile the model
    model.compile(
        optimizer='sgd',
        loss='mean_squared_error',
        metrics=['mae']
    )
    
    # Train the model
    print("Training the model...")
    history = model.fit(X, y, epochs=100, verbose=0)
    
    # Print final loss
    final_loss = history.history['loss'][-1]
    print(f"Final loss: {final_loss:.4f}")
    
    # Test the model
    test_x = np.array([[0.5], [1.0], [-0.5]], dtype=np.float32)
    predictions = model.predict(test_x)
    print(f"Test predictions: {predictions.flatten()}")
    print(f"Expected values: {2 * test_x.flatten() + 1}")  # y = 2x + 1
    
    return model

if __name__ == "__main__":
    # Generate a random suffix for the filename
    random_suffix = ''.join(random.choices(string.ascii_lowercase, k=8))
    filename = f"linear_model_{random_suffix}.py"
    
    # Create the model
    model = create_linear_regression_model()
    
    # Save the model in SavedModel format
    model_dir = f"linear_model_{random_suffix}"
    model.save(model_dir)
    print(f"Model saved as TensorFlow SavedModel format in directory: {model_dir}")
    
    # Define the content for the randomly named script file
    script_content = '''import tensorflow as tf
import numpy as np

# Simple linear regression example
# Generate data: y = 2x + 1 + noise
np.random.seed(42)
X = np.random.randn(100, 1).astype(np.float32)
y = 2 * X + 1 + 0.1 * np.random.randn(100, 1).astype(np.float32)

# Create a simple linear model
model = tf.keras.Sequential([
    tf.keras.layers.Dense(units=1, input_shape=(1,))
])

# Compile the model
model.compile(optimizer='sgd', loss='mean_squared_error')

# Train the model
print("Training the model...")
model.fit(X, y, epochs=50, verbose=0)

# Test the model
test_x = np.array([[0.5], [1.0], [-0.5]], dtype=np.float32)
predictions = model.predict(test_x)
print(f"Test predictions: {predictions.flatten()}")
print(f"Expected (approx): {2 * test_x.flatten() + 1}")

print("Linear regression model completed successfully!")
'''
    
    # Write the script to the random filename
    with open(filename, 'w') as f:
        f.write(script_content)
    
    print(f"TensorFlow linear regression script saved to: {filename}")