import psycopg2
from psycopg2 import sql
import random
import string

def connect_to_postgres():
    """
    Connect to PostgreSQL database using psycopg2
    """
    try:
        # Database connection parameters - these would need to be updated with actual values
        connection = psycopg2.connect(
            host="localhost",          # Database host
            database="your_database",  # Database name
            user="your_username",      # Database user
            password="your_password",  # Database password
            port="5432"               # Database port
        )
        
        cursor = connection.cursor()
        
        # Print PostgreSQL version
        cursor.execute("SELECT version();")
        db_version = cursor.fetchone()
        print("PostgreSQL database version:", db_version)
        
        # Example: Execute a simple query
        cursor.execute("SELECT current_database();")
        current_db = cursor.fetchone()
        print("Connected to database:", current_db[0])
        
        return connection, cursor
        
    except psycopg2.Error as error:
        print(f"Error while connecting to PostgreSQL: {error}")
        return None, None

def close_connection(connection, cursor):
    """
    Close the database connection and cursor
    """
    if cursor:
        cursor.close()
    if connection:
        connection.close()
        print("PostgreSQL connection is closed")

# Example usage
if __name__ == "__main__":
    conn, cur = connect_to_postgres()
    
    if conn and cur:
        print("Successfully connected to PostgreSQL!")
        # Perform database operations here
        
        # Close the connection
        close_connection(conn, cur)
    else:
        print("Failed to connect to PostgreSQL.")