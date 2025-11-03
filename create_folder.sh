#!/bin/bash
# create_folder.sh — Create a folder on Yandex Disk

source ./settings.sh

create_folder() {
    local folder_path="$1"

    echo "Trying to create $folder_path"

    RESPONSE=$(curl -s -X PUT \
        -H "Authorization: OAuth $OAUTH_TOKEN" \
        "$BASE_API_URL?path=$folder_path" )

    HTTP_STATUS=$(curl -s -o /dev/null -w "%{http_code}" \
        -H "Authorization: OAuth $OAUTH_TOKEN" \
        "$BASE_API_URL?path=$folder_path")

    if [ "$HTTP_STATUS" == "200" ] || [ "$HTTP_STATUS" == "409" ]; then
        echo "✓ Folder created: $folder_path"
        return 0
    else
        echo "Error creating (HTTP $HTTP_STATUS): $folder_path"
        echo "Response from API: $RESPONSE"
        return $HTTP_STATUS
    fi
}
