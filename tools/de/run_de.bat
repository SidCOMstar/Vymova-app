@echo off
chcp 65001 >nul
cd /d "%~dp0"
if not exist venv\Scripts\python.exe (
  echo Перший запуск: встановлюю Piper. 2-5 хвилин, потрібен інтернет.
  py -3.12 -m venv venv
  if errorlevel 1 (
    echo.
    echo Не знайшов Python 3.12. Встанови його з python.org і запусти знову.
    pause
    exit /b 1
  )
  venv\Scripts\python -m pip install --upgrade pip
)
venv\Scripts\python -c "import piper_tts, soundfile" 2>nul || venv\Scripts\python -m pip install piper-tts soundfile
venv\Scripts\python make_audio_de.py %*
if errorlevel 1 (
  pause
  exit /b 1
)
venv\Scripts\python pack_de.py
echo.
echo Готово. Напиши Claude в чаті, що звуки записано.
pause
