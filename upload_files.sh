#!/bin/bash
# upload_files.sh — Upload all files from a local folder to Yandex Disk

# Source dependencies
source ./settings.sh
source ./upload_file.sh  # Contains the upload_file() function
source ./remove_file.sh # removing uploaded file

upload_files() {
    local local_folder="$1"    # Local folder to scan
    local dest_folder="$2"    # Destination folder on Yandex Disk

    # Validate input
    if [ ! -d "$local_folder" ]; then
        echo "Error: Local folder not found: $local_folder"
        return 1
    fi

    echo "Uploading from $local_folder to cloud folder: $dest_folder"

    # Counter for successful uploads
    local success_count=0
    local total_count=0

    # Enumerate files (not directories)
    for file in "$local_folder"/*; do
        # Skip if it's a directory
        if [ -d "$file" ]; then
            echo "Skipping directory: $(basename "$file")"
            continue
        fi

        # Skip if not a regular file
        if [ ! -f "$file" ]; then
            echo "Skipping non-file: $(basename "$file")"
            continue
        fi

        total_count=$((total_count + 1))

        echo -n "Uploading $(basename "$file"): "
        # Call upload_file function
        upload_file "$file" "$dest_folder"

        if [ $? -eq 0 ]; then
            remove_local_file "$file"
            success_count=$((success_count + 1))
        else
            echo "Failed to upload $(basename "$file")"
        fi
    done

    # Final summary
    echo
    echo "=== Upload Summary ==="
    echo "Total files scanned: $total_count"
    echo "Successfully uploaded: $success_count"
    echo "Failed: $((total_count - success_count))"

    return $((total_count - success_count))  # Return number of failures
}

# Uncomment below to test directly (for debugging)
# upload_files "/path/to/local/folder" "MotionEye/2025-11-03"
