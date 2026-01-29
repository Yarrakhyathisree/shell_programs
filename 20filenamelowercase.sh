if [ $# -eq 0 ]; then
    echo "Usage: $0 <file1> <file2> ..."
    exit 1
fi

for file in "$@"
do
    if [ -f "$file" ]; then
        # Convert filename to lowercase
        lower=$(echo "$file" | tr '[:upper:]' '[:lower:]')

        # Rename only if names differ
        if [ "$file" != "$lower" ]; then
            mv "$file" "$lower"
            echo "Renamed: $file → $lower"
        else
            echo "Already lowercase: $file"
        fi
    else
        echo "File not found: $file"
    fi
done
