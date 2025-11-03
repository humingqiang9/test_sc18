#!/bin/bash

# Function to check memory usage
check_memory_usage() {
    echo "Memory Usage Information:"
    echo "-------------------------"
    
    # Using free command to get memory information
    free -h
    
    echo ""
    echo "Detailed Memory Information:"
    echo "-----------------------------"
    
    # Using /proc/meminfo for detailed information
    grep -E 'MemTotal|MemFree|MemAvailable|Buffers|Cached' /proc/meminfo
    
    echo ""
    echo "Memory Usage Percentage:"
    echo "------------------------"
    
    # Calculate memory usage percentage
    total_mem=$(free | awk 'NR==2{print $2}')
    used_mem=$(free | awk 'NR==2{print $3}')
    mem_percentage=$(awk "BEGIN {printf \"%.2f\", ($used_mem/$total_mem) * 100}")
    
    echo "Memory Usage: $mem_percentage%"
    
    # Alert if memory usage is high
    if (( $(echo "$mem_percentage > 80" | bc -l) )); then
        echo "WARNING: Memory usage is high!"
    fi
}

# Call the function
check_memory_usage