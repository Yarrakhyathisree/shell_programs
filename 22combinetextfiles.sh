if [ "$#" -ne 3 ]; then
    echo "Usage: $0 file1.txt file2.txt file3.txt"
    exit 1
fi

# Input files
file1=$1
file2=$2
file3=$3

# Output file
output_file="combined_output.txt"

# Check if input files exist
for file in "$file1" "$file2" "$file3"; do
    if [ ! -f "$file" ]; then
        echo "Error: File '$file' does not exist."
        exit 1
    fi
done

# Combine the files in the given order
cat "$file1" "$file2" "$file3" > "$output_file"

# Display word count of the output file
word_count=$(wc -w < "$output_file")
echo "Files combined into: $output_file"
echo "Total word count: $word_count"
