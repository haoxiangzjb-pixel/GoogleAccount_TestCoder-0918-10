#!/usr/bin/env python3
"""
MySQL SELECT Query Script
This script connects to a MySQL database and executes a SELECT query.
"""

import mysql.connector
from mysql.connector import Error
import os


def connect_and_query():
    """
    Connects to MySQL database and executes a SELECT query
    """
    # Database connection parameters - these can be configured via environment variables
    db_config = {
        'host': os.getenv('DB_HOST', 'localhost'),
        'database': os.getenv('DB_NAME', 'your_database'),
        'user': os.getenv('DB_USER', 'your_username'),
        'password': os.getenv('DB_PASSWORD', 'your_password'),
        'port': int(os.getenv('DB_PORT', 3306))
    }
    
    connection = None
    cursor = None
    
    try:
        # Establish connection to MySQL
        connection = mysql.connector.connect(**db_config)
        
        if connection.is_connected():
            print(f"Successfully connected to MySQL database: {db_config['database']}")
            
            # Create cursor object
            cursor = connection.cursor()
            
            # Execute SELECT query - replace with your actual query
            select_query = "SELECT * FROM your_table LIMIT 10;"  # Modify this query as needed
            cursor.execute(select_query)
            
            # Fetch all records
            records = cursor.fetchall()
            
            # Get column names
            column_names = [desc[0] for desc in cursor.description]
            print(f"Column names: {column_names}")
            
            # Print the records
            print(f"Total number of records: {len(records)}")
            for row in records:
                print(row)
                
    except Error as e:
        print(f"Error while connecting to MySQL: {e}")
        
    finally:
        # Close connections
        if cursor:
            cursor.close()
        if connection and connection.is_connected():
            connection.close()
            print("MySQL connection is closed")


if __name__ == "__main__":
    connect_and_query()