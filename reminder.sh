#!/bin/bash

echo "======================================"
echo "          SIMPLE REMINDER"
echo "======================================"

# Get reminder message
read -p "What should I remind you? " message

# Get time in seconds
read -p "After how many seconds? " seconds

# Validate input
if [ -z "$message" ] || ! [[ "$seconds" =~ ^[0-9]+$ ]] || [ "$seconds" -le 0 ]
then
    echo "Invalid input! Please try again."
    exit 1
fi

echo ""
echo "Reminder set successfully!"
echo "Your reminder will appear after $seconds seconds."

# Wait for specified seconds
sleep "$seconds"

# Display reminder
echo ""
echo "======================================"
echo "          REMINDER ALERT!"
echo "======================================"
echo ""
echo "REMINDER: $message"
echo ""
echo "======================================"
echo "          TIME IS UP!"
echo "======================================"
