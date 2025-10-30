import pymongo
import random
import string
from datetime import datetime

# Create a random filename
def generate_random_filename():
    random_name = ''.join(random.choices(string.ascii_lowercase + string.digits, k=10))
    return f"{random_name}.py"

# Sample PyMongo script to insert a document
def insert_document():
    # Connect to MongoDB (assuming local MongoDB instance)
    try:
        client = pymongo.MongoClient("mongodb://localhost:27017/")
        
        # Create database and collection
        db = client["sample_db"]
        collection = db["sample_collection"]
        
        # Document to insert
        document = {
            "name": "John Doe",
            "email": "john.doe@example.com",
            "age": 30,
            "city": "New York",
            "timestamp": datetime.utcnow()
        }
        
        # Insert the document
        result = collection.insert_one(document)
        print(f"Document inserted with ID: {result.inserted_id}")
        
        # Close the connection
        client.close()
        return result.inserted_id
    except Exception as e:
        print(f"Error connecting to MongoDB: {e}")
        return None

# Generate a random filename
random_filename = generate_random_filename()

# Create the content for the randomly named file
script_content = f'''
import pymongo
from datetime import datetime

# Connect to MongoDB (assuming local MongoDB instance)
try:
    client = pymongo.MongoClient("mongodb://localhost:27017/")
    
    # Create database and collection
    db = client["sample_db"]
    collection = db["sample_collection"]
    
    # Document to insert
    document = {{
        "name": "Jane Smith",
        "email": "jane.smith@example.com",
        "age": 25,
        "city": "San Francisco",
        "timestamp": datetime.utcnow(),
        "source_file": "{random_filename}"
    }}
    
    # Insert the document
    result = collection.insert_one(document)
    print(f"Document inserted with ID: {{result.inserted_id}}")
    
    # Close the connection
    client.close()
    print(f"Script saved as {random_filename}")
except Exception as e:
    print(f"Error connecting to MongoDB: {{e}}")
'''

# Write the script to the randomly named file
with open(random_filename, 'w') as f:
    f.write(script_content)

print(f"PyMongo insertion script saved to {random_filename}")

# Also run the insertion in this script
inserted_id = insert_document()
if inserted_id:
    print(f"Initial document inserted with ID: {inserted_id}")