name="Global name"
test_function(){
    local name="local name"
    echo "Inside function name: $name"
}
test_function
echo "Outside function name: $name"