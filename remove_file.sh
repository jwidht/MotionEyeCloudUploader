#!/bin/bash
# remove_file.sh — Function to safely remove a local file

remove_local_file() {
    local file_path="$1"

    echo -n "remove_local_file($file_path)..."

    # Check if argument is provided
    if [ -z "$file_path" ]; then
        echo "✗ Error: No file path provided"
        return 1
    fi

    # Check if file exists
    if [ ! -e "$file_path" ]; then
        echo "✗ Error: File not found: $file_path"
        return 2
    fi

    # Check if it's a regular file (not a directory/symlink)
    if [ ! -f "$file_path" ]; then
        echo "✗ Error: Not a regular file: $file_path"
        return 3
    fi

    # Attempt to remove
    if rm -f "$file_path"; then
        echo "✓ Ok"
        return 0
    else
        echo "✗ Failed to remove: $file_path (permissions?)"
        return 4
    fi
}

# Uncomment below to test directly (for debugging)
# remove_local_file "/path/to/your/file.txt"
