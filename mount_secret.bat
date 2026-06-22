@echo off
:: --- CONFIGURATION ---
set REMOTE_NAME=Terabox_Secret
set DRIVE_LETTER=S:
set R_PATH=.\rclone.exe
:: ---------------------

echo Mounting ENCRYPTED drive %REMOTE_NAME% to %DRIVE_LETTER%...
echo Files inside this drive are encrypted BEFORE being sent to Terabox.

:: Run the mount in the background
start "" %R_PATH% mount %REMOTE_NAME%: %DRIVE_LETTER% --vfs-cache-mode full --no-console --log-file mount_log_secret.txt --log-level INFO

echo.
echo The secret drive is mounting. You can close this window now.
echo It will appear as the %DRIVE_LETTER% drive in File Explorer.
timeout /t 5
