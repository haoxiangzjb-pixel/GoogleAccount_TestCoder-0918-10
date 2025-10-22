import pandas as pd
import random
import string

# Create a sample DataFrame
data = {
    'Name': ['Alice', 'Bob', 'Charlie', 'David', 'Eva', 'Frank', 'Grace', 'Henry'],
    'Age': [25, 32, 18, 47, 22, 38, 31, 29],
    'City': ['New York', 'London', 'Paris', 'Tokyo', 'Sydney', 'Berlin', 'Madrid', 'Rome'],
    'Salary': [50000, 65000, 35000, 80000, 45000, 70000, 55000, 60000]
}

df = pd.DataFrame(data)

print("Original DataFrame:")
print(df)
print()

# Filter the DataFrame - let's filter for people older than 25
filtered_df = df[df['Age'] > 25]

print("Filtered DataFrame (Age > 25):")
print(filtered_df)
print()

# Generate a random filename
random_filename = ''.join(random.choices(string.ascii_lowercase + string.digits, k=10)) + '.py'

# Create content for the new file
file_content = f'''# This file was generated with filtered data
# Random filename: {random_filename}

import pandas as pd

# Filtered data
data = {filtered_df.to_dict(orient='records')}

# Create DataFrame from filtered data
df = pd.DataFrame(data)

print("Filtered DataFrame loaded from generated file:")
print(df)
'''

# Write the content to the randomly named file
with open(random_filename, 'w') as f:
    f.write(file_content)

print(f"Filtered DataFrame saved to randomly named file: {random_filename}")