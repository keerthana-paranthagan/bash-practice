read -p "Enter the number: " NUM

if [ $NUM -gt 10 ]
then
    echo "Greater than 10"
elif [ $NUM -eq 10 ]
then
    echo "equal to 10"
else
    echo "less than 10"
fi

if [ -f "test.txt" ]
then
    echo "File exists"
else
    echo "File not found"
fi