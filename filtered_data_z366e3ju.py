# Generated DataFrame after filtering
import pandas as pd

# Filtered data
data = [{'Name': 'Bob', 'Age': 32, 'City': 'London', 'Salary': 65000}, {'Name': 'David', 'Age': 47, 'City': 'Tokyo', 'Salary': 80000}, {'Name': 'Frank', 'Age': 38, 'City': 'Berlin', 'Salary': 70000}, {'Name': 'Henry', 'Age': 55, 'City': 'Rome', 'Salary': 90000}]

# Create DataFrame
filtered_df = pd.DataFrame(data)

print("Filtered DataFrame (Age > 30):")
print(filtered_df)
