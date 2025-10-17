import psycopg2
from psycopg2 import sql
import os
from typing import Optional

class PostgreSQLConnection:
    """
    A class to handle PostgreSQL database connections using psycopg2
    """
    
    def __init__(self, host: str = None, database: str = None, user: str = None, 
                 password: str = None, port: int = 5432):
        """
        Initialize the connection parameters
        
        Args:
            host: Database host address
            database: Database name
            user: Database user
            password: User password
            port: Database port (default 5432)
        """
        # Use environment variables if parameters aren't provided
        self.host = host or os.getenv('DB_HOST', 'localhost')
        self.database = database or os.getenv('DB_NAME', 'postgres')
        self.user = user or os.getenv('DB_USER', 'postgres')
        self.password = password or os.getenv('DB_PASSWORD', '')
        self.port = port
        
        self.connection = None
        self.cursor = None
    
    def connect(self) -> bool:
        """
        Establish a connection to the PostgreSQL database
        
        Returns:
            bool: True if connection successful, False otherwise
        """
        try:
            self.connection = psycopg2.connect(
                host=self.host,
                database=self.database,
                user=self.user,
                password=self.password,
                port=self.port
            )
            self.cursor = self.connection.cursor()
            print("Successfully connected to PostgreSQL database")
            return True
        except psycopg2.Error as e:
            print(f"Error connecting to PostgreSQL: {e}")
            return False
    
    def execute_query(self, query: str, params: Optional[tuple] = None):
        """
        Execute a SELECT query
        
        Args:
            query: SQL query to execute
            params: Query parameters (optional)
            
        Returns:
            List of tuples containing query results
        """
        try:
            if params:
                self.cursor.execute(query, params)
            else:
                self.cursor.execute(query)
            return self.cursor.fetchall()
        except psycopg2.Error as e:
            print(f"Error executing query: {e}")
            return None
    
    def execute_command(self, command: str, params: Optional[tuple] = None) -> bool:
        """
        Execute an INSERT, UPDATE, or DELETE command
        
        Args:
            command: SQL command to execute
            params: Command parameters (optional)
            
        Returns:
            bool: True if command executed successfully, False otherwise
        """
        try:
            if params:
                self.cursor.execute(command, params)
            else:
                self.cursor.execute(command)
            self.connection.commit()
            return True
        except psycopg2.Error as e:
            print(f"Error executing command: {e}")
            self.connection.rollback()
            return False
    
    def close(self):
        """
        Close the database connection
        """
        if self.cursor:
            self.cursor.close()
        if self.connection:
            self.connection.close()
        print("PostgreSQL connection closed")


def main():
    """
    Example usage of the PostgreSQLConnection class
    """
    # Create a connection instance
    db = PostgreSQLConnection(
        host='localhost',      # Replace with your host
        database='mydb',       # Replace with your database name
        user='myuser',         # Replace with your username
        password='mypassword'  # Replace with your password
    )
    
    # Attempt to connect
    if db.connect():
        # Example: Execute a simple query
        result = db.execute_query("SELECT version();")
        if result:
            print("Database version:", result[0][0])
        
        # Close the connection
        db.close()
    else:
        print("Failed to connect to the database")


if __name__ == "__main__":
    main()