get_timestamp() {
    echo "$(date '+%Y-%m-%d %H:%M:%S')"   # echo = "return" a string
}

timestamp=$(get_timestamp)    # capture the echoed output
echo "Time: $timestamp"

# For success/failure, use return codes:
is_file_valid() {
    local file="$1"
    [ -f "$file" ] && [ -r "$file" ]    # returns 0 if both true, 1 if not
}

if is_file_valid "/etc/hosts"; then
    echo "File is valid!"
fi


#Bash functions DO NOT return strings directly 
#They PRINT (echo) and we capture it 