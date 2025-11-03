import numpy as np
import pickle
import random
import string
from datetime import datetime

# Create a multidimensional array (3D array as an example)
array_3d = np.random.randint(0, 100, size=(3, 4, 2))

print("3D Array:")
print(array_3d)

# Create another multidimensional array (4D)
array_4d = np.random.rand(2, 3, 4, 2)
print(f"\n4D Array shape: {array_4d.shape}")

# Generate a random filename
random_string = ''.join(random.choices(string.ascii_letters + string.digits, k=10))
timestamp = datetime.now().strftime("%Y%m%d_%H%M%S")
random_filename = f"array_data_{random_string}_{timestamp}.pkl"

# Save the arrays using pickle
with open(random_filename, 'wb') as f:
    pickle.dump({'array_3d': array_3d, 'array_4d': array_4d}, f)

print(f"Arrays saved to: {random_filename}")

# Also save as .npz format which is more appropriate for numpy arrays
npz_filename = f"array_data_{random_string}_{timestamp}.npz"
np.savez(npz_filename, array_3d=array_3d, array_4d=array_4d)
print(f"Arrays also saved in .npz format to: {npz_filename}")