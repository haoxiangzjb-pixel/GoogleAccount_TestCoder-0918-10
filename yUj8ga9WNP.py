# Filtered DataFrame saved to this file

import pandas as pd

# Filtered DataFrame:
filtered_data = {'Name': {1: 'Bob', 2: 'Charlie', 5: 'Frank', 6: 'Grace', 7: 'Henry'}, 'Age': {1: 30, 2: 35, 5: 32, 6: 29, 7: 31}, 'City': {1: 'London', 2: 'Paris', 5: 'Sydney', 6: 'Toronto', 7: 'Madrid'}, 'Salary': {1: 60000, 2: 70000, 5: 65000, 6: 58000, 7: 62000}}

# Convert back to DataFrame:
df = pd.DataFrame(filtered_data)
print('Filtered DataFrame:')
print(df)
