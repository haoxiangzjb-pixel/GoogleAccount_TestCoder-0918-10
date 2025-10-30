#!/usr/bin/env python3
"""
Python script to connect to PostgreSQL using psycopg2
"""

import psycopg2
from psycopg2 import sql
import os


def connect_to_postgresql():
    """
    Connect to PostgreSQL database using psycopg2
    """
    # Database connection parameters
    # These can be set via environment variables or hardcoded (not recommended for production)
    db_params = {
        'host': os.getenv('DB_HOST', 'localhost'),
        'database': os.getenv('DB_NAME', 'postgres'),
        'user': os.getenv('DB_USER', 'postgres'),
        'password': os.getenv('DB_PASSWORD', 'password'),
        'port': os.getenv('DB_PORT', '5432')
    }
    
    connection = None
    cursor = None
    
    try:
        print("Attempting to connect to PostgreSQL database...")
        
        # Establish connection
        connection = psycopg2.connect(**db_params)
        print("Connected to PostgreSQL successfully!")
        
        # Create a cursor object
        cursor = connection.cursor()
        
        # Execute a simple query to test the connection
        cursor.execute("SELECT version();")
        db_version = cursor.fetchone()
        print(f"PostgreSQL database version: {db_version[0]}")
        
        # List all tables in the current database
        cursor.execute("SELECT table_name FROM information_schema.tables WHERE table_schema = 'public';")
        tables = cursor.fetchall()
        if tables:
            print("Tables in the database:")
            for table in tables:
                print(f"  - {table[0]}")
        else:
            print("No tables found in the database.")
        
        return connection
        
    except psycopg2.Error as error:
        print(f"Error connecting to PostgreSQL: {error}")
        return None
        
    except Exception as e:
        print(f"An unexpected error occurred: {e}")
        return None


def close_connection(connection):
    """
    Close the database connection
    """
    if connection:
        connection.close()
        print("PostgreSQL connection closed.")


def main():
    """
    Main function to demonstrate PostgreSQL connection
    """
    print("Starting PostgreSQL connection test...")
    
    # Connect to PostgreSQL
    conn = connect_to_postgresql()
    
    if conn:
        print("Connection established successfully!")
        # Perform any additional database operations here
        
        # Close the connection
        close_connection(conn)
    else:
        print("Failed to establish connection.")


if __name__ == "__main__":
    main()