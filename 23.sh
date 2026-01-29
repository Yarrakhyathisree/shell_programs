# Check if filename is provided
if [ $# -ne 1 ]; then
    echo "Usage: $0 <filename>"
    exit 1
fi

input_file="$1"

# Check if file exists
if [ ! -f "$input_file" ]; then
    echo "File '$input_file' not found!"
    exit 1
fi

# Clear or create the output files
> evenfile
> oddfile

# Split lines
line_num=1
while IFS= read -r line; do
    if (( line_num % 2 == 0 )); then
        echo "$line" >> evenfile
    else
        echo "$line" >> oddfile
    fi
    ((line_num++))
done < "$input_file"
