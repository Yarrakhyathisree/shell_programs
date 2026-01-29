read -p "Enter the name of the text file: " filename

# Check if the file exists and is a regular file
if [ ! -f "$filename" ]; then
    echo "Error: File '$filename' does not exist."
    exit 1
fi

# Count vowels (both upper and lowercase)
vowels=$(grep -o -i '[aeiou]' "$filename" | wc -l)

# Count blank spaces
spaces=$(grep -o ' ' "$filename" | wc -l)

# Count total characters (including newlines and spaces)
characters=$(wc -m < "$filename")

# Count number of lines
lines=$(wc -l < "$filename")

# Count symbols (non-alphanumeric and non-space)
# This filters out letters, digits, and whitespace
symbols=$(grep -o '[^[:alnum:][:space:]]' "$filename" | wc -l)

# Display results
echo "Analysis of file: $filename"
echo "----------------------------"
echo "Number of vowels      : $vowels"
echo "Number of spaces      : $spaces"
echo "Number of characters  : $characters"
echo "Number of lines       : $lines"
echo "Number of symbols     : $symbols"
