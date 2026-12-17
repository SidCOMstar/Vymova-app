@echo off
chcp 65001 >nul
cd /d "%~dp0"
set PY=
if exist "F:\Vymova\repeat-kokoro\venv\Scripts\python.exe" set PY=F:\Vymova\repeat-kokoro\venv\Scripts\python.exe
if "%PY%"=="" set PY=py
"%PY%" export_secrets.py kluch
pause
