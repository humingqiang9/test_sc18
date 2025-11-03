#!/bin/bash

# Function to check disk usage
check_disk_usage() {
    # Get the disk usage percentage (removing the % sign)
    usage=$(df -h / | awk 'NR==2 {print $5}' | sed 's/%//')
    
    echo "Current disk usage: ${usage}%"
    
    # Check if usage is over 80%
    if [ "$usage" -gt 80 ]; then
        echo "ALERT: Disk usage is over 80%!"
        echo "Current usage: ${usage}%"
        
        # Optional: Send notification (uncomment if needed)
        # notify-send "Disk Usage Alert" "Disk usage is at ${usage}%"
        
        # List top 10 largest directories
        echo "Top 10 largest directories:"
        du -h / 2>/dev/null | sort -hr | head -10
        
        return 1
    else
        echo "Disk usage is normal: ${usage}%"
        return 0
    fi
}

# Run the check
check_disk_usage