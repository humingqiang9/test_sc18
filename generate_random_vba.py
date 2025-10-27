import os
import random
import string
import shutil

def generate_random_vba_file():
    # Read the original macro content
    with open('/workspace/format_excel_macro.vba', 'r') as original_file:
        macro_content = original_file.read()
    
    # Generate a random filename with .vba extension
    random_name = ''.join(random.choices(string.ascii_letters + string.digits, k=10)) + '.vba'
    random_path = f'/workspace/{random_name}'
    
    # Write the content to the new randomly named file
    with open(random_path, 'w') as random_file:
        random_file.write(macro_content)
    
    print(f"VBA macro saved to randomly named file: {random_path}")
    return random_path

if __name__ == "__main__":
    generate_random_vba_file()