@echo off
chcp 65001 >nul
cd /d "%~dp0"
title Space Invaders Server

set "PORT="

where python >nul 2>nul
if %errorlevel%==0 (
    for /f "usebackq delims=" %%i in (`python -c "import socket; exec('for p in list(range(8000,8100))+[0]:\n s=socket.socket()\n try:\n  s.bind((\'127.0.0.1\',p));print(s.getsockname()[1]);s.close();break\n except OSError:\n  s.close()')"`) do set "PORT=%%i"
    if not defined PORT set "PORT=8080"
    echo Freier Port gefunden: %PORT%
    echo Starte lokalen Server auf http://127.0.0.1:%PORT% ...
    start "" /b cmd /c "timeout /t 2 /nobreak >nul & start "" "http://127.0.0.1:%PORT%/index.html""
    python -m http.server %PORT% --bind 127.0.0.1
    pause
    goto :eof
)

where py >nul 2>nul
if %errorlevel%==0 (
    for /f "usebackq delims=" %%i in (`py -c "import socket; exec('for p in list(range(8000,8100))+[0]:\n s=socket.socket()\n try:\n  s.bind((\'127.0.0.1\',p));print(s.getsockname()[1]);s.close();break\n except OSError:\n  s.close()')"`) do set "PORT=%%i"
    if not defined PORT set "PORT=8080"
    echo Freier Port gefunden: %PORT%
    echo Starte lokalen Server auf http://127.0.0.1:%PORT% ...
    start "" /b cmd /c "timeout /t 2 /nobreak >nul & start "" "http://127.0.0.1:%PORT%/index.html""
    py -m http.server %PORT% --bind 127.0.0.1
    pause
    goto :eof
)

where npx >nul 2>nul
if %errorlevel%==0 (
    for /f "usebackq delims=" %%i in (`node -e "const s=require('net').createServer();s.listen(0,'127.0.0.1',()=>{console.log(s.address().port);s.close();});"`) do set "PORT=%%i"
    if not defined PORT set "PORT=8080"
    echo Freier Port gefunden: %PORT%
    echo Starte lokalen Server auf http://127.0.0.1:%PORT% ...
    start "" /b cmd /c "timeout /t 2 /nobreak >nul & start "" "http://127.0.0.1:%PORT%/index.html""
    npx --yes serve -l tcp://127.0.0.1:%PORT%
    pause
    goto :eof
)

echo.
echo [FEHLER] Weder Python noch Node.js (npx) gefunden.
echo Fuer die Webcam-Steuerung braucht der Browser http://127.0.0.1.
echo Installiere kurz Python (z.B. aus dem Microsoft Store oder von python.org) und starte Start.bat erneut.
pause
