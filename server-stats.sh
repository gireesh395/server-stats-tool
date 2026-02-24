#!/bin/bash

echo "------------------------------------------"
echo "   Server Performance Stats - Gireesh     "
echo "------------------------------------------"

# 1. Total CPU Usage
echo "Total CPU Usage:"
top -bn1 | grep "Cpu(s)" | awk '{print "Usage: " 100 - $8 "%"}'

# 2. Total Memory Usage (Free vs Used with %)
echo -e "\nMemory Usage:"
free -m | awk 'NR==2{printf "Used: %sMB / Total: %sMB (%.2f%%)\n", $3, $2, $3*100/$2 }'

# 3. Total Disk Usage (Free vs Used with %)
echo -e "\nDisk Usage:"
df -h --total | grep 'total' | awk '{printf "Used: %s / Total: %s (%s)\n", $3, $2, $5}'

# 4. Top 5 Processes by CPU Usage
echo -e "\nTop 5 Processes by CPU Usage:"
ps -eo pid,ppid,cmd,%cpu --sort=-%cpu | head -n 6

# 5. Top 5 Processes by Memory Usage
echo -e "\nTop 5 Processes by Memory Usage:"
ps -eo pid,ppid,cmd,%mem --sort=-%mem | head -n 6

echo "------------------------------------------"
