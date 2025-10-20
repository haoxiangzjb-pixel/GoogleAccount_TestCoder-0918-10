import random
import string
import shutil
from datetime import datetime

def generate_random_vba_filename():
    """Generate a random .vba filename"""
    # Create a random name with letters, numbers, and timestamp
    random_part = ''.join(random.choices(string.ascii_letters + string.digits, k=8))
    timestamp = datetime.now().strftime("%Y%m%d_%H%M%S")
    return f"ExcelFormat_{random_part}_{timestamp}.vba"

# Generate random filename
random_filename = generate_random_vba_filename()
print(f"Generating random VBA file: {random_filename}")

# Copy the macro to the randomly named file
source_file = "format_excel_macro.vba"
destination_file = random_filename

shutil.copy(source_file, destination_file)
print(f"VBA macro copied to: {destination_file}")