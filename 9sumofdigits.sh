echo -n "Enter a non-negative integer: "
read num

# Validate input (only digits)
if ! [[ "$num" =~ ^[0-9]+$ ]]; then
    echo "Error: Please enter a valid non-negative integer."
    exit 1
fi

sum=0

# Loop through each digit
for (( i=0; i<${#num}; i++ )); do
    digit=${num:i:1}
    sum=$((sum + digit))
done

echo "Sum of digits of $num is: $sum"
