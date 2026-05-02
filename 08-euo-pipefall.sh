#!/bin/bash


# echo "-u related"

# echo "Deploying to $ENVIRONMENT"
# echo""
# echo "with -u"
# set -u

# echo "Deploying to $ENVIRONMENT"
# echo""
# echo "-e related"
# echo "Start"
# rm /fake/file
# echo "Still running..."

# echo""
# echo "with -e"
# set -e
# echo "Start"
# rm /fake/file
# echo "Still running..."

# echo ""

#!/bin/bash
#!/bin/bash

echo "Without pipefail:"
cat missing.txt | true
echo "Exit code: $?"

echo ""
echo "With pipefail:"
set -o pipefail
cat missing.txt | true
echo "Exit code: $?"