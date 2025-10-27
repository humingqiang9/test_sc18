#!/usr/bin/env python3
"""
PostgreSQL Connection Script using psycopg2
This script demonstrates how to connect to a PostgreSQL database using psycopg2.
"""

import psycopg2
from psycopg2 import sql
import sys


def connect_to_postgresql(host, database, user, password, port=5432):
    """
    Connect to PostgreSQL database
    
    Args:
        host (str): PostgreSQL server host
        database (str): Database name
        user (str): Username
        password (str): Password
        port (int): Port number (default 5432)
    
    Returns:
        connection: PostgreSQL connection object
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
        sys.exit(1)


def execute_sample_query(connection):
    """
    Execute a sample query to test the connection
    
    Args:
        connection: PostgreSQL connection object
    """
    try:
        cursor = connection.cursor()
        
        # Execute a simple query
        cursor.execute("SELECT version();")
        db_version = cursor.fetchone()
        print(f"PostgreSQL version: {db_version[0]}")
        
        # Close cursor
        cursor.close()
        
    except psycopg2.Error as e:
        print(f"Error executing query: {e}")


def main():
    # Database connection parameters
    # These should be modified according to your PostgreSQL setup
    DB_HOST = "localhost"      # Change this to your PostgreSQL host
    DB_NAME = "your_db_name"   # Change this to your database name
    DB_USER = "your_username"  # Change this to your username
    DB_PASS = "your_password"  # Change this to your password
    DB_PORT = 5432             # Default PostgreSQL port
    
    print("Attempting to connect to PostgreSQL...")
    
    # Connect to PostgreSQL
    conn = connect_to_postgresql(DB_HOST, DB_NAME, DB_USER, DB_PASS, DB_PORT)
    
    # Execute a sample query
    execute_sample_query(conn)
    
    # Close the connection
    conn.close()
    print("PostgreSQL connection closed.")


if __name__ == "__main__":
    main()