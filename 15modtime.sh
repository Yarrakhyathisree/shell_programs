echo -n "Enter the file name: "
read filename

# Check if file exists
if [ ! -f "$filename" ]; then
    echo "File '$filename' does not exist."
    exit 1
fi

# Show last modification time
echo "Last modification time of '$filename':"
stat -c '%y' "$filename"
