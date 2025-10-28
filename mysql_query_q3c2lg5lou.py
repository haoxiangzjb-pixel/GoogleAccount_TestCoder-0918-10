import mysql.connector
import random
import string

def execute_select_query():
    """
    Connects to MySQL and executes a SELECT query
    """
    connection = None  # Initialize to None to avoid UnboundLocalError
    try:
        # Database connection parameters - these would need to be configured based on your setup
        config = {
            'user': 'your_username',
            'password': 'your_password',
            'host': 'localhost',  # or your MySQL server host
            'database': 'your_database',
            'raise_on_warnings': True
        }
        
        # Connect to MySQL
        connection = mysql.connector.connect(**config)
        
        if connection.is_connected():
            cursor = connection.cursor()
            
            # Execute a SELECT query (example - replace with your actual table/query)
            query = "SELECT * FROM your_table LIMIT 10;"  # Modify this query as needed
            cursor.execute(query)
            
            # Fetch results
            records = cursor.fetchall()
            
            print(f"Number of records: {cursor.rowcount}")
            for row in records:
                print(row)
                
    except mysql.connector.Error as err:
        print(f"Error connecting to MySQL: {err}")
        
    finally:
        # Close connections
        if connection and connection.is_connected():
            cursor.close()
            connection.close()
            print("MySQL connection is closed")

# Generate a random filename
def generate_random_filename():
    random_string = ''.join(random.choices(string.ascii_lowercase + string.digits, k=10))
    return f"mysql_query_{random_string}.py"

if __name__ == "__main__":
    execute_select_query()
    
    # Generate a random filename and save this script with that name
    import os
    import shutil
    
    random_filename = generate_random_filename()
    current_file = __file__
    
    # Copy the script to the new random filename
    new_path = os.path.join(os.path.dirname(current_file), random_filename)
    shutil.copy2(current_file, new_path)
    
    print(f"Script copied to: {new_path}")