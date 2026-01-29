echo -n "Enter the input file name: "
read infile
if [ ! -f "$infile" ]; then
    echo "File '$infile' does not exist."
    exit 1
fi
echo -n "Enter the output file name: "
read outfile
tr -d ' ' < "$infile" > "$outfile"
echo "All spaces removed. Output saved to '$outfile'."