@echo off
chcp 65001 >nul
cd /d "%~dp0"
title Space Invaders Server

set PORT=8000

where python >nul 2>nul
if %errorlevel%==0 (
    echo Starte lokalen Server auf http://localhost:%PORT% ...
    start "" "http://localhost:%PORT%/index.html"
    python -m http.server %PORT%
    goto :eof
)

where py >nul 2>nul
if %errorlevel%==0 (
    echo Starte lokalen Server auf http://localhost:%PORT% ...
    start "" "http://localhost:%PORT%/index.html"
    py -m http.server %PORT%
    goto :eof
)

where npx >nul 2>nul
if %errorlevel%==0 (
    echo Starte lokalen Server auf http://localhost:%PORT% ...
    start "" "http://localhost:%PORT%/index.html"
    npx --yes serve -l %PORT%
    goto :eof
)

echo.
echo [FEHLER] Weder Python noch Node.js (npx) gefunden.
echo Fuer die Webcam-Steuerung braucht der Browser http://localhost.
echo Installiere kurz Python (z.B. aus dem Microsoft Store oder von python.org) und starte Start.bat erneut.
pause
