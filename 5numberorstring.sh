read -p "Enter input: " input

# Check if input is a number using regex
if [[ $input =~ ^-?[0-9]+([.][0-9]+)?$ ]]; then
    echo "It is a number."
else
    echo "It is a string."
fi
