@echo off
title PRELIM ASP CLEARANCE SIR NORMS
cd /d "%~dp0"

set IE=%ProgramFiles%\IIS Express\iisexpress.exe
if not exist "%IE%" set IE=%ProgramFiles(x86)%\IIS Express\iisexpress.exe

if not exist "%IE%" (
  echo IIS Express not found.
  echo Install first: D:\Installers\iisexpress_amd64_en-US.msi
  echo Then run this bat again.
  pause
  exit /b 1
)

echo Starting site at http://localhost:8080/Login.aspx
echo Demo login: joshua / 1234
echo Press Ctrl+C to stop.
echo.
start "" "http://localhost:8080/Login.aspx"
"%IE%" /path:"%~dp0" /port:8080 /clr:v4.0
pause
