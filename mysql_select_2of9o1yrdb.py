import mysql.connector
from mysql.connector import Error

def execute_select_query():
    try:
        # Database connection parameters - update these with your actual database credentials
        connection = mysql.connector.connect(
            host='localhost',          # Replace with your MySQL host
            database='your_database',  # Replace with your database name
            user='your_username',      # Replace with your MySQL username
            password='your_password'   # Replace with your MySQL password
        )
        
        if connection.is_connected():
            print('Successfully connected to MySQL database')
            
            cursor = connection.cursor()
            
            # Example SELECT query - modify this query as needed
            select_query = "SELECT * FROM your_table LIMIT 10;"
            
            cursor.execute(select_query)
            
            # Fetch all records
            records = cursor.fetchall()
            
            print('Records from the database:')
            for row in records:
                print(row)
                
    except Error as e:
        print(f'Error while connecting to MySQL: {e}')
        
    finally:
        # Closing database connection
        if connection.is_connected():
            cursor.close()
            connection.close()
            print('MySQL connection is closed')

# Execute the function
if __name__ == '__main__':
    execute_select_query()
