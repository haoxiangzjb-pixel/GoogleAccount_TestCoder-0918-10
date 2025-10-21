import ast
import inspect
import datetime
import random
import string
import os


def generate_random_filename(extension=".py"):
    """Generate a random filename with the given extension."""
    random_name = ''.join(random.choices(string.ascii_lowercase + string.digits, k=10))
    return f"{random_name}{extension}"


def print_and_save_compile_info(caller_info=None):
    """
    Function that mimics an Elixir macro by capturing caller information
    and saving compile-time information to a randomly named file.
    """
    if caller_info is None:
        # Get the caller's information
        frame = inspect.currentframe().f_back
        caller_info = {
            'module': inspect.getmodule(frame).__name__,
            'file': frame.f_code.co_filename,
            'line': frame.f_lineno,
            'function': frame.f_code.co_name
        }
    
    # Generate a random filename
    random_filename = generate_random_filename(".ex")  # Using .ex extension as requested
    
    # Compile-time information to save
    compile_info = {
        'module': caller_info['module'],
        'file': caller_info['file'],
        'line': caller_info['line'],
        'function': caller_info['function'],
        'timestamp': datetime.datetime.now().isoformat(),
        'node': 'python_runtime'  # Similar to Elixir's Node.self()
    }
    
    # Format the information as Elixir code (since we're mimicking Elixir macros)
    content = f'''# Compile-time Information
# Generated at: {compile_info['timestamp']}
# Module: {compile_info['module']}
# File: {compile_info['file']}
# Line: {compile_info['line']}
# Function: {compile_info['function']}
# Runtime: {compile_info['node']}

defmodule CompileInfoData do
  def get_info do
    %{{ 
      module: {repr(compile_info['module'])},
      file: {repr(compile_info['file'])},
      line: {compile_info['line']},
      function: {repr(compile_info['function'])},
      timestamp: ~U[{compile_info['timestamp']}],
      node: {repr(compile_info['node'])}
    }}
  end
end
'''
    
    # Write the information to the randomly named file
    with open(random_filename, 'w') as f:
        f.write(content)
    
    # Print the compile-time information
    print("Compile-time information:")
    print(f"  Module: {compile_info['module']}")
    print(f"  File: {compile_info['file']}")
    print(f"  Line: {compile_info['line']}")
    print(f"  Function: {compile_info['function']}")
    print(f"  Generated file: {random_filename}")
    print(f"  Timestamp: {compile_info['timestamp']}")
    
    return random_filename


# Example usage
class ExampleModule:
    def __init__(self):
        # Use our macro-like function
        self.generated_file = print_and_save_compile_info()
    
    def test_function(self):
        return "example"


# Execute the example
if __name__ == "__main__":
    example = ExampleModule()
    print(f"Created file: {example.generated_file}")