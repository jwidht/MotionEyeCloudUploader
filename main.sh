#!/bin/bash
# main.sh

echo "███ $(date) ██"

# need to change to current folded so imports work from cron
# Get the directory where this script is located
SCRIPT_DIR="$(dirname "$0")"
#echo "Script folder: $SCRIPT_DIR"
# Change to that directory
cd "$SCRIPT_DIR" || { echo "Failed to cd to $SCRIPT_DIR"; exit 1; }

shopt -s nullglob # needed if loop finds no elements (to not processes *.txt per se as a loop entry)

source ./settings.sh
source ./check_symlink.sh
source ./ensure_folder.sh

source ./upload_files.sh
source ./cleanup_old_folders.sh #delete_if_not_today

check_symlink $SYMLINK

#echo "Processing folders inside '$SYMLINK':"

# Delete all old folders
for dir in "$SYMLINK"/*/; do
    delete_if_not_today $dir
done  

# List only subdirectories (not files or symlinks)
for dir in "$SYMLINK"/*/; do
    # Remove trailing slash and extract name
    # echo $dir # output/2025-11-03/

    # if it is empty, do nothing (it will prevent a call to ensure_folder() every 5 mins):
    if [ -z "$(ls -A $dir)" ]; then
        # echo "Directory is empty"
        continue
    # else
    #     echo "Directory is not empty"
    fi

    dir_no_slash_name="${dir%/}" #remove trailing slash
    dir_name="${dir_no_slash_name##*/}"
    # echo "Ensuring '$dir_name' exists in the cloud"  # 2025-11-03

    REMOTE_FOLDER=$REMOTE_FOLDER_BASE/$dir_name

    ensure_folder $REMOTE_FOLDER

    upload_files $dir_no_slash_name $REMOTE_FOLDER


done


