@echo off
chcp 65001 >nul
cd /d "%~dp0"
venv\Scripts\python pack_us.py
pause
