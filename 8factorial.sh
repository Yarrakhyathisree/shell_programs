echo -n "Enter a non-negative integer: "
read num

# Check if input is a non-negative integer
if ! [[ "$num" =~ ^[0-9]+$ ]]; then
    echo "Error: Please enter a non-negative integer."
    exit 1
fi

factorial=1

# Calculate factorial using a loop
for (( i=2; i<=num; i++ ))
do
    factorial=$((factorial * i))
done

echo "Factorial of $num is: $factorial"
