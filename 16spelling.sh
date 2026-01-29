#!/bin/bash

# Check if file name is given
if [ $# -eq 0 ]; then
    echo "Usage: $0 <filename>"
    exit 1
fi

file=$1

# Check if file exists
if [ ! -f "$file" ]; then
    echo "Error: File '$file' not found!"
    exit 1
fi

echo "Checking spelling errors in '$file'..."

# Run aspell in list mode and show unique words
aspell list < "$file" | sort -u