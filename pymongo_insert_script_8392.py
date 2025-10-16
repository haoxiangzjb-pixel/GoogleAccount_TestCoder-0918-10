import pymongo
import random
import string

def generate_random_filename():
    """Generate a random filename with .py extension"""
    letters = string.ascii_lowercase
    random_string = ''.join(random.choice(letters) for i in range(10))
    return f"mongo_insert_{random_string}.py"

def insert_document():
    """
    Connect to MongoDB and insert a sample document
    Note: This assumes a local MongoDB instance is running
    """
    try:
        # Connect to MongoDB (assumes MongoDB is running locally on default port 27017)
        client = pymongo.MongoClient("mongodb://localhost:27017/")
        
        # Create or access a database
        db = client["sample_db"]
        
        # Create or access a collection
        collection = db["sample_collection"]
        
        # Create a sample document to insert
        sample_document = {
            "name": "John Doe",
            "email": "john.doe@example.com",
            "age": 30,
            "city": "New York",
            "registration_date": "2023-01-01",
            "active": True
        }
        
        # Insert the document
        result = collection.insert_one(sample_document)
        
        print(f"Document inserted successfully with ID: {result.inserted_id}")
        
        # Verify the insertion by finding the document
        inserted_doc = collection.find_one({"_id": result.inserted_id})
        print(f"Verified document: {inserted_doc}")
        
        # Close the connection
        client.close()
        
    except pymongo.errors.ServerSelectionTimeoutError:
        print("Could not connect to MongoDB server. Please ensure MongoDB is running.")
        print("To run MongoDB locally, you can use Docker: docker run -d -p 27017:27017 mongo")
    except Exception as e:
        print(f"An error occurred: {e}")

if __name__ == "__main__":
    print("Running PyMongo insert operation...")
    insert_document()
    
    # Generate and display a random filename as requested
    random_filename = generate_random_filename()
    print(f"Random filename generated: {random_filename}")