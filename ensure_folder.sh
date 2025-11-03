#!/bin/bash
# ensure_folder.sh — Create a folder  if it does not exist

# source ./settings.sh
source ./check_folder.sh
source ./create_folder.sh

ensure_folder() {
    local folder_path="$1"

    echo "ensure_folder: $folder_path"

    if check_folder "$folder_path"; then
        return 0
    else
        create_folder "$folder_path"
    fi

}

