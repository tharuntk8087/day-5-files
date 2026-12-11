#!/bin/bash

echo "======================================"
echo "         SIMPLE FILE DOWNLOADER"
echo "======================================"

# Check whether wget or curl is installed

if command -v wget &> /dev/null
then
    downloader="wget"
elif command -v curl &> /dev/null
then
    downloader="curl"
else
    echo "Error: Neither wget nor curl is installed!"
    exit 1
fi

# Get file URL
read -p "Enter file URL: " url

# Check empty URL
if [ -z "$url" ]
then
    echo "Error: URL cannot be empty!"
    exit 1
fi

echo ""
echo "Starting download..."
echo "Using: $downloader"
echo "--------------------------------------"

# Download file

if [ "$downloader" = "wget" ]
then
    wget "$url"
else
    curl -L -O "$url"
fi

# Check download status

if [ $? -eq 0 ]
then
    echo ""
    echo "======================================"
    echo "     FILE DOWNLOADED SUCCESSFULLY!"
    echo "======================================"
else
    echo ""
    echo "Download failed! Please check the URL."
fi
