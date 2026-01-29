# Ask for user name (for demonstration)
read -p "Enter your user name: " username
echo "Hello, $username!"

# Ask for file name
read -p "Enter the filename to display: " filename

# Check if file exists and is readable
if [ ! -f "$filename" ]; then
    echo "File '$filename' does not exist."
    exit 1
fi

if [ ! -r "$filename" ]; then
    echo "File '$filename' is not readable."
    exit 1
fi

# Variables
lines_per_page=15
total_lines=$(wc -l < "$filename")
start=1

# Loop until all lines are displayed
while [ "$start" -le "$total_lines" ]; do
    # Calculate end line number
    end=$((start + lines_per_page - 1))
    if [ "$end" -gt "$total_lines" ]; then
        end=$total_lines
    fi

    # Display lines from $start to $end
    sed -n "${start},${end}p" "$filename"

    # If last page, break
    if [ "$end" -eq "$total_lines" ]; then
        break
    fi

    # Prompt user to continue
    read -p "Press Enter to continue or 'q' to quit: " input
    if [[ "$input" == "q" || "$input" == "Q" ]]; then
        echo "Exiting."
        break
    fi

    # Next batch
    start=$((end + 1))
done
