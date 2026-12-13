@echo off
cd /d "%~dp0"
title Batta - Korean dictation (close this window to stop)

if not exist "index.html" (
  echo [!] index.html was not found next to start.bat.
  echo     Put start.bat and index.html in the same folder, then try again.
  pause
  exit /b 1
)

set "PY="
where py >nul 2>nul && set "PY=py"
if not defined PY ( python --version >nul 2>nul && set "PY=python" )
if not defined PY (
  echo [!] Python is not installed.
  echo     The Microsoft Store will open. Install "Python", then run start.bat again.
  start "" "ms-windows-store://search/?query=python"
  pause
  exit /b 1
)

echo The app will open in your browser: http://localhost:8000/
echo Keep this window open while you practice. Close it to stop.
echo.
start "" /min powershell -NoProfile -WindowStyle Hidden -Command "Start-Sleep -Seconds 2; Start-Process 'http://localhost:8000/'"
%PY% -m http.server 8000 --bind 127.0.0.1
echo.
echo [!] The server stopped. If another start.bat window is open, close it and try again.
pause
