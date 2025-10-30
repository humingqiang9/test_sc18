import redis
import random
import string
import os

def generate_random_filename():
    """Generate a random filename with .py extension"""
    letters = string.ascii_lowercase
    random_name = ''.join(random.choice(letters) for i in range(10))
    return f"{random_name}.py"

def create_redis_script_file():
    """Create a Python script that sets a key-value in Redis with a random filename"""
    # Generate the random filename
    random_filename = generate_random_filename()
    
    # Define the content of the Redis script
    redis_script_content = '''import redis

def set_redis_key():
    """Connect to Redis and set a key-value pair"""
    try:
        # Connect to Redis (assumes Redis is running on localhost:6379)
        r = redis.Redis(host='localhost', port=6379, db=0, decode_responses=True)
        
        # Set a key-value pair
        key = "my_key"
        value = "my_value"
        r.set(key, value)
        
        print(f"Successfully set key '{{key}}' with value '{{value}}' in Redis")
        
        # Verify the value was set
        retrieved_value = r.get(key)
        print(f"Retrieved value for '{{key}}': {{retrieved_value}}")
        
        return True
    except Exception as e:
        print(f"Error connecting to Redis or setting key: {{e}}")
        return False

if __name__ == "__main__":
    set_redis_key()
'''
    
    # Write the content to the randomly named file
    with open(random_filename, 'w') as f:
        f.write(redis_script_content)
    
    print(f"Created Redis script file: {random_filename}")
    return random_filename

if __name__ == "__main__":
    created_file = create_redis_script_file()
    print(f"Redis script saved to: {os.path.join('/workspace', created_file)}")