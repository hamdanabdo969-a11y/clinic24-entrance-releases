@echo off
chcp 65001 >nul
title EntranceDemo Setup
setlocal
set "BASE=https://github.com/hamdanabdo969-a11y/clinic24-entrance-releases/releases/latest/download"
set "FINAL=EntranceDemo-Setup.exe"
echo Downloading %FINAL% ...
echo.
echo Part EntranceDemo-Setup.exe.part00
curl.exe -L -C - --retry 5 -o "EntranceDemo-Setup.exe.part00" "%BASE%/EntranceDemo-Setup.exe.part00"
if errorlevel 1 (echo Download failed: EntranceDemo-Setup.exe.part00 & pause & exit /b 1)
echo Part EntranceDemo-Setup.exe.part01
curl.exe -L -C - --retry 5 -o "EntranceDemo-Setup.exe.part01" "%BASE%/EntranceDemo-Setup.exe.part01"
if errorlevel 1 (echo Download failed: EntranceDemo-Setup.exe.part01 & pause & exit /b 1)
echo Part EntranceDemo-Setup.exe.part02
curl.exe -L -C - --retry 5 -o "EntranceDemo-Setup.exe.part02" "%BASE%/EntranceDemo-Setup.exe.part02"
if errorlevel 1 (echo Download failed: EntranceDemo-Setup.exe.part02 & pause & exit /b 1)
echo Part EntranceDemo-Setup.exe.part03
curl.exe -L -C - --retry 5 -o "EntranceDemo-Setup.exe.part03" "%BASE%/EntranceDemo-Setup.exe.part03"
if errorlevel 1 (echo Download failed: EntranceDemo-Setup.exe.part03 & pause & exit /b 1)
echo Merging parts ...
copy /b "EntranceDemo-Setup.exe.part00"+"EntranceDemo-Setup.exe.part01"+"EntranceDemo-Setup.exe.part02"+"EntranceDemo-Setup.exe.part03" "%FINAL%" >nul
if errorlevel 1 (echo Merge failed & pause & exit /b 1)
echo.
echo Done: %FINAL%
echo You can close this window.
pause
