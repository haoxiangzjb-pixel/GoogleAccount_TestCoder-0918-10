#!/usr/bin/env python3
"""
A Python script using PyMongo to insert a document into MongoDB.
"""

from pymongo import MongoClient
import random
import string

def generate_random_filename():
    """Generate a random filename with .py extension."""
    letters = string.ascii_lowercase
    random_string = ''.join(random.choice(letters) for i in range(10))
    return f"{random_string}.py"

def insert_document():
    """
    Connect to MongoDB and insert a sample document.
    """
    try:
        # Connect to MongoDB (assuming local installation with default port)
        client = MongoClient('mongodb://localhost:27017/')
        
        # Create/access a database
        db = client['sample_database']
        
        # Create/access a collection
        collection = db['sample_collection']
        
        # Create a sample document to insert
        sample_document = {
            "name": "John Doe",
            "email": "john.doe@example.com",
            "age": 30,
            "city": "New York",
            "random_id": ''.join(random.choices(string.ascii_letters + string.digits, k=8))
        }
        
        # Insert the document
        result = collection.insert_one(sample_document)
        
        print(f"Document inserted with ID: {result.inserted_id}")
        
        # Verify the insertion by finding the document
        inserted_doc = collection.find_one({"_id": result.inserted_id})
        print(f"Inserted document: {inserted_doc}")
        
        # Close the connection
        client.close()
        
        return result.inserted_id
        
    except Exception as e:
        print(f"An error occurred: {e}")
        return None

def save_script_to_random_file():
    """
    Save this script to a randomly named .py file.
    """
    # Generate a random filename
    random_filename = generate_random_filename()
    
    # Read the current script content
    with open(__file__, 'r') as source_file:
        script_content = source_file.read()
    
    # Write the script content to the new random filename
    with open(random_filename, 'w') as target_file:
        target_file.write(script_content)
    
    print(f"Script saved to: {random_filename}")
    return random_filename

def main():
    print("Inserting document into MongoDB...")
    try:
        doc_id = insert_document()
        
        if doc_id:
            print("\nSaving script to a randomly named file...")
            save_script_to_random_file()
            print("Operation completed successfully!")
        else:
            print("Failed to insert document. Saving script to random file anyway...")
            save_script_to_random_file()
            print("Script saved to random file despite insertion failure.")
    except Exception as e:
        print(f"MongoDB operation failed: {e}")
        print("Saving script to a randomly named file anyway...")
        save_script_to_random_file()
        print("Script saved to random file despite MongoDB error.")


if __name__ == "__main__":
    main()