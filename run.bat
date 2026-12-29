@echo off
title Saqi Digital Agency - Development Server
cd /d "%~dp0"
echo ==========================================================
echo   Starting Saqi Digital Agency Development Server...
echo ==========================================================
start http://localhost:8080/
powershell -NoProfile -ExecutionPolicy Bypass -File "%~dp0serve.ps1"
pause
