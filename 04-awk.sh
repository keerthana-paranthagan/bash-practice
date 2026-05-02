# awk 'pattern { action }' file

# Print specific columns:
ps aux | awk '{print $1, $2}'      # print column 1 (user) and column 2 (PID)
df -h | awk '{print $1, $5}'       # disk device and usage percentage
df -h | awk '{print $1, $5}' | column -t
# Print lines matching a condition:
ps aux | awk '$3 > 50 {print $1, $2, $3}'   # processes using >50% CPU

# awk variables:
# $0 = entire line
# $1, $2, $3... = individual fields
# NR = current line number
# NF = number of fields in current line
# FS = field separator (default: whitespace)

# Change field separator (useful for CSV, /etc/passwd):
awk -F: '{print $1, $3}' /etc/passwd    # -F: uses : as separator
                                         # prints username and UID

# Print last field:
echo "one two three" | awk '{print $NF}'    # prints: three

# Print header line + filtered lines:
df -h | awk 'NR==1 || $5 > "80%"'    # header OR disks over 80% full