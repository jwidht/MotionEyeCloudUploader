#!/bin/bash
# check_folder.sh — Check if a folder exists on Yandex Disk

source ./settings.sh

check_folder() {
    local folder_path="$1"
    #echo "Checking folder: $folder_path"

    HTTP_STATUS=$(curl -s -o /dev/null -w "%{http_code}" \
        -H "Authorization: OAuth $OAUTH_TOKEN" \
        "$BASE_API_URL?path=$folder_path")

    if [ "$HTTP_STATUS" == "200" ]; then
        #echo "✓ Folder exists: $folder_path"
        return 0
    elif [ "$HTTP_STATUS" == "404" ]; then
        #echo "✗ Folder not found: $folder_path"
        return 1
    else
        echo "API Error (HTTP $HTTP_STATUS) in check_folder: $folder_path"
        return $HTTP_STATUS  # or exit 1 if you prefer
    fi
}
