@echo off
chcp 65001 >nul
cd /d "%~dp0"
title Space Invaders Server

set "PORT="

where python >nul 2>nul
if %errorlevel%==0 goto :use_python

where py >nul 2>nul
if %errorlevel%==0 goto :use_py

where npx >nul 2>nul
if %errorlevel%==0 goto :use_npx

echo.
echo [FEHLER] Weder Python noch Node.js (npx) gefunden.
echo Fuer die Webcam-Steuerung braucht der Browser http://127.0.0.1.
echo Installiere kurz Python (z.B. aus dem Microsoft Store oder von python.org) und starte Start.bat erneut.
pause
goto :eof

:use_python
for /f "delims=" %%i in ('python -c "import socket; s=socket.socket(); s.bind(('127.0.0.1', 0)); print(s.getsockname()[1]); s.close()"') do set "PORT=%%i"
if not defined PORT goto :port_error
echo Freier Port gefunden: %PORT%
echo Starte lokalen Server auf http://127.0.0.1:%PORT% ...
start "" /b cmd /c "timeout /t 2 /nobreak >nul & start "" "http://127.0.0.1:%PORT%/index.html""
python -m http.server %PORT% --bind 127.0.0.1
pause
goto :eof

:use_py
for /f "delims=" %%i in ('py -c "import socket; s=socket.socket(); s.bind(('127.0.0.1', 0)); print(s.getsockname()[1]); s.close()"') do set "PORT=%%i"
if not defined PORT goto :port_error
echo Freier Port gefunden: %PORT%
echo Starte lokalen Server auf http://127.0.0.1:%PORT% ...
start "" /b cmd /c "timeout /t 2 /nobreak >nul & start "" "http://127.0.0.1:%PORT%/index.html""
py -m http.server %PORT% --bind 127.0.0.1
pause
goto :eof

:use_npx
for /f "delims=" %%i in ('node -e "const s=require('net').createServer();s.listen(0,'127.0.0.1',()=>{console.log(s.address().port);s.close();});"') do set "PORT=%%i"
if not defined PORT goto :port_error
echo Freier Port gefunden: %PORT%
echo Starte lokalen Server auf http://127.0.0.1:%PORT% ...
start "" /b cmd /c "timeout /t 2 /nobreak >nul & start "" "http://127.0.0.1:%PORT%/index.html""
npx --yes serve -l tcp://127.0.0.1:%PORT%
pause
goto :eof

:port_error
echo [FEHLER] Konnte keinen freien Port ermitteln.
pause
