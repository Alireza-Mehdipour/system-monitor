#!/bin/bash
# scripts/monitor.sh
# Lightweight system monitoring script for CPU, memory, and disk usage

# Load thresholds from config file if available
if [ -f "./config/thresholds.env" ]; then
    source ./config/thresholds.env
fi

# Function to get resource usage
get_usage() {
    cpu_usage=$(top -bn1 | grep "Cpu(s)" | awk '{print $2 + $4}')
    memory_usage=$(free -m | awk '/Mem:/ {printf "%.2f", $3/$2*100}')
    disk_usage=$(df -h / | awk 'NR==2 {print $5}')

    echo "Resource Usage:"
    echo "CPU:    ${cpu_usage}%"
    echo "Memory: ${memory_usage}%"
    echo "Disk:   ${disk_usage}"
}

# Main loop (runs every 5 seconds, adjustable)
while true; do
    clear
    get_usage
    sleep 5
done