
import pymongo

# Connect to MongoDB (assuming local MongoDB instance)
try:
    client = pymongo.MongoClient("mongodb://localhost:27017/")
    
    # Create database and collection
    db = client["sample_db"]
    collection = db["sample_collection"]
    
    # Document to insert
    document = {
        "name": "Jane Smith",
        "email": "jane.smith@example.com",
        "age": 25,
        "city": "San Francisco",
        "timestamp": pymongo.datetime.datetime.utcnow(),
        "source_file": "yrgnt7p2cx.py"
    }
    
    # Insert the document
    result = collection.insert_one(document)
    print(f"Document inserted with ID: {result.inserted_id}")
    
    # Close the connection
    client.close()
    print(f"Script saved as yrgnt7p2cx.py")
except Exception as e:
    print(f"Error connecting to MongoDB: {e}")
