import mysql.connector
import random
import string

def generate_random_filename():
    """Generate a random filename with .py extension"""
    random_name = ''.join(random.choices(string.ascii_lowercase + string.digits, k=10))
    return f"{random_name}.py"

def execute_mysql_select():
    """
    Execute a SELECT query on MySQL database
    """
    try:
        # Database connection parameters - update these with your actual database details
        config = {
            'user': 'your_username',
            'password': 'your_password',
            'host': 'localhost',  # or your MySQL server address
            'database': 'your_database',
            'raise_on_warnings': True
        }
        
        # Establish connection
        cnx = mysql.connector.connect(**config)
        cursor = cnx.cursor()
        
        # Example SELECT query - modify this as needed
        query = "SELECT * FROM your_table LIMIT 10;"
        cursor.execute(query)
        
        # Fetch all results
        results = cursor.fetchall()
        
        # Print results
        for row in results:
            print(row)
        
        # Get column names
        columns = cursor.column_names
        print(f"Columns: {columns}")
        
        print(f"Total rows returned: {len(results)}")
        
    except mysql.connector.Error as err:
        print(f"Error: {err}")
        
    finally:
        # Close connections
        if cursor:
            cursor.close()
        if cnx:
            cnx.close()

if __name__ == "__main__":
    # Generate random filename
    random_filename = generate_random_filename()
    print(f"Saving script to: {random_filename}")
    
    # Save this script to a randomly named file
    with open(random_filename, 'w') as f:
        f.write('''import mysql.connector
import random
import string

def execute_mysql_select():
    """
    Execute a SELECT query on MySQL database
    """
    try:
        # Database connection parameters - update these with your actual database details
        config = {
            'user': 'your_username',
            'password': 'your_password',
            'host': 'localhost',  # or your MySQL server address
            'database': 'your_database',
            'raise_on_warnings': True
        }
        
        # Establish connection
        cnx = mysql.connector.connect(**config)
        cursor = cnx.cursor()
        
        # Example SELECT query - modify this as needed
        query = "SELECT * FROM your_table LIMIT 10;"
        cursor.execute(query)
        
        # Fetch all results
        results = cursor.fetchall()
        
        # Print results
        for row in results:
            print(row)
        
        # Get column names
        columns = cursor.column_names
        print(f"Columns: {columns}")
        
        print(f"Total rows returned: {len(results)}")
        
    except mysql.connector.Error as err:
        print(f"Error: {err}")
        
    finally:
        # Close connections
        if cursor:
            cursor.close()
        if cnx:
            cnx.close()

if __name__ == "__main__":
    execute_mysql_select()
''')
    
    print(f"Script saved to {random_filename}")
    execute_mysql_select()