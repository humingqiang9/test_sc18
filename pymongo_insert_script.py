#!/usr/bin/env python3
"""
PyMongo script to insert a document into a MongoDB collection
"""

from pymongo import MongoClient
import random
import string

def generate_random_filename():
    """Generate a random filename with .py extension"""
    random_name = ''.join(random.choices(string.ascii_lowercase + string.digits, k=10))
    return f"{random_name}.py"

def insert_document():
    """Connect to MongoDB and insert a sample document"""
    try:
        # Connect to MongoDB (assumes MongoDB is running locally)
        client = MongoClient('mongodb://localhost:27017/', serverSelectionTimeoutMS=5000)
        
        # Create/use a database
        db = client['sample_database']
        
        # Create/use a collection
        collection = db['sample_collection']
        
        # Sample document to insert
        sample_document = {
            'name': 'John Doe',
            'email': 'john.doe@example.com',
            'age': 30,
            'city': 'New York',
            'timestamp': '2023-01-01T00:00:00Z'
        }
        
        # Insert the document
        result = collection.insert_one(sample_document)
        
        print(f"Document inserted with ID: {result.inserted_id}")
        
        # Close the connection
        client.close()
        
        return result.inserted_id
    except Exception as e:
        print(f"Could not connect to MongoDB: {e}")
        print("Creating random file without connecting to database...")
        return None

def create_random_py_file():
    """Create a new Python file with PyMongo code and a random name"""
    # Generate random filename
    random_filename = generate_random_filename()
    
    # PyMongo code to insert a document
    pymongo_code = '''#!/usr/bin/env python3
"""
Auto-generated PyMongo script to insert a document
"""

from pymongo import MongoClient
import datetime

def insert_sample_document():
    """Connect to MongoDB and insert a sample document"""
    # Connect to MongoDB (assumes MongoDB is running locally)
    client = MongoClient('mongodb://localhost:27017/')
    
    # Create/use a database
    db = client['test_database']
    
    # Create/use a collection
    collection = db['users']
    
    # Sample document to insert
    sample_document = {
        'name': 'Jane Smith',
        'email': 'jane.smith@example.com',
        'age': 25,
        'city': 'San Francisco',
        'created_at': datetime.datetime.utcnow()
    }
    
    # Insert the document
    result = collection.insert_one(sample_document)
    
    print(f"Document successfully inserted with ID: {result.inserted_id}")
    
    # Close the connection
    client.close()
    
    return result.inserted_id

if __name__ == "__main__":
    inserted_id = insert_sample_document()
    print(f"New document ID: {inserted_id}")
'''
    
    # Write the code to the randomly named file
    with open(random_filename, 'w') as file:
        file.write(pymongo_code)
    
    print(f"Created new PyMongo script: {random_filename}")
    return random_filename

if __name__ == "__main__":
    # First, insert a document using the main functionality
    inserted_id = insert_document()
    
    # Then create a new randomly named Python file with PyMongo code
    random_file = create_random_py_file()
    
    print(f"Process completed. Document inserted with ID: {inserted_id}")
    print(f"New script saved as: {random_file}")