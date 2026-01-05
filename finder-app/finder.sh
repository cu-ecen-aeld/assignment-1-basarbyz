#!/bin/sh

if [ "$#" -ne 2 ]; then
  echo "Error"
  exit 1
fi

filesdir=$1
searchstr=$2

# Verify that filesdir represents a directory
if [ ! -d "$filesdir" ]; then
    echo "Error: Path '$filesdir' is not a directory on the filesystem."
    exit 1
fi

# Calculate X: Number of files in the directory and all subdirectories
# find -type f searches for regular files recursively
# wc -l counts the number of lines (files) in that list
X=$(find "$filesdir" -type f | wc -l)

# Calculate Y: Number of matching lines across all files
# grep -r recursively searches for the string within the directory
Y=$(grep -r "$searchstr" "$filesdir" | wc -l)

# 5) Print final result message
echo "The number of files are $X and the number of matching lines are $Y"