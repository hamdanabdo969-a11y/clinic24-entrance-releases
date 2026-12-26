@echo off
chcp 65001 >nul
title EntranceDemo Android
setlocal
set "BASE=https://github.com/hamdanabdo969-a11y/clinic24-entrance-releases/releases/latest/download"
echo Downloading EntranceDemo-Android.apk ...
echo.
curl.exe -L -C - --retry 5 -o "EntranceDemo-Android.apk" "%BASE%/EntranceDemo-Android.apk"
if errorlevel 1 (echo Download failed & pause & exit /b 1)
echo.
echo Done: EntranceDemo-Android.apk
pause
