#!/bin/bash

# Generate a random filename with .sh extension
random_filename="memory_check_$(date +%s%N).sh"

# Create the memory check script content
cat > "$random_filename" << 'EOF'
#!/bin/bash

# Script to check system memory usage
echo "Memory Usage Information:"
echo "========================="
free -h
echo ""
echo "Detailed Memory Information:"
echo "============================"
cat /proc/meminfo
echo ""
echo "Memory Usage by Process (Top 10):"
echo "================================="
ps aux --sort=-%mem | head -11
EOF

echo "Memory check script created with random name: $random_filename"
echo "To execute it, run: bash $random_filename"