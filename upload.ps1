# upload.ps1

# Configuration
$RASP_IP = "192.168.8.226"
$RASP_LOGIN = "admin"
$REMOTE_PATH = "/data/gdrive/"

# Source files
$LOCAL_FILES = "*.sh"

# Build SCP command
$SCP_COMMAND = "scp $LOCAL_FILES ${RASP_LOGIN}@${RASP_IP}:${REMOTE_PATH}"


Write-Host "Running: $SCP_COMMAND"
Write-Host "..."

# Execute command
Invoke-Expression $SCP_COMMAND

# Check result
if ($LASTEXITCODE -eq 0) {
    Write-Host "Files uploaded successfully!" -ForegroundColor Green
} else {
    Write-Host "Upload failed (exit code: $LASTEXITCODE)" -ForegroundColor Red
}
