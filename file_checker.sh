#!/bin/bash
# Script: 03_file_checker.sh
# Purpose: Check various properties of a file

read -p "Enter the full path of a file to check: " filepath

echo ""
echo "=== File Check Report for: $filepath ==="

# Check if it exists
if [ -e "$filepath" ]; then
    echo "[EXISTS] File found"
else
    echo "[MISSING] File does not exist"
    exit 1
fi

# Check if it's a regular file
if [ -f "$filepath" ]; then
    echo "[TYPE] Regular file"
fi

# Check if it's a directory
if [ -d "$filepath" ]; then
    echo "[TYPE] Directory"
fi

# Check permissions
if [ -r "$filepath" ]; then echo "[PERM] Readable"; fi
if [ -w "$filepath" ]; then echo "[PERM] Writable"; fi
if [ -x "$filepath" ]; then echo "[PERM] Executable"; fi

# Get file size
file_size=$(du -sh "$filepath" 2>/dev/null | cut -f1)
echo "[SIZE] $file_size"

# Get last modified time
last_modified=$(stat -c "%y" "$filepath" 2>/dev/null | cut -d'.' -f1)
echo "[MODIFIED] $last_modified"

exit 0