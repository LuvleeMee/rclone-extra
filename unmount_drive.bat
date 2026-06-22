@echo off
echo Stopping Rclone and unmounting drives...

:: This kills any running rclone process
taskkill /f /im rclone.exe >nul 2>&1

if %errorlevel% equ 0 (
    echo.
    echo Drive unmounted successfully.
) else (
    echo.
    echo No running rclone process found.
)

pause
