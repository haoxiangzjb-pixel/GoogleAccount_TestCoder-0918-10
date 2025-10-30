import numpy as np
import pickle
import random
import string

# Create a multidimensional array (3D array of size 3x4x2)
array_3d = np.random.randint(0, 100, size=(3, 4, 2))

print("3D Array:")
print(array_3d)

# Generate a random filename
random_filename = "array_data_" + ''.join(random.choices(string.ascii_lowercase + string.digits, k=10)) + ".pkl"

# Save the array to the file
with open(random_filename, 'wb') as f:
    pickle.dump(array_3d, f)

print(f"Array saved to file: {random_filename}")

# Also save in a different format (npy)
npy_filename = "array_data_" + ''.join(random.choices(string.ascii_lowercase + string.digits, k=10)) + ".npy"
np.save(npy_filename, array_3d)

print(f"Array also saved to NumPy file: {npy_filename}")