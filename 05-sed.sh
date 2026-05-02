#!/bin/bash

echo "Creating sample file..."
cat <<EOF > sample.txt
Hello World
hello world
This is a test file
Error: something failed
DEBUG: ignore this
Visit https://old-url.com for info
APP_VERSION=1.0
Line 8
Line 9
Line 10
EOF

echo ""
echo "=== Original File ==="
cat sample.txt

# 1. Replace FIRST occurrence
echo ""
echo "=== Replace FIRST 'hello' with 'Hi' ==="
sed 's/hello/Hi/' sample.txt

# 2. Replace ALL occurrences (global)
echo ""
echo "=== Replace ALL 'hello' with 'Hi' (global) ==="
sed 's/hello/Hi/g' sample.txt

# 3. Case insensitive replace
echo ""
echo "=== Case insensitive replace (hello → Hi) ==="
sed 's/hello/Hi/gi' sample.txt

# 4. Delete lines containing 'DEBUG'
echo ""
echo "=== Delete lines containing DEBUG ==="
sed '/DEBUG/d' sample.txt

# 5. Print only lines 5 to 8
echo ""
echo "=== Print lines 5 to 8 ==="
sed -n '5,8p' sample.txt

# 6. Replace URL using different delimiter
echo ""
echo "=== Replace URL ==="
sed 's|https://old-url.com|https://new-url.com|g' sample.txt

# 7. In-place update (modifies file)
echo ""
echo "=== Updating APP_VERSION in file ==="
NEW_VERSION="2.0"
sed -i "s/APP_VERSION=.*/APP_VERSION=$NEW_VERSION/" sample.txt

echo ""
echo "=== File AFTER in-place update ==="
cat sample.txt
echo ""
echo "-n demo"
sed '2p' sample.txt
echo ""
sed -n '2p' sample.txt
echo ""
echo "unique and sort"
cat sample.txt | sort | uniq -c | sort -rn 