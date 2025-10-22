import sqlite3
import random
import string

# Generate a random table name
def generate_random_table_name():
    # Ensure the table name starts with a letter to be valid in SQL
    first_char = random.choice(string.ascii_lowercase)
    remaining_chars = ''.join(random.choices(string.ascii_lowercase + string.digits, k=9))
    return first_char + remaining_chars

# Connect to SQLite database (creates a new one if it doesn't exist)
conn = sqlite3.connect('example.db')
cursor = conn.cursor()

# Generate a random table name
table_name = generate_random_table_name()

# Create a table with the random name
create_table_query = f'''
CREATE TABLE {table_name} (
    id INTEGER PRIMARY KEY,
    name TEXT NOT NULL,
    age INTEGER,
    email TEXT UNIQUE
);
'''

cursor.execute(create_table_query)

# Commit changes and close the connection
conn.commit()
conn.close()

print(f"Table '{table_name}' created successfully in 'example.db'")