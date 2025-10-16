import pandas as pd
import random
import string
import os

# Create a sample DataFrame
data = {
    'Name': ['Alice', 'Bob', 'Charlie', 'Diana', 'Eve', 'Frank'],
    'Age': [25, 30, 35, 28, 32, 27],
    'City': ['New York', 'London', 'Paris', 'Tokyo', 'Sydney', 'Berlin'],
    'Salary': [50000, 60000, 70000, 55000, 65000, 58000]
}

df = pd.DataFrame(data)

print("Original DataFrame:")
print(df)
print()

# Filter the DataFrame (e.g., people older than 28)
filtered_df = df[df['Age'] > 28]

print("Filtered DataFrame (Age > 28):")
print(filtered_df)
print()

# Generate a random filename for the Python script
random_filename = 'filtered_data_' + ''.join(random.choices(string.ascii_lowercase + string.digits, k=8)) + '.py'

# Create the content for the new Python script
script_content = f'''import pandas as pd

# This script was generated with random name: {random_filename}

# Filtered DataFrame saved as a variable
filtered_data = {filtered_df.to_dict()}

# Convert back to DataFrame
df_filtered = pd.DataFrame(filtered_data)

print("Filtered DataFrame loaded from generated script:")
print(df_filtered)
'''

# Write the script content to the randomly named file
with open(random_filename, 'w') as f:
    f.write(script_content)

print(f"Filtered DataFrame has been saved to '{random_filename}'")

# List the current directory to show the new file
print("\\nCurrent directory contents:")
for file in os.listdir('.'):
    if file.endswith('.py'):
        print(f"  - {file}")