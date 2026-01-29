read -p "Enter the name of the file to convert to lowercase: " filename

# Check if the file exists
if [ ! -f "$filename" ]; then
    echo "Error: File '$filename' does not exist."
    exit 1
fi

# Option 1: Output to terminal
echo "Contents in lowercase:"
tr '[:upper:]' '[:lower:]' < "$filename"
