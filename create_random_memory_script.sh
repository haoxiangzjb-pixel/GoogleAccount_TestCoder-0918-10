#!/bin/bash

# Generate a random name for the memory check script
random_name="memory_check_$(openssl rand -hex 6).sh"

# Save the memory check script content to the randomly named file
cat > "$random_name" << 'EOF'
#!/bin/bash

# Script to check system memory usage
echo "Memory Usage Information:"
echo "========================="
free -h
echo ""
echo "Detailed Memory Information:"
echo "------------------------------"
cat /proc/meminfo
echo ""
echo "Memory usage by processes (top 10 memory consuming processes):"
echo "-------------------------------------------------------------"
ps aux --sort=-%mem | head -11
EOF

# Make the new script executable
chmod +x "$random_name"

echo "Memory check script created with random name: $random_name"