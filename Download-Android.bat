@echo off
chcp 65001 >nul
title EntranceDemo Android
setlocal enabledelayedexpansion
set "BASE=https://github.com/hamdanabdo969-a11y/clinic24-entrance-releases/releases/latest/download"
set "FINAL=EntranceDemo-Android.apk"
echo Downloading %FINAL% ...
echo.
echo If the connection drops, this script resumes automatically.
echo.
echo part0: EntranceDemo-Android.apk
set /a TRY=0
:retry_part0
set /a TRY+=1
curl.exe -L -C - --retry 3 --retry-all-errors --connect-timeout 30 -o "EntranceDemo-Android.apk" "%BASE%/EntranceDemo-Android.apk"
if not errorlevel 1 goto done_part0
if errorlevel 33 if not errorlevel 34 goto done_part0
if %TRY% GEQ 100 (echo Download failed after many tries: EntranceDemo-Android.apk & pause & exit /b 1)
echo Connection dropped. Resuming in 5 seconds, try %TRY% ...
timeout /t 5 /nobreak >nul
goto retry_part0
:done_part0
echo.
echo Done: %FINAL%
echo You can close this window.
pause
