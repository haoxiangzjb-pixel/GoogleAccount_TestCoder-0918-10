import psycopg2
from psycopg2 import sql
import random
import string

def connect_to_postgres():
    """
    Connect to PostgreSQL database using psycopg2
    """
    try:
        # Database connection parameters
        connection = psycopg2.connect(
            host="localhost",          # Replace with your host
            database="your_database",  # Replace with your database name
            user="your_username",      # Replace with your username
            password="your_password"   # Replace with your password
        )
        
        print("Successfully connected to PostgreSQL database!")
        
        # Create a cursor object
        cursor = connection.cursor()
        
        # Execute a simple query to test the connection
        cursor.execute("SELECT version();")
        db_version = cursor.fetchone()
        print(f"PostgreSQL database version: {db_version[0]}")
        
        # Close the cursor and connection
        cursor.close()
        connection.close()
        
        return True
        
    except psycopg2.Error as e:
        print(f"Error connecting to PostgreSQL: {e}")
        return False

def generate_random_filename():
    """
    Generate a random filename with .py extension
    """
    random_string = ''.join(random.choices(string.ascii_lowercase + string.digits, k=8))
    return f"postgres_conn_{random_string}.py"

if __name__ == "__main__":
    # Generate a random filename
    random_filename = generate_random_filename()
    print(f"Saving script with random name: {random_filename}")
    
    # Save this script with the random name
    with open(__file__, 'r') as original_file:
        script_content = original_file.read()
    
    with open(f"/workspace/{random_filename}", 'w') as new_file:
        new_file.write(script_content)
    
    print(f"Script saved as: /workspace/{random_filename}")
    
    # Connect to PostgreSQL
    connect_to_postgres()