import pandas as pd
import random
import string

def generate_random_filename():
    """Generate a random filename with .py extension."""
    random_name = ''.join(random.choices(string.ascii_lowercase + string.digits, k=10))
    return f"{random_name}.py"

def create_filter_script():
    """Create a script that filters a DataFrame and save it to a random .py file."""
    # Create sample DataFrame
    data = {
        'Name': ['Alice', 'Bob', 'Charlie', 'David', 'Eve'],
        'Age': [25, 30, 35, 28, 22],
        'City': ['New York', 'London', 'Paris', 'Tokyo', 'Sydney'],
        'Salary': [50000, 60000, 70000, 55000, 45000]
    }
    df = pd.DataFrame(data)
    
    # Filter the DataFrame (for example, people older than 25)
    filtered_df = df[df['Age'] > 25]
    
    # Generate random filename
    random_filename = generate_random_filename()
    
    # Create the content for the script that will contain the filtered DataFrame
    script_content = f'''import pandas as pd

# Filtered DataFrame
data = {filtered_df.to_dict('records')}
df = pd.DataFrame(data)

print("Filtered DataFrame:")
print(df)
print()
print("DataFrame Info:")
print(df.info())
'''
    
    # Write the script to the randomly named file
    with open(random_filename, 'w') as file:
        file.write(script_content)
    
    print(f"Script saved to {random_filename}")
    print("Original DataFrame:")
    print(df)
    print()
    print("Filtered DataFrame (Age > 25):")
    print(filtered_df)

if __name__ == "__main__":
    create_filter_script()