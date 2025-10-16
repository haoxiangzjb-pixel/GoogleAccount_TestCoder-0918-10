import random
import string
import os

# Generate a random filename
random_filename = "pymongo_" + ''.join(random.choices(string.ascii_lowercase + string.digits, k=8)) + ".py"

# PyMongo script content
pymongo_script = '''import pymongo
import random
import string

# Connect to MongoDB (assuming default localhost connection)
client = pymongo.MongoClient("mongodb://localhost:27017/")

# Create a database
db = client["sample_database"]

# Create a collection
collection = db["sample_collection"]

# Create a sample document to insert
document = {
    "name": "John Doe",
    "age": 30,
    "email": "john.doe@example.com",
    "city": "New York"
}

# Insert the document
result = collection.insert_one(document)

# Print the inserted document's ID
print(f"Document inserted with ID: {result.inserted_id}")

# Close the connection
client.close()

print("Document inserted successfully!")
'''

# Write the script to the randomly named file
with open(random_filename, 'w') as file:
    file.write(pymongo_script)

print(f"PyMongo script saved to: {random_filename}")