import pandas as pd
import random
import string

# Create a sample DataFrame
data = {
    'Name': ['Alice', 'Bob', 'Charlie', 'David', 'Eve'],
    'Age': [25, 30, 35, 40, 45],
    'City': ['New York', 'Los Angeles', 'Chicago', 'Houston', 'Phoenix']
}
df = pd.DataFrame(data)

# Filter the DataFrame (e.g., keep rows where Age > 30)
filtered_df = df[df['Age'] > 30]

# Generate a random filename
random_suffix = ''.join(random.choices(string.ascii_lowercase, k=8))
filename = f"output_{random_suffix}.py"

# Save the filtered DataFrame to a Python file as a variable definition
with open(filename, 'w') as f:
    f.write("import pandas as pd\n\n")
    f.write(f"# Filtered DataFrame saved from filter operation\n")
    f.write(f"filtered_data = {filtered_df.to_dict()}\n")
    f.write(f"filtered_df = pd.DataFrame(filtered_data)\n")

print(f"Filtered DataFrame saved to: {filename}")
print("\nFiltered DataFrame:")
print(filtered_df)
