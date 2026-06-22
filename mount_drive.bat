@echo off
:: --- CONFIGURATION ---
set REMOTE_NAME=Terabox
set DRIVE_LETTER=Z:
set R_PATH=.\rclone.exe
:: ---------------------

echo Mounting %REMOTE_NAME% to %DRIVE_LETTER% in the background...

:: The --no-console flag hides the window
:: We use 'start' to run it as a separate process
start "" %R_PATH% mount %REMOTE_NAME%: %DRIVE_LETTER% --vfs-cache-mode full --no-console --log-file mount_log.txt --log-level INFO

echo.
echo The drive is mounting. You can close this window now.
echo Use 'unmount_drive.bat' if you need to remove the drive.
timeout /t 5
