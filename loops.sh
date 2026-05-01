# Loop over a literal list
for fruit in apple banana mango; do
    echo "Fruit: $fruit"
done

# Loop over numbers (sequence)
for i in {1..5}; do
    echo "Number: $i"
done

# Loop like C-style (most familiar for programmers)
for ((i=0; i<5; i++)); do
    echo "Counter: $i"
done

# Loop over files
for file in /tmp/*.log; do
    echo "Processing: $file"
done

# Loop over output of a command
for pod in $(kubectl get pods -o name 2>/dev/null); do
    echo "Pod: $pod"
done

count=1
while [ $count -le 5 ]; do
    echo "Count: $count"
    count=$((count+1))
done

count=1
until [ $count -gt 3 ]; do
    echo "count: $count"
    ((count++))
done