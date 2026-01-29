# --- Part 1: String Concatenation ---
echo "### String Concatenation ###"

read -p "Enter the first string: " str1
read -p "Enter the second string: " str2

result="$str1$str2"
length=${#result}

echo "Concatenated String: $result"
echo "Length of the Resultant String: $length"
echo "*********"

# --- Part 2: Simple Calculator ---
echo "### Simple Calculator ###"

read -p "Enter first number: " num1
read -p "Enter second number: " num2

echo "Choose operation: +  -  *  /"
read -p "Enter operation: " op

case $op in
    +)
        result=$((num1 + num2))
        ;;
    -)
        result=$((num1 - num2))
        ;;
    \*)
        result=$((num1 * num2))
        ;;
    /)
        if [ "$num2" -eq 0 ]; then
            echo "Error: Division by zero"
            exit 1
        fi
        result=$((num1 / num2))
        ;;
    *)
        echo "Invalid operation"
        exit 1
        ;;
esac

echo "Result: $result"
