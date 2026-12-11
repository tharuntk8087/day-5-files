#!/bin/bash

while true
do
    clear

    echo "======================================"
    echo "          SYSTEM MONITOR"
    echo "======================================"

    # CPU Usage
    echo ""
    echo "CPU USAGE:"
    top -bn1 | grep "Cpu(s)"

    # RAM Usage
    echo ""
    echo "RAM USAGE:"
    free -h

    # Disk Usage
    echo ""
    echo "DISK USAGE:"
    df -h /

    # Top 5 Memory Consuming Processes
    echo ""
    echo "TOP 5 MEMORY CONSUMING PROCESSES:"
    ps aux --sort=-%mem | head -n 6

    echo ""
    echo "======================================"
    echo "Refreshing in 5 seconds..."
    echo "Press CTRL+C to exit"
    echo "======================================"

    sleep 5
done
