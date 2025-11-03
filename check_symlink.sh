#!/bin/bash
# check_symlink.sh

# source ./settings.sh

check_symlink() {
    local symlink_name="$1"

    # echo -n "checking symlink '$symlink_name' exists and points ot a folder..."

    # Check if the link exists and is a directory
    if [ ! -L "$symlink_name" ]; then
        echo "Error: '$LINK' is not a symbolic link."
        exit 1
    fi

    if [ ! -d "$symlink_name" ]; then
        echo "Error: The target of '$LINK' is not a directory or doesn't exist."
        exit 1
    fi

    # echo "Ok"

    # return 0
}