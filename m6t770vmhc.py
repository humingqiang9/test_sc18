#!/usr/bin/env python3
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
