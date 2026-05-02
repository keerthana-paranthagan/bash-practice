#!/bin/bash
# Arguments demo
echo "Script name: $0"
echo "First arg: $1"
echo "Second arg: $2"
echo "All args: $@"
echo "Number of args: $#"

# Loop over ALL arguments
for arg in "$@"; do
    echo "  Processing: $arg"
done


# $0 → ./script.sh (the script itself)
# $1 → apple
# $2 → banana
# $@ → apple banana cherry (all args, each as separate word — ALWAYS use with double quotes: "$@")
# $# → 3 (three arguments)