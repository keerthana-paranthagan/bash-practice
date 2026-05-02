#!/bin/bash
set -euo pipefail

# trap 'commands' SIGNAL
# Common signals: EXIT (always), ERR (on error), INT (Ctrl+C), TERM (kill)

# Create temp file
TEMP_FILE=$(mktemp)    # mktemp creates a unique temp file

# Set trap to clean up on exit (no matter what)
cleanup() {
    echo "Cleaning up..."
    rm -f "$TEMP_FILE"
    echo "Temp file removed: $TEMP_FILE"
}
trap cleanup EXIT    # run cleanup() when script exits for ANY reason

echo "Working with temp file: $TEMP_FILE"
echo "some data" > "$TEMP_FILE"
cat "$TEMP_FILE"

# Even if we hit an error here, cleanup() still runs
echo "Script complete"


# Reached end of script
# Time to exit
# Is there a trap for EXIT?
# YES
# Run cleanup()
# Exit script