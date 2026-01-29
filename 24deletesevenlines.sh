# Check if a file name is provided
if [ $# -ne 1 ]; then
    echo "Usage: $0 <filename>"
    exit 1
fi

file="$1"

# Check if the file exists
if [ ! -f "$file" ]; then
    echo "Error: File '$file' not found!"
    exit 1
fi

# Use sed to delete even-numbered lines and output to a temp file
sed 'n;d' "$file" > "${file}.tmp"

# Optionally overwrite the original file
mv "${file}.tmp" "$file"

echo "Even-numbered lines deleted from '$file'."
