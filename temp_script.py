import json
import random
import string

filename = ''.join(random.choices(string.ascii_lowercase + string.digits, k=10)) + '.json'
data = {
    'title': 'Sample Book',
    'author': 'John Doe',
    'year': 2023,
    'genre': 'Fiction'
}

with open(f'/workspace/{filename}', 'w') as f:
    json.dump(data, f)

print(filename)