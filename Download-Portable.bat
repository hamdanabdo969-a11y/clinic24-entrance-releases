@echo off
chcp 65001 >nul
title EntranceDemo Portable
setlocal enabledelayedexpansion
set "BASE=https://github.com/hamdanabdo969-a11y/clinic24-entrance-releases/releases/latest/download"
set "FINAL=EntranceDemo-Portable.zip"
echo Downloading %FINAL% ...
echo.
echo If the connection drops, this script resumes automatically.
echo.
echo part0: EntranceDemo-Portable.zip.part00
set /a TRY=0
:retry_part0
set /a TRY+=1
curl.exe -L -C - --retry 3 --retry-all-errors --connect-timeout 30 -o "EntranceDemo-Portable.zip.part00" "%BASE%/EntranceDemo-Portable.zip.part00"
if not errorlevel 1 goto done_part0
if errorlevel 33 if not errorlevel 34 goto done_part0
if %TRY% GEQ 100 (echo Download failed after many tries: EntranceDemo-Portable.zip.part00 & pause & exit /b 1)
echo Connection dropped. Resuming in 5 seconds, try %TRY% ...
timeout /t 5 /nobreak >nul
goto retry_part0
:done_part0
echo part1: EntranceDemo-Portable.zip.part01
set /a TRY=0
:retry_part1
set /a TRY+=1
curl.exe -L -C - --retry 3 --retry-all-errors --connect-timeout 30 -o "EntranceDemo-Portable.zip.part01" "%BASE%/EntranceDemo-Portable.zip.part01"
if not errorlevel 1 goto done_part1
if errorlevel 33 if not errorlevel 34 goto done_part1
if %TRY% GEQ 100 (echo Download failed after many tries: EntranceDemo-Portable.zip.part01 & pause & exit /b 1)
echo Connection dropped. Resuming in 5 seconds, try %TRY% ...
timeout /t 5 /nobreak >nul
goto retry_part1
:done_part1
echo part2: EntranceDemo-Portable.zip.part02
set /a TRY=0
:retry_part2
set /a TRY+=1
curl.exe -L -C - --retry 3 --retry-all-errors --connect-timeout 30 -o "EntranceDemo-Portable.zip.part02" "%BASE%/EntranceDemo-Portable.zip.part02"
if not errorlevel 1 goto done_part2
if errorlevel 33 if not errorlevel 34 goto done_part2
if %TRY% GEQ 100 (echo Download failed after many tries: EntranceDemo-Portable.zip.part02 & pause & exit /b 1)
echo Connection dropped. Resuming in 5 seconds, try %TRY% ...
timeout /t 5 /nobreak >nul
goto retry_part2
:done_part2
echo part3: EntranceDemo-Portable.zip.part03
set /a TRY=0
:retry_part3
set /a TRY+=1
curl.exe -L -C - --retry 3 --retry-all-errors --connect-timeout 30 -o "EntranceDemo-Portable.zip.part03" "%BASE%/EntranceDemo-Portable.zip.part03"
if not errorlevel 1 goto done_part3
if errorlevel 33 if not errorlevel 34 goto done_part3
if %TRY% GEQ 100 (echo Download failed after many tries: EntranceDemo-Portable.zip.part03 & pause & exit /b 1)
echo Connection dropped. Resuming in 5 seconds, try %TRY% ...
timeout /t 5 /nobreak >nul
goto retry_part3
:done_part3
echo part4: EntranceDemo-Portable.zip.part04
set /a TRY=0
:retry_part4
set /a TRY+=1
curl.exe -L -C - --retry 3 --retry-all-errors --connect-timeout 30 -o "EntranceDemo-Portable.zip.part04" "%BASE%/EntranceDemo-Portable.zip.part04"
if not errorlevel 1 goto done_part4
if errorlevel 33 if not errorlevel 34 goto done_part4
if %TRY% GEQ 100 (echo Download failed after many tries: EntranceDemo-Portable.zip.part04 & pause & exit /b 1)
echo Connection dropped. Resuming in 5 seconds, try %TRY% ...
timeout /t 5 /nobreak >nul
goto retry_part4
:done_part4
echo Merging parts ...
copy /b "EntranceDemo-Portable.zip.part00"+"EntranceDemo-Portable.zip.part01"+"EntranceDemo-Portable.zip.part02"+"EntranceDemo-Portable.zip.part03"+"EntranceDemo-Portable.zip.part04" "%FINAL%" >nul
if errorlevel 1 (echo Merge failed & pause & exit /b 1)
echo.
echo Done: %FINAL%
echo You can close this window.
pause
