read -p "Enter the name of the text file: " filename

# Check if file exists and is a regular file
if [ ! -f "$filename" ]; then
    echo "Error: File '$filename' does not exist."
    exit 1
fi

# Count articles (case-insensitive, word boundaries)
count_a=$(grep -oiw '\ba\b' "$filename" | wc -l)
count_an=$(grep -oiw '\ban\b' "$filename" | wc -l)
count_the=$(grep -oiw '\bthe\b' "$filename" | wc -l)

# Total articles
total=$((count_a + count_an + count_the))

# Display results
echo "Article count in file: $filename"
echo "-------------------------------"
echo "a   : $count_a"
echo "an  : $count_an"
echo "the : $count_the"
echo "-------------------------------"
echo "Total articles: $total"
