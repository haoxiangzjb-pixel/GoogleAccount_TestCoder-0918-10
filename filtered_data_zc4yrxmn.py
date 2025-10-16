import pandas as pd

# This script was generated with random name: filtered_data_zc4yrxmn.py

# Filtered DataFrame saved as a variable
filtered_data = {'Name': {1: 'Bob', 2: 'Charlie', 4: 'Eve'}, 'Age': {1: 30, 2: 35, 4: 32}, 'City': {1: 'London', 2: 'Paris', 4: 'Sydney'}, 'Salary': {1: 60000, 2: 70000, 4: 65000}}

# Convert back to DataFrame
df_filtered = pd.DataFrame(filtered_data)

print("Filtered DataFrame loaded from generated script:")
print(df_filtered)
