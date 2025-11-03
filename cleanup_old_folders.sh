#!/bin/bash
# cleanup_old_folders.sh — Delete folders not matching today's date

is_today() {
    local folder_name="$1"

    # Get current date in YYYY-MM-DD format
    local today=$(date +"%Y-%m-%d")

    # Compare folder name with today's date
    if [ "$folder_name" = "$today" ]; then
        #echo "✓ Keep: '$folder_name' (matches today's date: $today)"
        return 0  # It's today → keep it
    else
        #echo "✗ Delete: '$folder_name' (today is $today)"
        return 1  # Not today → delete
    fi
}

delete_if_not_today() {
    local folder_path="$1"

    # Extract folder name (basename)
    local folder_name=$(basename "$folder_path")

    # Validate input: must be exactly YYYY-MM-DD
    if [[ ! "$folder_name" =~ ^[0-9]{4}-[0-9]{2}-[0-9]{2}$ ]]; then
        echo "WARNING: Invalid format: '$folder_name' (expected YYYY-MM-DD)"
        return 0
    fi

    # Check if it's today
    if is_today "$folder_name"; then
        return 0  # Do nothing
    else
        # Attempt to delete the folder
        echo -n "Deleting old folder $folder_path..."
        if rm -rf "$folder_path"; then
            echo "✓ Ok"
            return 0
        else
            echo "✗ Failed to delete (permissions?)"
            return 1
        fi
    fi
}

# Uncomment below to test (for debugging)
# delete_if_not_today "/path/to/your/folder/2025-10-31"
# delete_if_not_today "/path/to/your/folder/2025-11-03"
