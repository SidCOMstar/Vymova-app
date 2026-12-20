@echo off
chcp 65001 >nul
cd /d "%~dp0"
if not exist venv\Scripts\python.exe (
  echo Перший запуск: встановлюю Piper для німецьких голосів. 2-5 хвилин, потрібен інтернет.
  py -3.12 -m venv venv
  if errorlevel 1 (
    echo.
    echo Не знайшов Python 3.12. Встанови його з python.org і запусти знову.
    pause
    exit /b 1
  )
  venv\Scripts\python -m pip install --upgrade pip
  venv\Scripts\python -m pip install piper-tts
)
venv\Scripts\python samples_de.py
echo.
echo Відкриваю папку з прикладами...
explorer "%~dp0samples_de"
pause
