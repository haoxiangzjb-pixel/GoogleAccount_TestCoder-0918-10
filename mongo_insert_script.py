import random
import string
from pymongo import MongoClient

# --- Configuration ---
# Replace these with your MongoDB connection details if not using localhost
MONGO_HOST = "localhost"
MONGO_PORT = 27017
DATABASE_NAME = "test_db"
COLLECTION_NAME = "test_collection"

def generate_random_filename(length=10, prefix="mongo_script_", suffix=".py"):
    """Generates a random filename."""
    random_chars = ''.join(random.choices(string.ascii_letters + string.digits, k=length))
    return f"{prefix}{random_chars}{suffix}"

def insert_document_and_save_script():
    """Connects to MongoDB, inserts a document, and saves this script with a random name."""
    client = None
    try:
        # Connect to MongoDB
        print(f"Connecting to MongoDB at {MONGO_HOST}:{MONGO_PORT}...")
        client = MongoClient(MONGO_HOST, MONGO_PORT)
        
        # Access the database and collection
        db = client[DATABASE_NAME]
        collection = db[COLLECTION_NAME]

        # Document to insert
        sample_document = {
            "name": "John Doe",
            "age": 30,
            "city": "New York",
            "inserted_at": "2023-10-27T10:00:00Z"
        }

        # Insert the document
        print(f"Inserting document into {DATABASE_NAME}.{COLLECTION_NAME}...")
        result = collection.insert_one(sample_document)
        print(f"Document inserted with ID: {result.inserted_id}")

        # Generate a random filename for this script
        random_filename = generate_random_filename()
        print(f"Saving this script as {random_filename}...")

        # Read the current script's source code
        with open(__file__, 'r') as f:
            script_content = f.read()

        # Write the source code to the new file
        with open(random_filename, 'w') as f:
            f.write(script_content)
        
        print(f"Script successfully saved as {random_filename}.")

    except Exception as e:
        print(f"An error occurred: {e}")

    finally:
        # Close the MongoDB connection
        if client:
            client.close()
            print("MongoDB connection closed.")

if __name__ == "__main__":
    insert_document_and_save_script()
