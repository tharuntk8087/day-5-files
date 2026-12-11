#!/bin/bash

echo "=================================="
echo "       FILE ENCRYPTOR"
echo "=================================="

echo "1. Encrypt a File"
echo "2. Decrypt a File"
echo "3. Exit"

echo "=================================="
read -p "Enter your choice: " choice

case $choice in

1)
    read -p "Enter file name to encrypt: " filename

    if [ -f "$filename" ]; then
        openssl enc -aes-256-cbc -salt -pbkdf2 -iter 200000 \
        -in "$filename" -out "$filename.enc"

        if [ $? -eq 0 ]; then
            echo "File encrypted successfully!"
            echo "Encrypted file: $filename.enc"
        else
            echo "Encryption failed!"
        fi
    else
        echo "File not found!"
    fi
    ;;

2)
    read -p "Enter encrypted file name: " filename

    if [ -f "$filename" ]; then
        output="${filename%.enc}"

        openssl enc -d -aes-256-cbc -pbkdf2 -iter 200000 \
        -in "$filename" -out "$output"

        if [ $? -eq 0 ]; then
            echo "File decrypted successfully!"
            echo "Decrypted file: $output"
        else
            echo "Decryption failed! Check your password."
            rm -f "$output"
        fi
    else
        echo "Encrypted file not found!"
    fi
    ;;

3)
    echo "Exiting File Encryptor..."
    exit 0
    ;;

*)
    echo "Invalid choice!"
    ;;

esac
