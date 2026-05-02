# Define an array
fruits=("apple" "banana" "mango" "grape")
servers=("web01" "web02" "db01" "cache01")

# Access elements (index starts at 0)
echo "${fruits[0]}"          # apple
echo "${fruits[2]}"          # mango
echo "${fruits[-1]}"         # grape (last element, negative index)

# All elements
echo "${fruits[@]}"          # apple banana mango grape
echo "${fruits[*]}"          # same but treated as one string when quoted

# Length of array
echo "${#fruits[@]}"         # 4

# Add an element
fruits+=("kiwi")             # append to array

# Loop over array
for fruit in "${fruits[@]}"; do
    echo "  - $fruit"
done

# Loop with index
for i in "${!fruits[@]}"; do
    echo "  $i: ${fruits[$i]}"
done

# Real DevOps use:
servers=("app-01" "app-02" "app-03")
for server in "${servers[@]}"; do
    echo "Deploying to $server..."
    # ssh $server "sudo systemctl restart myapp"
done