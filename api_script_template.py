import requests
import json
import random
import string

def generate_random_filename():
    """Generate a random filename with .py extension"""
    random_name = ''.join(random.choices(string.ascii_lowercase + string.digits, k=10))
    return f"{random_name}.py"

def call_rest_api(url):
    """Make a GET request to the specified API endpoint"""
    try:
        response = requests.get(url)
        response.raise_for_status()  # Raises an HTTPError for bad responses
        return response.json()
    except requests.exceptions.RequestException as e:
        print(f"Error making API request: {e}")
        return None

def save_response_to_file(data, filename):
    """Save the API response to a Python file"""
    try:
        with open(filename, 'w') as file:
            file.write("# API Response Data\n")
            file.write("api_response = ")
            file.write(json.dumps(data, indent=2))
            print(f"Data saved to {filename}")
    except Exception as e:
        print(f"Error saving file: {e}")

def main():
    # Example API endpoint (JSONPlaceholder is a free testing API)
    api_url = "https://jsonplaceholder.typicode.com/posts/1"
    
    # Get the API response
    api_data = call_rest_api(api_url)
    
    if api_data:
        # Generate a random filename
        random_filename = generate_random_filename()
        
        # Save the response to the randomly named file
        save_response_to_file(api_data, random_filename)
        
        print(f"Script saved as: {random_filename}")
    else:
        print("Failed to retrieve data from API")

if __name__ == "__main__":
    main()