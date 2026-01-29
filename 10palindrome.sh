#!/bin/bash

# Read string from user
read -p "Enter a string: " str

# Get length of string
len=${#str}
rev_str=""

# Reverse the string manually
for (( i=$len-1; i>=0; i-- ))
do
    rev_str="$rev_str${str:$i:1}"
done

# Check palindrome
if [ "$str" = "$rev_str" ]; then
    echo "Yes, '$str' is a palindrome."
else
    echo "No, '$str' is not a palindrome."
fi
