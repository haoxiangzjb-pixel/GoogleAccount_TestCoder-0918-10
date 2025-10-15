import tensorflow as tf
from tensorflow import keras
from tensorflow.keras import layers
import uuid

# Define the model
model = keras.Sequential([
    layers.Dense(1, input_shape=(1,), activation='linear')  # Example: single output, linear activation
])

# Generate a random filename
random_filename = f"model_{uuid.uuid4().hex}.py"

# Save the model definition to the randomly named file
with open(random_filename, 'w') as f:
    f.write('# Generated Keras Model\n')
    f.write('import tensorflow as tf\n')
    f.write('from tensorflow import keras\n')
    f.write('from tensorflow.keras import layers\n\n')
    f.write('model = keras.Sequential([\n')
    f.write("    layers.Dense(1, input_shape=(1,), activation='linear')\n")
    f.write('])\n')

print(f"Model saved to {random_filename}")