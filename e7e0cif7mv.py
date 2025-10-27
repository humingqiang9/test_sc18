#!/usr/bin/env python3
"""
PyMongo script to insert a document into MongoDB
"""

from pymongo import MongoClient
import random
import string

# Connect to MongoDB (assumes MongoDB is running locally on default port 27017)
try:
    client = MongoClient('mongodb://localhost:27017/')
    
    # Create/access a database
    db = client['sample_database']
    
    # Create/access a collection
    collection = db['sample_collection']
    
    # Create a document to insert
    document = {
        'name': 'John Doe',
        'email': f'user_{''.join(random.choices(string.ascii_lowercase + string.digits, k=8))}@example.com}',
        'age': random.randint(18, 80),
        'city': random.choice(['New York', 'San Francisco', 'Los Angeles', 'Chicago', 'Miami']),
        'created_at': '2023-10-28',
        'random_id': ''.join(random.choices(string.ascii_letters + string.digits, k=12))
    }
    
    # Insert the document
    result = collection.insert_one(document)
    
    print(f"Document inserted with ID: {result.inserted_id}")
    print(f"Inserted document: {document}")
    
except Exception as e:
    print(f"An error occurred: {e}")
    print("Make sure MongoDB is running on your system")

# Close the connection
client.close()