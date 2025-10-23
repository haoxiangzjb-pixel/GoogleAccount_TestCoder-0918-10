import sqlite3
import os

# List all .db files in the workspace
db_files = [f for f in os.listdir('/workspace') if f.endswith('.db')]

if db_files:
    db_name = db_files[0]  # Get the first database file found
    print(f"Verifying data in database: {db_name}")
    
    # Connect to the database
    conn = sqlite3.connect(f'/workspace/{db_name}')
    cursor = conn.cursor()
    
    # Query the users table
    cursor.execute("SELECT * FROM users;")
    rows = cursor.fetchall()
    
    print("Data in 'users' table:")
    for row in rows:
        print(row)
    
    # Get table info
    cursor.execute("PRAGMA table_info(users);")
    table_info = cursor.fetchall()
    print("\nTable structure:")
    for column in table_info:
        print(f"  {column[1]} ({column[2]}) - {['NOT NULL', 'NULL'][bool(column[3])]}")
    
    conn.close()
    print(f"\nVerification completed for {db_name}")
else:
    print("No database files found in /workspace")