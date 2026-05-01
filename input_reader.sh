#!/bin/bash
# Script: 02_input_reader.sh
# Purpose: Demonstrate all forms of read + validation

echo "=== User Information Collector ==="
echo ""

# Basic read
read -p "Full name: " full_name

# Read with timeout (10 seconds)
read -t 10 -p "Favourite language (10s to answer): " fav_lang
if [ $? -ne 0 ]; then
    fav_lang="Bash (you ran out of time!)"
fi

# Silent read (for passwords)
read -s -p "Enter a secret: " secret
echo ""    # read -s doesn't print newline, so we add one

# Read into array (multiple values at once)
echo "Enter 3 favourite tools (space-separated): "
read -a tools    #reads as array

# Display everything
echo ""
echo "=== Summary ==="
echo "Name: $full_name"
echo "Language: $fav_lang"
echo "Secret length: ${#secret} characters"    # ${#var} = length of variable
echo "Tools: ${tools[0]}, ${tools[1]}, ${tools[2]}"

exit 0