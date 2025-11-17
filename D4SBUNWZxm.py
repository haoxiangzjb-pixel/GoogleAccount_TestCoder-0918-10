#!/usr/bin/env python3
"""
Python script using PyMongo to insert a document into MongoDB
"""

from pymongo import MongoClient
import random
import string

# Connect to MongoDB (assuming it's running locally on default port 27017)
client = MongoClient('mongodb://localhost:27017/')

# Create/access a database
db = client['sample_database']

# Create/access a collection
collection = db['sample_collection']

# Create a sample document to insert
document = {
    'name': 'Sample Document',
    'value': random.randint(1, 100),
    'description': 'This is a randomly generated document',
    'timestamp': '2025-11-17',
    'random_id': ''.join(random.choices(string.ascii_letters + string.digits, k=8))
}

# Insert the document into the collection
result = collection.insert_one(document)

print(f"Document inserted with ID: {result.inserted_id}")

# Verify the document was inserted by finding it
retrieved_document = collection.find_one({'_id': result.inserted_id})
print(f"Retrieved document: {retrieved_document}")

# Close the connection
client.close()

print("Script completed successfully!")