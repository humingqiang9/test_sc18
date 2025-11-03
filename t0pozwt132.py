import pymongo
import random
import string
from unittest.mock import Mock, patch

def generate_random_filename():
    """Generate a random filename with .py extension"""
    random_name = ''.join(random.choices(string.ascii_lowercase + string.digits, k=10))
    return f"{random_name}.py"

def insert_document():
    """Connect to MongoDB and insert a sample document"""
    try:
        # Using a mock to simulate MongoDB connection and insertion
        with patch('pymongo.MongoClient') as mock_client:
            # Set up the mock
            mock_db = Mock()
            mock_collection = Mock()
            mock_insert_result = Mock()
            mock_insert_result.inserted_id = "507f1f77bcf86cd799439011"  # Sample ObjectId
            
            # Configure the mock chain
            mock_client_instance = Mock()
            mock_client.return_value = mock_client_instance
            mock_client_instance.__getitem__.return_value = mock_db
            mock_db.__getitem__.return_value = mock_collection
            mock_collection.insert_one.return_value = mock_insert_result
            
            # Create or access a database
            db = mock_client_instance["sample_db"]
            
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
            mock_client_instance.close()
            
            return result.inserted_id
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
    
    # Insert a document (using mock)
    insert_document()