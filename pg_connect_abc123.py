#!/usr/bin/env python3
"""
PostgreSQL connection script using psycopg2
This script demonstrates how to connect to a PostgreSQL database using psycopg2
"""

import psycopg2
from psycopg2 import sql
import os


def connect_to_postgres(host, database, user, password, port=5432):
    """
    Connect to PostgreSQL database
    
    Args:
        host (str): Database host
        database (str): Database name
        user (str): Username
        password (str): Password
        port (int): Port number (default 5432)
    
    Returns:
        connection: psycopg2 connection object
    """
    try:
        # Establish connection
        connection = psycopg2.connect(
            host=host,
            database=database,
            user=user,
            password=password,
            port=port
        )
        
        print("Successfully connected to PostgreSQL database!")
        return connection
        
    except psycopg2.Error as e:
        print(f"Error connecting to PostgreSQL: {e}")
        return None


def execute_query(connection, query):
    """
    Execute a SQL query
    
    Args:
        connection: psycopg2 connection object
        query (str): SQL query to execute
    
    Returns:
        results: Query results or None if error
    """
    try:
        cursor = connection.cursor()
        cursor.execute(query)
        
        if query.strip().upper().startswith("SELECT"):
            results = cursor.fetchall()
            return results
        else:
            # For non-SELECT queries
            connection.commit()
            print("Query executed successfully!")
            return None
            
    except psycopg2.Error as e:
        print(f"Error executing query: {e}")
        connection.rollback()
        return None
    finally:
        if cursor:
            cursor.close()


def main():
    """
    Main function to demonstrate PostgreSQL connection
    """
    # You can set these as environment variables for security
    db_host = os.getenv("DB_HOST", "localhost")
    db_name = os.getenv("DB_NAME", "postgres")
    db_user = os.getenv("DB_USER", "postgres")
    db_password = os.getenv("DB_PASSWORD", "password")  # In production, use secure methods
    db_port = int(os.getenv("DB_PORT", 5432))
    
    # Connect to PostgreSQL
    conn = connect_to_postgres(db_host, db_name, db_user, db_password, db_port)
    
    if conn:
        try:
            # Example: Get PostgreSQL version
            version_query = "SELECT version();"
            result = execute_query(conn, version_query)
            if result:
                print(f"PostgreSQL version: {result[0][0]}")
                
            # Example: List all tables
            tables_query = "SELECT table_name FROM information_schema.tables WHERE table_schema = 'public';"
            tables = execute_query(conn, tables_query)
            if tables:
                print("Tables in database:")
                for table in tables:
                    print(f" - {table[0]}")
                    
        except Exception as e:
            print(f"An error occurred: {e}")
        finally:
            # Close the connection
            conn.close()
            print("PostgreSQL connection closed.")


if __name__ == "__main__":
    main()