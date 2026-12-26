@echo off
chcp 65001 >nul
title EntranceDemo Portable
setlocal
set "BASE=https://github.com/hamdanabdo969-a11y/clinic24-entrance-releases/releases/latest/download"
set "FINAL=EntranceDemo-Portable.zip"
echo Downloading %FINAL% ...
echo.
echo Part EntranceDemo-Portable.zip.part00
curl.exe -L -C - --retry 5 -o "EntranceDemo-Portable.zip.part00" "%BASE%/EntranceDemo-Portable.zip.part00"
if errorlevel 1 (echo Download failed: EntranceDemo-Portable.zip.part00 & pause & exit /b 1)
echo Part EntranceDemo-Portable.zip.part01
curl.exe -L -C - --retry 5 -o "EntranceDemo-Portable.zip.part01" "%BASE%/EntranceDemo-Portable.zip.part01"
if errorlevel 1 (echo Download failed: EntranceDemo-Portable.zip.part01 & pause & exit /b 1)
echo Part EntranceDemo-Portable.zip.part02
curl.exe -L -C - --retry 5 -o "EntranceDemo-Portable.zip.part02" "%BASE%/EntranceDemo-Portable.zip.part02"
if errorlevel 1 (echo Download failed: EntranceDemo-Portable.zip.part02 & pause & exit /b 1)
echo Part EntranceDemo-Portable.zip.part03
curl.exe -L -C - --retry 5 -o "EntranceDemo-Portable.zip.part03" "%BASE%/EntranceDemo-Portable.zip.part03"
if errorlevel 1 (echo Download failed: EntranceDemo-Portable.zip.part03 & pause & exit /b 1)
echo Part EntranceDemo-Portable.zip.part04
curl.exe -L -C - --retry 5 -o "EntranceDemo-Portable.zip.part04" "%BASE%/EntranceDemo-Portable.zip.part04"
if errorlevel 1 (echo Download failed: EntranceDemo-Portable.zip.part04 & pause & exit /b 1)
echo Merging parts ...
copy /b "EntranceDemo-Portable.zip.part00"+"EntranceDemo-Portable.zip.part01"+"EntranceDemo-Portable.zip.part02"+"EntranceDemo-Portable.zip.part03"+"EntranceDemo-Portable.zip.part04" "%FINAL%" >nul
if errorlevel 1 (echo Merge failed & pause & exit /b 1)
echo.
echo Done: %FINAL%
echo You can close this window.
pause
