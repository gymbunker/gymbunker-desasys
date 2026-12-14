@echo off
title Activando WhatsApp Bunker Gym...
color 0A
cd /d "%~dp0"

:: Asegurar Node.js en el PATH por si no esta en las variables globales
if exist "C:\Program Files\nodejs" set "PATH=%PATH%;C:\Program Files\nodejs"
if exist "C:\Program Files (x86)\nodejs" set "PATH=%PATH%;C:\Program Files (x86)\nodejs"
if exist "%APPDATA%\npm" set "PATH=%PATH%;%APPDATA%\npm"

set "NODE_CMD=node"
if exist "C:\Program Files\nodejs\node.exe" set "NODE_CMD=C:\Program Files\nodejs\node.exe"
if exist "C:\Program Files (x86)\nodejs\node.exe" set "NODE_CMD=C:\Program Files (x86)\nodejs\node.exe"

echo ==============================================================
echo       ACTIVANDO PASARELA WHATSAPP EN SEGUNDO PLANO
echo ==============================================================
echo.
echo [1/3] Cerrando instancias previas si habia alguna abierta...
taskkill /F /IM ngrok.exe /T 2>nul
for /f "tokens=5" %%a in ('netstat -aon ^| findstr :3001') do taskkill /F /PID %%a 2>nul
timeout /t 1 >nul

"%NODE_CMD%" -e "try{const v=require('./node_modules/@whiskeysockets/baileys/package.json').version;if(parseInt(v.split('.')[0],10)<7)process.exit(1)}catch(e){process.exit(1)}"
if errorlevel 1 (
  echo [INFO] Actualizando librerias de WhatsApp... aguarda un momento...
  call npm install
)

echo [2/3] Iniciando servicio en segundo plano (sin ventanas molestas)...
powershell -NoProfile -ExecutionPolicy Bypass -Command "Start-Process -FilePath '%NODE_CMD%' -ArgumentList 'run.js' -WorkingDirectory '%~dp0' -WindowStyle Hidden"
timeout /t 3 >nul

echo [3/3] Abriendo panel de WhatsApp en el navegador...
start http://localhost:3001

echo.
echo ==============================================================
echo  LISTO! La pasarela ya quedo funcionando de fondo en esta PC.
echo  Podes cerrar esta ventana sin problema, el servicio NO se corta.
echo ==============================================================
echo.
timeout /t 4
exit
