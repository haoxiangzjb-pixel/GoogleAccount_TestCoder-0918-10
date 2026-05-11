import sqlite3
import random
import string

# Generate a random filename
random_name = ''.join(random.choices(string.ascii_lowercase + string.digits, k=10))
filename = f"{random_name}.py"

# Content of the script that creates a SQLite table
script_content = '''import sqlite3

# Connect to database (creates it if it doesn't exist)
conn = sqlite3.connect('my_database.db')
cursor = conn.cursor()

# Create a table
cursor.execute("""
    CREATE TABLE IF NOT EXISTS employees (
        id INTEGER PRIMARY KEY AUTOINCREMENT,
        name TEXT NOT NULL,
        position TEXT,
        salary REAL,
        hire_date DATE
    )
""")

# Commit and close
conn.commit()
conn.close()

print("Table 'employees' created successfully!")
'''

# Write the script to the randomly named file
with open(filename, 'w') as f:
    f.write(script_content)

print(f"Created script: {filename}")
