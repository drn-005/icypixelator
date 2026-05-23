@echo off
cls
cd /d %~dp0
setlocal enabledelayedexpansion
title YOUR TITLE HERE
color 0A

set "ZIP_URL=https://drive.usercontent.google.com/download?id=1_w3xtMFD7Hr8IPfm6vltd9P2vaOZvfWN&confirm=t&export=download"
REM make sure the URL is a direct download and NOT a preview page
set "ZIP_NAME=FolderTest.zip"
set "NOTE_NAME=Note.txt"

REM you dont need these call/echo commands if you want

call :typewriter "CUSTOM TEXT 1"
call :typewriter "CUSTOM TEXT 2"
call :typewriter "CUSTOM TEXT 3"
call :typewriter "CUSTOM TEXT 4"
echo.
echo MORE OPTIONAL TEXT
echo MORE OPTIONAL TEXT

powershell -Command "[Net.ServicePointManager]::SecurityProtocol = [Net.SecurityProtocolType]::Tls12; Write-Host 'INITIATING DATA TRANSFER...' -ForegroundColor Cyan; Start-BitsTransfer -Source '%ZIP_URL%' -Destination '%ZIP_NAME%'"

echo.
call :typewriter "CUSTOM TEXT 5"
call :typewriter "CUSTOM TEXT 6"
call :typewriter "CUSTOM TEXT 7"
call :typewriter "CUSTOM TEXT 8"

powershell -Command "Expand-Archive -Path '%ZIP_NAME%' -DestinationPath '%USERPROFILE%\Desktop\FolderName'"

REM everything from here...

(
echo ======================================================
echo                optional note
echo ======================================================
echo.
echo this is an example of the optional note you can include
echo.
echo ------------------------------------------------------
echo close this window to open the bundled program
echo ------------------------------------------------------
) > "%NOTE_NAME%"

REM optional color change
color 0D
call :typewriter "CUSTOM TEXT 9"
start /wait notepad.exe "%NOTE_NAME%"

del /f /q "%NOTE_NAME%"
REM ...up to here can be deleted for noteless.
start "" "%USERPROFILE%\Desktop\FolderName\boomroll.exe"
REM this part is optional to make it instantly open once the notepad file is closed. make sure this matches!
exit

:typewriter
set "str=%~1"
for /L %%i in (0,1,100) do (
    set "char=!str:~%%i,1!"
    if "!char!"=="" echo. & goto :eof
    <nul set /p "=!char!"
    if "!char!"==" " (
        ping -n 1 -w 1 127.0.0.1 >nul
    ) else (
        ping -n 1 -w 30 127.0.0.1 >nul
    )
)
goto :eof
