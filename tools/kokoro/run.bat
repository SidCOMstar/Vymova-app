@echo off
chcp 65001 >nul
cd /d "%~dp0"
if not exist venv\Scripts\python.exe (
  echo Перший запуск: встановлюю Kokoro. Це 5-15 хвилин, потрібен інтернет.
  py -3.12 -m venv venv
  if errorlevel 1 (
    echo.
    echo Не знайшов Python 3.12. Встанови його з python.org і запусти знову.
    pause
    exit /b 1
  )
  venv\Scripts\python -m pip install --upgrade pip
  venv\Scripts\python -m pip install torch --index-url https://download.pytorch.org/whl/cpu
  venv\Scripts\python -m pip install kokoro soundfile
)
venv\Scripts\python make_audio.py %*
pause
