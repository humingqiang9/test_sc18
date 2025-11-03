#!/usr/bin/env python3
# Script to get list of processes and save to a file with random name

import psutil
import random
import string

def generate_random_filename():
    """Generate a random filename with a .txt extension"""
    random_part = ''.join(random.choices(string.ascii_lowercase + string.digits, k=8))
    return f"processes_{random_part}.txt"

def get_processes():
    """Get list of running processes"""
    processes = []
    for proc in psutil.process_iter(['pid', 'name', 'username']):
        try:
            processes.append(proc.info)
        except (psutil.NoSuchProcess, psutil.AccessDenied, psutil.ZombieProcess):
            pass
    return processes

def save_processes_to_file(processes, filename):
    """Save the list of processes to a file"""
    with open(filename, 'w') as f:
        f.write("List of running processes:\n")
        f.write(f"{'PID':<10} {'Name':<30} {'Username':<20}\n")
        f.write("-" * 60 + "\n")
        for proc in processes:
            pid = proc['pid'] if proc['pid'] is not None else 'N/A'
            name = proc['name'] if proc['name'] is not None else 'N/A'
            username = proc['username'] if proc['username'] is not None else 'N/A'
            f.write(f"{pid:<10} {name:<30} {username:<20}\n")

if __name__ == "__main__":
    # Generate a random filename
    random_filename = generate_random_filename()
    
    # Get the list of processes
    processes = get_processes()
    
    # Save the processes to the randomly named file
    save_processes_to_file(processes, random_filename)
    
    print(f"Process list saved to {random_filename}")