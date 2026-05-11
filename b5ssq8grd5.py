import sqlite3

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
