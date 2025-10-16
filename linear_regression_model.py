import tensorflow as tf
import numpy as np
import os
from datetime import datetime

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
    # Set random seed for filename generation
    np.random.seed(int(datetime.now().timestamp()))
    
    # Generate a random filename
    random_suffix = ''.join([chr(np.random.randint(97, 123)) for _ in range(8)])
    filename = f"linear_model_{random_suffix}.py"
    
    # Create the model
    model = create_linear_regression_model()
    
    # Save the model in SavedModel format
    model_dir = f"linear_model_{random_suffix}"
    model.save(model_dir)
    print(f"Model saved as TensorFlow SavedModel format in directory: {model_dir}")
    
    # Print the script that was generated
    script_content = '''import tensorflow as tf
import numpy as np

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
    model = create_linear_regression_model()
'''
    
    # Write the script to the random filename
    with open(filename, 'w') as f:
        f.write(script_content)
    
    print(f"TensorFlow linear regression script saved to: {filename}")