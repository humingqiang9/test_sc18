import psycopg2
from psycopg2 import sql
import sys

def connect_to_postgresql():
    """
    Connect to PostgreSQL database using psycopg2
    """
    try:
        # Connection parameters - these would typically come from environment variables or config
        connection_params = {
            'host': 'localhost',      # Change to your host
            'database': 'your_db',    # Change to your database name
            'user': 'your_user',      # Change to your username
            'password': 'your_password',  # Change to your password
            'port': '5432'            # Default PostgreSQL port
        }
        
        # Establish the connection
        conn = psycopg2.connect(**connection_params)
        
        # Create a cursor object
        cursor = conn.cursor()
        
        # Test the connection with a simple query
        cursor.execute('SELECT version();')
        db_version = cursor.fetchone()
        print(f"Connected to PostgreSQL database!")
        print(f"PostgreSQL version: {db_version[0]}")
        
        # Close cursor and connection
        cursor.close()
        conn.close()
        
        return True
        
    except psycopg2.Error as error:
        print(f"Error while connecting to PostgreSQL: {error}")
        return False
    except Exception as e:
        print(f"An unexpected error occurred: {e}")
        return False

if __name__ == "__main__":
    success = connect_to_postgresql()
    if success:
        print("Successfully connected to PostgreSQL!")
    else:
        print("Failed to connect to PostgreSQL!")
        sys.exit(1)