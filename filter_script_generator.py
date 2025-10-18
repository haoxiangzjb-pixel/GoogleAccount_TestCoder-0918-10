import pandas as pd
import random
import string

# Create a sample DataFrame
data = {
    'Name': ['Alice', 'Bob', 'Charlie', 'David', 'Eva', 'Frank', 'Grace', 'Henry'],
    'Age': [25, 32, 18, 47, 22, 38, 30, 55],
    'City': ['New York', 'London', 'Paris', 'Tokyo', 'Sydney', 'Berlin', 'Madrid', 'Rome'],
    'Salary': [50000, 65000, 45000, 80000, 52000, 70000, 58000, 90000]
}

df = pd.DataFrame(data)

# Filter the DataFrame - let's filter for people older than 30
filtered_df = df[df['Age'] > 30]

print("Original DataFrame:")
print(df)
print("\nFiltered DataFrame (Age > 30):")
print(filtered_df)

# Generate a random filename
random_filename = 'filtered_data_' + ''.join(random.choices(string.ascii_lowercase + string.digits, k=8)) + '.py'

# Create content for the new Python file
script_content = f'''# Generated DataFrame after filtering
import pandas as pd

# Filtered data
data = {filtered_df.to_dict('records')}

# Create DataFrame
filtered_df = pd.DataFrame(data)

print("Filtered DataFrame (Age > 30):")
print(filtered_df)
'''

# Write the content to the randomly named file
with open(random_filename, 'w') as file:
    file.write(script_content)

print(f"\nFiltered DataFrame saved to: {random_filename}")