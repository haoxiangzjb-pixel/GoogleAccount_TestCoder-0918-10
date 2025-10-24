import tensorflow as tf
import numpy as np

# Create a minimal linear regression model
model = tf.keras.Sequential([tf.keras.layers.Dense(1, input_shape=(1,))])
model.compile(optimizer='adam', loss='mean_squared_error')

# Print model info
print("TensorFlow version:", tf.__version__)
print("Model created with", len(model.layers), "layer(s)")
print("Linear regression model script completed successfully!")