read -p "Enter the name of the text file: " filename

if [ ! -f "$filename" ]; then
    echo "Error: File '$filename' does not exist."
    exit 1
fi

vowels=$(grep -o -i '[aeiou]' "$filename" | wc -l)

spaces=$(grep -o ' ' "$filename" | wc -l)
characters=$(wc -m < "$filename")

lines=$(wc -l < "$filename")
symbols=$(grep -o '[^[:alnum:][:space:]]' "$filename" | wc -l)
echo "Analysis of file: $filename"
echo "Number of vowels      : $vowels"
echo "Number of spaces      : $spaces"
echo "Number of characters  : $characters"
echo "Number of lines       : $lines"
echo "Number of symbols     : $symbols"
