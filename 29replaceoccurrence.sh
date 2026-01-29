# Check arguments
if [ $# -ne 3 ]; then
    echo "Usage: $0 <string> <char_to_replace> <replacement_string>"
    exit 1
fi

s="$1"
c="$2"
chr="$3"

# Validate that 'c' is a single character
if [ ${#c} -ne 1 ]; then
    echo "Error: The character to replace must be a single character."
    exit 1
fi

# Count occurrences of 'c'
count=$(grep -o "$c" <<< "$s" | wc -l)

# Replace occurrences
result="${s//${c}/$chr}"

# Output
echo "Modified string: $result"
echo "Number of replacements: $count"
