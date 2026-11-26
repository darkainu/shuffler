#!/bin/bash

# Exit immediately if a command fails
set -e

echo "Shuffling and renaming MP3 files..."

# Step 1: Remove any old numeric prefixes (e.g., "01_", "05_") if you run this more than once
for file in [0-9][0-9]_*.mp3; do
    [ -f "$file" ] || continue
    # Strip the first 3 characters (the number and underscore)
    mv -- "$file" "${file#*_}"
done

# Step 2: Create a randomized list of all mp3 files and assign a padded number
counter=1
find . -maxdepth 1 -name "*.mp3" -print0 | shuf -z | while IFS= read -r -d '' file; do
    # Extract just the filename without the './' path
    filename=$(basename "$file")
    
    # Format counter to always be two digits with a leading zero (01, 02, ..., 91)
    printf -v prefix "%02d_" "$counter"
    
    # New filename with the shuffled prefix
    newname="${prefix}${filename}"
    
    mv -- "$filename" "$newname"
    echo "[$counter] Renamed: $filename -> $newname"
    
    ((counter++))
done

echo "Shuffle complete! Your USB player will now play them in random order."