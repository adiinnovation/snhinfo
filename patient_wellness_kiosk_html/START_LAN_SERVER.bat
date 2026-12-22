@echo off
title CarePoint Patient Wellness Kiosk - LAN
cd /d "%~dp0"
echo Starting static HTML kiosk server...
echo.
echo Find this computer's IP address by running ipconfig in another Command Prompt.
echo Other devices on the same Wi-Fi/LAN can open http://YOUR-IP:8080
echo Keep this window open.
py -m http.server 8080 --bind 0.0.0.0
pause
