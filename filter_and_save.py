import pandas as pd
import random
import string
import os

# Create a sample DataFrame
data = {
    'Name': ['Alice', 'Bob', 'Charlie', 'David', 'Eve'],
    'Age': [25, 30, 35, 40, 28],
    'City': ['New York', 'London', 'Paris', 'Tokyo', 'Berlin']
}
df = pd.DataFrame(data)

# Filter the DataFrame (e.g., keep rows where Age > 30)
filtered_df = df[df['Age'] > 30]

# Generate a random filename
random_suffix = ''.join(random.choices(string.ascii_lowercase + string.digits, k=10))
filename = f"output_{random_suffix}.py"

# Save the filtered DataFrame to a .py file as a Python expression
with open(filename, 'w') as f:
    f.write("import pandas as pd\n\n")
    f.write("# Filtered DataFrame\n")
    f.write(f"filtered_df = {filtered_df.to_dict()}\n")
    f.write("filtered_df = pd.DataFrame(filtered_df)\n")

print(f"Filtered DataFrame saved to {filename}")
print("\nFiltered Data:")
print(filtered_df)
