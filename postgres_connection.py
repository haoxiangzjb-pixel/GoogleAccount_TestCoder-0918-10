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
        # These should be updated according to your PostgreSQL setup
        connection = psycopg2.connect(
            host="localhost",          # Host address
            database="your_database",  # Database name
            user="your_username",      # Username
            password="your_password",  # Password
            port="5432"               # Port number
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
    random_string = ''.join(random.choices(string.ascii_lowercase + string.digits, k=10))
    return f"postgres_conn_{random_string}.py"

def save_to_random_file():
    """
    Save the PostgreSQL connection code to a randomly named .py file
    """
    # The PostgreSQL connection code as a string
    code_content = '''import psycopg2
from psycopg2 import sql

def connect_to_postgres():
    """
    Connect to PostgreSQL database using psycopg2
    """
    try:
        # Database connection parameters
        # These should be updated according to your PostgreSQL setup
        connection = psycopg2.connect(
            host="localhost",          # Host address
            database="your_database",  # Database name
            user="your_username",      # Username
            password="your_password",  # Password
            port="5432"               # Port number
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

if __name__ == "__main__":
    success = connect_to_postgres()
    if success:
        print("Connection successful!")
    else:
        print("Connection failed!")
'''
    
    # Generate a random filename
    random_filename = generate_random_filename()
    
    # Write the code to the randomly named file
    with open(random_filename, 'w') as file:
        file.write(code_content)
    
    print(f"PostgreSQL connection script saved to: {random_filename}")
    return random_filename

if __name__ == "__main__":
    success = connect_to_postgres()
    if success:
        print("Connection successful!")
    else:
        print("Connection failed!")
    
    # Save the script to a randomly named file
    random_file = save_to_random_file()
    print(f"Random filename generated: {random_file}")