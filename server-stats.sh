#!/bin/bash
# server-stats.sh: Basic server performance stats script

echo "===== Server Performance Stats ====="
echo "Total CPU Usage: $cpu_usage"

echo "===== Server Performance Stats ====="
# System version info
echo "System: $(uname -a)"

# Uptime and load average
echo "Uptime: $(uptime -p)"
echo "Load Average: $(uptime | awk -F'load average:' '{ print $2 }' | xargs)"

# Number of logged-in users
echo "Logged-in Users: $(who | wc -l)"

# Failed login attempts (last 24h)
if command -v lastb > /dev/null; then
  failed_logins=$(lastb -s -1day | grep -v "^$" | wc -l)
  echo "Failed Login Attempts (last 24h): $failed_logins"
else
  echo "Failed Login Attempts: 'lastb' command not found."
fi

# Total CPU usage
cpu_usage=$(top -bn1 | grep "Cpu(s)" | awk '{print 100 - $8 "%"}')
echo "Total CPU Usage: $cpu_usage"

echo
# Total memory usage
mem_info=$(free -m | awk 'NR==2{printf "Used: %sMB / Total: %sMB (%.2f%%)", $3, $2, $3*100/$2 }')
echo "Memory Usage: $mem_info"

echo
# Total disk usage
if command -v df > /dev/null; then
  disk_info=$(df -h --total | grep total | awk '{printf "Used: %s / Total: %s (Free: %s)", $3, $2, $4}')
  echo "Disk Usage: $disk_info"
else
  echo "Disk Usage: df command not found."
fi

echo
# Top 5 processes by CPU usage
echo "Top 5 Processes by CPU Usage:"
ps -eo pid,comm,%cpu --sort=-%cpu | head -n 6

echo
# Top 5 processes by Memory usage
echo "Top 5 Processes by Memory Usage:"
ps -eo pid,comm,%mem --sort=-%mem | head -n 6

echo "======================================="
