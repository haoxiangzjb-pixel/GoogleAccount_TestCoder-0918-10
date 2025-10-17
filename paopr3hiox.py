import redis

# Connect to Redis (assuming default localhost:6379)
r = redis.Redis(host='localhost', port=6379, db=0, decode_responses=True)

# Set a key-value pair
key = "my_key"
value = "my_value"
r.set(key, value)

print(f"Set key '{key}' with value '{value}' in Redis")

# Verify the value was set
retrieved_value = r.get(key)
print(f"Retrieved value for '{key}': {retrieved_value}")
