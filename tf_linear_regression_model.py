import tensorflow as tf
import numpy as np
import os

# Generate random filename
import uuid
random_filename = f"linear_regression_model_{uuid.uuid4().hex[:8]}.py"

# Define the linear regression model
def create_linear_regression_model():
    # Create a simple model: y = wx + b
    model = tf.keras.Sequential([
        tf.keras.layers.Input(shape=(1,)),
        tf.keras.layers.Dense(1)
    ])
    
    # Compile the model
    model.compile(
        optimizer='adam',
        loss='mean_squared_error',
        metrics=['mae']
    )
    
    return model

# Generate sample data
X_train = np.random.rand(100, 1).astype(np.float32)
y_train = 2 * X_train.flatten() + 1 + np.random.normal(0, 0.1, size=100).astype(np.float32)

# Create and train the model
model = create_linear_regression_model()
print("Training the linear regression model...")
history = model.fit(X_train, y_train, epochs=50, verbose=0)

# Print model summary
print("\nModel Summary:")
model.summary()

# Print final loss
print(f"\nFinal training loss: {history.history['loss'][-1]:.4f}")

# Save the model weights for demonstration
model.save_weights('linear_regression_weights.h5', save_format='h5')

print(f"\nModel training completed and weights saved to 'linear_regression_weights.h5'")

# Save the script to a randomly named file
script_content = '''import tensorflow as tf
import numpy as np

# Define the linear regression model
def create_linear_regression_model():
    # Create a simple model: y = wx + b
    model = tf.keras.Sequential([
        tf.keras.layers.Input(shape=(1,)),
        tf.keras.layers.Dense(1)
    ])
    
    # Compile the model
    model.compile(
        optimizer=''adam'',
        loss=''mean_squared_error'',
        metrics=[''mae'']
    )
    
    return model

# Generate sample data
X_train = np.random.rand(100, 1).astype(np.float32)
y_train = 2 * X_train.flatten() + 1 + np.random.normal(0, 0.1, size=100).astype(np.float32)

# Create and train the model
model = create_linear_regression_model()
print("Training the linear regression model...")
history = model.fit(X_train, y_train, epochs=50, verbose=0)

# Print model summary
print("\\nModel Summary:")
model.summary()

# Print final loss
print(f"\\nFinal training loss: {history.history[''loss''][-1]:.4f}")

# Save the model weights for demonstration
model.save_weights(''linear_regression_weights.h5'', save_format=''h5'')

print(f"\\nModel training completed and weights saved to ''linear_regression_weights.h5''")
'''

with open(random_filename, 'w') as f:
    f.write(script_content)

print(f"TensorFlow linear regression script saved to: {random_filename}")