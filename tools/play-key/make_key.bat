@echo off
chcp 65001 >nul
cd /d "%~dp0"
set PY=
if exist "F:\Vymova\repeat-kokoro\venv\Scripts\python.exe" set PY=F:\Vymova\repeat-kokoro\venv\Scripts\python.exe
if "%PY%"=="" set PY=py
echo Встановлюю бібліотеку cryptography (один раз)...
"%PY%" -m pip install --quiet --disable-pip-version-check cryptography
if errorlevel 1 goto err
"%PY%" make_key.py kluch
pause
exit /b
:err
echo Помилка встановлення. Напишіть Claude, що показало вікно.
pause
