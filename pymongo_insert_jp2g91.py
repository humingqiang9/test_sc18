import pymongo
import random
import string

def generate_random_collection_name():
    """Generate a random collection name"""
    letters = string.ascii_lowercase
    return ''.join(random.choice(letters) for i in range(8))

def insert_document():
    # Connect to MongoDB (assumes MongoDB is running locally on default port 27017)
    try:
        client = pymongo.MongoClient("mongodb://localhost:27017/")
        
        # Create a database
        db = client["sample_db"]
        
        # Generate a random collection name
        collection_name = generate_random_collection_name()
        collection = db[collection_name]
        
        # Create a sample document to insert
        sample_document = {
            "name": "John Doe",
            "age": 30,
            "email": "john.doe@example.com",
            "city": "New York",
            "random_id": ''.join(random.choices(string.ascii_letters + string.digits, k=10))
        }
        
        # Insert the document
        result = collection.insert_one(sample_document)
        
        print(f"Document inserted successfully!")
        print(f"Database: sample_db")
        print(f"Collection: {collection_name}")
        print(f"Document ID: {result.inserted_id}")
        print(f"Document: {sample_document}")
        
        # Close the connection
        client.close()
        
    except pymongo.errors.ConnectionFailure:
        print("Could not connect to MongoDB. Please make sure MongoDB is running.")
    except Exception as e:
        print(f"An error occurred: {e}")

if __name__ == "__main__":
    insert_document()