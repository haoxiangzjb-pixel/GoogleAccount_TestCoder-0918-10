import mysql.connector
from mysql.connector import Error
import random
import string

def generate_random_filename():
    """Generate a random filename with .py extension"""
    random_string = ''.join(random.choices(string.ascii_lowercase + string.digits, k=10))
    return f"mysql_query_{random_string}.py"

def execute_mysql_select():
    """
    Function to connect to MySQL and execute a SELECT query
    """
    try:
        # Connection configuration - update these with your MySQL server details
        connection = mysql.connector.connect(
            host='localhost',  # or your MySQL server host
            database='your_database',  # replace with your database name
            user='your_username',  # replace with your MySQL username
            password='your_password'  # replace with your MySQL password
        )
        
        if connection.is_connected():
            print("Successfully connected to MySQL database")
            
            cursor = connection.cursor()
            
            # Example SELECT query - replace this with your actual query
            select_query = "SELECT * FROM your_table LIMIT 10;"  # replace with your table
            cursor.execute(select_query)
            
            # Fetch all records
            records = cursor.fetchall()
            
            print(f"Total number of records: {cursor.rowcount}")
            print("Records:")
            for row in records:
                print(row)
                
    except Error as e:
        print(f"Error while connecting to MySQL: {e}")
        
    finally:
        # Close the connection
        if connection.is_connected():
            cursor.close()
            connection.close()
            print("MySQL connection is closed")

if __name__ == "__main__":
    execute_mysql_select()