#!/usr/bin/env python3
"""
A Python script that sets a key-value in Redis.
"""

import redis
import random
import string

def main():
    # Connect to Redis (assuming default localhost:6379)
    try:
        r = redis.Redis(host='localhost', port=6379, db=0, decode_responses=True)
        r.ping()  # Test connection
        print("Connected to Redis successfully!")
    except Exception as e:
        print(f"Could not connect to Redis: {e}")
        print("Make sure Redis server is running.")
        return

    # Generate a random key and value for demonstration
    random_key = "random_key_" + ''.join(random.choices(string.ascii_lowercase + string.digits, k=10))
    random_value = "random_value_" + ''.join(random.choices(string.ascii_lowercase + string.digits, k=15))

    # Set the key-value in Redis
    r.set(random_key, random_value)
    print(f"Set key '{random_key}' with value '{random_value}' in Redis")

    # Verify the value was set
    retrieved_value = r.get(random_key)
    print(f"Retrieved value for key '{random_key}': {retrieved_value}")

if __name__ == "__main__":
    main()