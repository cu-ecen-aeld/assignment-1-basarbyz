#!/bin/sh

# 1) Accept and validate arguments
# $# represents the number of arguments. We expect exactly 2.
if [ "$#" -ne 2 ]; then
    echo "Error: Two arguments required. Usage: $0 <writefile> <writestr>"
    exit 1
fi

writefile=$1
writestr=$2

# 2) Extract the directory path from the full file path
# dirname returns the path component of the filename
writedir=$(dirname "$writefile")

# 3) Create the directory path if it doesn't exist
# mkdir -p creates parent directories as needed and does not error if they exist
if ! mkdir -p "$writedir"; then
    echo "Error: Could not create directory path $writedir"
    exit 1
fi

# 4) Create or overwrite the file with the provided string
# The > operator overwrites the file if it exists or creates it if it doesn't
if ! echo "$writestr" > "$writefile"; then
    echo "Error: Could not create or write to file $writefile"
    exit 1
fi

# Exit with success (0) if everything worked
exit 0