import pandas as pd

# Filtered DataFrame
data = [{'Name': 'Bob', 'Age': 30, 'City': 'London', 'Salary': 60000}, {'Name': 'Charlie', 'Age': 35, 'City': 'Paris', 'Salary': 70000}, {'Name': 'David', 'Age': 28, 'City': 'Tokyo', 'Salary': 55000}]
df = pd.DataFrame(data)

print("Filtered DataFrame:")
print(df)
print()
print("DataFrame Info:")
print(df.info())
