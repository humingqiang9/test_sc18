import json
import random
import string

# Define a User class (similar to Rust struct)
class User:
    def __init__(self, name, age):
        self.name = name
        self.age = age
    
    def to_dict(self):
        return {"name": self.name, "age": self.age}

# Create a new user instance
user = User("Alice", 30)

# Generate a random filename
random_filename = ''.join(random.choices(string.ascii_letters + string.digits, k=10))
filename = f"{random_filename}.json"

# Save user data to the file
with open(filename, 'w') as f:
    json.dump(user.to_dict(), f)

print(f"User data saved to file: {filename}")
print(f"User data: {user.to_dict()}")

# Verify the file was created
print("\nFile contents:")
with open(filename, 'r') as f:
    print(f.read())