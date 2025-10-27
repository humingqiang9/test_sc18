import mysql.connector
import random
import string

def generate_random_filename():
    """Generate a random filename with .py extension"""
    random_name = ''.join(random.choices(string.ascii_lowercase + string.digits, k=10))
    return f"{random_name}.py"

def execute_mysql_select():
    """
    Connect to MySQL and execute a SELECT query
    Note: You'll need to update the connection parameters with your MySQL server details
    """
    try:
        # Establish connection to MySQL
        connection = mysql.connector.connect(
            host='localhost',          # Replace with your MySQL host
            database='your_database',  # Replace with your database name
            user='your_username',      # Replace with your MySQL username
            password='your_password'   # Replace with your MySQL password
        )
        
        if connection.is_connected():
            cursor = connection.cursor()
            
            # Execute a SELECT query (example: select all from a table)
            query = "SELECT * FROM your_table LIMIT 10;"  # Replace with your actual table
            cursor.execute(query)
            
            # Fetch all records
            records = cursor.fetchall()
            
            print(f"Total number of records: {cursor.rowcount}")
            print("Records:")
            for row in records:
                print(row)
                
    except mysql.connector.Error as e:
        print(f"Error while connecting to MySQL: {e}")
        
    finally:
        # Close connections
        if connection.is_connected():
            cursor.close()
            connection.close()
            print("MySQL connection is closed")

def create_random_named_script():
    """Create a new Python script with random name containing MySQL SELECT functionality"""
    # Generate a random filename
    random_filename = generate_random_filename()
    
    # Content for the new script
    script_content = '''import mysql.connector

def execute_mysql_select():
    """
    Connect to MySQL and execute a SELECT query
    Note: You'll need to update the connection parameters with your MySQL server details
    """
    connection = None  # Initialize to None to avoid UnboundLocalError
    try:
        # Establish connection to MySQL
        connection = mysql.connector.connect(
            host='localhost',          # Replace with your MySQL host
            database='your_database',  # Replace with your database name
            user='your_username',      # Replace with your MySQL username
            password='your_password'   # Replace with your MySQL password
        )
        
        if connection.is_connected():
            cursor = connection.cursor()
            
            # Execute a SELECT query (example: select all from a table)
            query = "SELECT * FROM your_table LIMIT 10;"  # Replace with your actual table
            cursor.execute(query)
            
            # Fetch all records
            records = cursor.fetchall()
            
            print(f"Total number of records: {cursor.rowcount}")
            print("Records:")
            for row in records:
                print(row)
                
    except mysql.connector.Error as e:
        print(f"Error while connecting to MySQL: {e}")
        
    finally:
        # Close connections
        if connection and connection.is_connected():
            cursor.close()
            connection.close()
            print("MySQL connection is closed")

if __name__ == "__main__":
    execute_mysql_select()
'''
    
    # Write the content to the randomly named file
    with open(random_filename, 'w') as file:
        file.write(script_content)
    
    print(f"Created new script with random name: {random_filename}")
    return random_filename

if __name__ == "__main__":
    # Create the randomly named script file
    created_file = create_random_named_script()
    
    # Execute the MySQL SELECT query from the main script
    execute_mysql_select()