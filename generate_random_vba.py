import os
import random
import string
import shutil

def generate_random_vba_filename():
    """Generate a random .vba filename"""
    # Generate a random string of 10 characters
    random_string = ''.join(random.choices(string.ascii_letters + string.digits, k=10))
    return f"{random_string}.vba"

def create_random_vba_file():
    # Read the original VBA macro
    with open('/workspace/format_macro.vba', 'r') as original_file:
        vba_content = original_file.read()
    
    # Generate a random filename
    random_filename = generate_random_vba_filename()
    random_filepath = f'/workspace/{random_filename}'
    
    # Write the VBA content to the new random filename
    with open(random_filepath, 'w') as random_file:
        random_file.write(vba_content)
    
    print(f"VBA macro saved to randomly named file: {random_filepath}")
    return random_filepath

if __name__ == "__main__":
    filepath = create_random_vba_file()