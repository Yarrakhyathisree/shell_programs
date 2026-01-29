#!/bin/bash

# Ask user for the file name
read -p "Enter the file name: " filename

# Check if file exists
if [ ! -f "$filename" ]; then
    echo "Error: File '$filename' not found!"
    exit 1
fi

# Read file line by line
lineno=1
while IFS= read -r line; do
    # Count characters (including spaces)
    char_count=$(echo -n "$line" | wc -m)
    
    # Count words
    word_count=$(echo -n "$line" | wc -w)

    echo "Line $lineno: $word_count words, $char_count characters"
    lineno=$((lineno + 1))
done < "$filename"
