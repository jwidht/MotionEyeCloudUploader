# MotionEyeCloudUploader

Used to upload files from MotionEye folder on Raspberry Pi to Yandex Disk

**Hardware:**

`# cat /proc/device-tree/model`

Raspberry Pi Zero W Rev 1.1

**Installed OS:**

`# uname -a`

Linux meye-03bc6231 4.19.83 #1 Sat Jun 6 14:23:22 UTC 2020 armv6l GNU/Linux

**MotionEye configuration:**

On your Raspberry Pi:

```
mkdir /tmp/Camera1/
chmod 777 /tmp/Camera1
```

In the UI, setup your camera so that when motion is detected, images or videos are writted to:

/tmp/Camera1/

I intentionally write into the memory (tmpfs) to prevent hitting sdcard to avoid it's needless wear and tear. But it is up to you.

You can check the size of your memory:

`df -h `

The shell scriprts are developed on a Windows machine and copied to Raspberry Pi using upload.bat which calls upload.ps1 which calls scp from PowerShell

for this to work, you need to change configuration at the top of upload.ps1 file:

```
# Configuration
$RASP_IP = "192.168.8.226"      # the address of Raspberry Pi on your network
$RASP_LOGIN = "admin"           # the login
$REMOTE_PATH = "/data/gdrive/"  # the target folder on Raspberry Pi (where you want to place the *.sh scripts)
```

Also, you need to create the settings.sh file:

```
#!/bin/bash
# settings.sh — Global configuration

OAUTH_TOKEN="your yandex disk token here"
REMOTE_FOLDER_BASE="MotionEye" # cloud folder where you uploded media from Raspberry Pi. It should exist

BASE_API_URL=https://cloud-api.yandex.net/v1/disk/resources

#the name of the softlink that points to output folder ( /tmp/Camera1 ). You should create the symlink using
# ln -s /tmp/Camera1 output

SYMLINK=output
```

On your Raspberry Pi:

`mkdir /data/gdrive/`

Then on Windows, run upload.bat (you can double click on it to run it) to upload all shell files (*.sh) to your Raspberry, folder /data/gdrve

Then on your Raspberry, run

```
cd /data/gdrive/
chmod +x *.sh
dos2unix *.sh
ln -s /tmp/Camera1 output
```

Now you can test upload by running:

`./main.sh`

It will look inside /tmp/Camera1 and upload all folders with files from there to the cloud.If uploading is successful, it deletes the original file on Raspberry Pi to save space.

To setup a periodic upload, create a cron job:

`crontab -e`

add the following line to run the job eveery 5 minutes:

*/5 * * * * /data/gdrive/main.sh >> /tmp/Camera1/cron.log 2>&1

`crontab -l`

*/5 * * * * /data/gdrive/main.sh >> /tmp/Camera1/cron.log 2>&1
