#!/usr/bin/env python3
"""
This script creates a SQLite table in a database file.
"""

import sqlite3
import os
import random
import string


def create_random_db_name():
    """Generate a random database name."""
    letters = string.ascii_lowercase
    random_string = ''.join(random.choice(letters) for i in range(10))
    return f"database_{random_string}.db"


def create_table():
    """Create a sample table in SQLite database."""
    # Generate a random database name
    db_name = create_random_db_name()
    
    # Connect to SQLite database (creates it if it doesn't exist)
    conn = sqlite3.connect(db_name)
    cursor = conn.cursor()
    
    # Create a sample table
    cursor.execute('''
        CREATE TABLE IF NOT EXISTS users (
            id INTEGER PRIMARY KEY AUTOINCREMENT,
            name TEXT NOT NULL,
            email TEXT UNIQUE NOT NULL,
            age INTEGER,
            created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
        )
    ''')
    
    # Insert some sample data
    sample_users = [
        ('John Doe', 'john@example.com', 30),
        ('Jane Smith', 'jane@example.com', 25),
        ('Bob Johnson', 'bob@example.com', 35)
    ]
    
    cursor.executemany('INSERT INTO users (name, email, age) VALUES (?, ?, ?)', sample_users)
    
    # Commit changes and close connection
    conn.commit()
    conn.close()
    
    print(f"Table 'users' created successfully in {db_name}")
    print(f"Sample data inserted into the table.")
    
    # Show the created table data
    conn = sqlite3.connect(db_name)
    cursor = conn.cursor()
    cursor.execute("SELECT * FROM users")
    rows = cursor.fetchall()
    
    print("\nData in the 'users' table:")
    for row in rows:
        print(row)
    
    conn.close()


if __name__ == "__main__":
    create_table()