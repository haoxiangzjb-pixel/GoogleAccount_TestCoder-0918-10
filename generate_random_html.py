import random
import string
import os

def generate_random_html_file():
    # Generate a random filename
    random_name = 'hello_' + ''.join(random.choices(string.ascii_lowercase + string.digits, k=8)) + '.html'
    
    # Create the HTML content
    html_content = '''<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Hello World Page</title>
</head>
<body>
    <h1>Hello, World!</h1>
</body>
</html>'''
    
    # Write to the file
    filepath = os.path.join('/workspace', random_name)
    with open(filepath, 'w') as f:
        f.write(html_content)
    
    print(f'Generated file: {filepath}')
    return filepath

if __name__ == "__main__":
    generated_file = generate_random_html_file()