import random
import string
from pymongo import MongoClient

# --- Configuration ---
# Replace with your MongoDB connection string.
# For a local instance, it's typically 'mongodb://localhost:27017/'
# For an Atlas cluster, use the full 'mongodb+srv://' URI.
MONGO_URI = "mongodb://localhost:27017/"
DATABASE_NAME = "test_db"
COLLECTION_NAME = "test_collection"

def generate_random_filename(length=10):
    """Generates a random filename."""
    letters = string.ascii_lowercase
    return ''.join(random.choice(letters) for i in range(length)) + ".py"

def insert_document_and_save_script():
    """Connects to MongoDB, inserts a document, and saves this script with a random name."""
    client = MongoClient(MONGO_URI)
    
    db = client[DATABASE_NAME]
    collection = db[COLLECTION_NAME]

    # Document to insert
    document = {
        "name": "John Doe",
        "age": 30,
        "city": "New York",
        "timestamp": "2023-10-27T10:00:00Z"
    }

    # Insert the document
    result = collection.insert_one(document)
    print(f"Document inserted with ID: {result.inserted_id}")

    # Generate a random filename for this script
    random_filename = generate_random_filename()
    
    # Save this script to the randomly named file
    # This part reads the current script's source and writes it to the new file.
    # In a real scenario, you might save a different script or data.
    with open(__file__, 'r') as source_file:
        script_content = source_file.read()

    with open(random_filename, 'w') as new_file:
        new_file.write(script_content)
    
    print(f"This script has been saved to a new file: {random_filename}")

    # Close the connection
    client.close()

if __name__ == "__main__":
    insert_document_and_save_script()
