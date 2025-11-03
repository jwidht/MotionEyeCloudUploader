#!/bin/bash
# upload_file.sh — Upload file to Yandex Disk (no overwrite)

source ./settings.sh

upload_file() {
    local local_file="$1"
    local dest_folder="$2"
    local filename=$(basename "$local_file")
    local remote_path="${dest_folder}/${filename}"

    echo "Checking if '${remote_path}' exists on Yandex Disk..."

    # Step 1: Check if file already exists
    HTTP_STATUS=$(curl -s -o /dev/null -w "%{http_code}" \
        -H "Authorization: OAuth $OAUTH_TOKEN" \
        "${BASE_API_URL}?path=${remote_path}")

    if [ "$HTTP_STATUS" == "200" ]; then
        echo "Skipping: File already exists (not overwriting): ${remote_path}"
        return 0 # or could use 2 as Custom code for "already exists"
    elif [ "$HTTP_STATUS" == "404" ]; then
        echo "File not found on Yandex Disk. Proceeding to upload..."
    else
        echo "Unexpected HTTP status while checking: $HTTP_STATUS"
        return $HTTP_STATUS
    fi

    # Step 2: Upload the file (only if it didn't exist)
    echo -n "Uploading '${local_file}' to Yandex Disk folder: '${dest_folder}'..."
    # echo "Remote path: ${remote_path}"

     # Step 2: Get upload link from Yandex Disk
    UPLOAD_INFO=$(curl -s \
        -H "Authorization: OAuth $OAUTH_TOKEN" \
        "${BASE_API_URL}/upload?path=${remote_path}&overwrite=false")

    # echo $UPLOAD_INFO

    # UPLOAD_STATUS=$(curl -s -o /dev/null -w "%{http_code}" \
    #     -H "Authorization: OAuth $OAUTH_TOKEN" \
    #     "${BASE_API_URL}/upload?path=${remote_path}")


    # if [ "$UPLOAD_STATUS" != "200" ]; then
    #     echo "✗ Failed to get upload link (HTTP $UPLOAD_STATUS)"
    #     echo "Response: $UPLOAD_INFO"
    #     return $UPLOAD_STATUS
    # fi

    # Extract the upload URL (naive parsing — works for simple cases)
    # Look for "href":"https://..." in the JSON response
    UPLOAD_URL=$(echo "$UPLOAD_INFO" | grep -o '"href":"[^"]*"' | cut -d'"' -f4)
    #echo -n "Got upload URL:"
    #echo $UPLOAD_URL

    if [ -z "$UPLOAD_URL" ]; then
        echo "✗ Could not extract upload URL from response, got ($UPLOAD_URL)"
        echo "Raw response: $UPLOAD_INFO"
        return 1
    fi

    # Step 3: Upload file to the provided URL
    RESPONSE=$(curl -s -w "\nHTTP_STATUS:%{http_code}" \
        -X PUT \
        --upload-file "$local_file" \
        "$UPLOAD_URL")

    #echo $RESPONSE

    # Extract status from the end of the response
    UPLOAD_HTTP=$(echo "$RESPONSE" | grep -o "HTTP_STATUS:[0-9]*" | cut -d: -f2)
    # Remove the status line from the response
    # RESPONSE=$(echo "$RESPONSE" | sed '/HTTP_STATUS:/d')


    if [ "$UPLOAD_HTTP" == "201" ] || [ "$UPLOAD_HTTP" == "200" ]; then
        echo "✓ Ok" # File uploaded successfully: ${remote_path}"
        return 0
    else
        echo "✗ Upload failed (HTTP $UPLOAD_HTTP)"
        echo "Response: $RESPONSE"
        return $UPLOAD_HTTP
    fi
}
