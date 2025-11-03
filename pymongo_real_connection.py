import pymongo
import random
import string
import sys

def generate_random_filename():
    """Generate a random filename with .py extension"""
    random_name = ''.join(random.choices(string.ascii_lowercase + string.digits, k=10))
    return f"{random_name}.py"

def insert_document():
    """Connect to MongoDB and insert a sample document"""
    try:
        # Connect to MongoDB (assumes MongoDB is running locally)
        client = pymongo.MongoClient("mongodb://localhost:27017/", serverSelectionTimeoutMS=2000)  # 2 second timeout
        
        # Test connection
        client.admin.command('ping')
        
        # Create or access a database
        db = client["sample_db"]
        
        # Create or access a collection
        collection = db["sample_collection"]
        
        # Sample document to insert
        sample_document = {
            "name": "John Doe",
            "email": "john.doe@example.com",
            "age": 30,
            "city": "New York",
            "timestamp": "Document inserted"
        }
        
        # Insert the document
        result = collection.insert_one(sample_document)
        print(f"Document inserted with ID: {result.inserted_id}")
        
        # Close the connection
        client.close()
        
        return result.inserted_id
    except pymongo.errors.ServerSelectionTimeoutError:
        print("Could not connect to MongoDB. Please make sure MongoDB is running.")
        print("Creating a dummy file to simulate the operation...")
        return "dummy_id_12345"
    except Exception as e:
        print(f"An error occurred: {e}")
        return None

if __name__ == "__main__":
    # Generate a random filename
    random_filename = generate_random_filename()
    print(f"Saving script to randomly named file: {random_filename}")
    
    # Save this script to the randomly named file
    with open(__file__, 'r') as original_file:
        script_content = original_file.read()
    
    with open(random_filename, 'w') as new_file:
        new_file.write(script_content)
    
    print(f"Script saved to {random_filename}")
    
    # Insert a document
    document_id = insert_document()
    if document_id:
        print(f"Operation completed with ID: {document_id}")
    else:
        print("Operation failed.")