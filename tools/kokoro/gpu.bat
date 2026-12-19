@echo off
chcp 65001 >nul
cd /d "%~dp0"
echo Ставлю torch для відеокарти NVIDIA (завантаження ~2.5 ГБ, 5-15 хвилин).
echo Перед цим закрий вікно run.bat / run_us.bat, якщо воно відкрите.
pause
venv\Scripts\python -m pip uninstall -y torch
venv\Scripts\python -m pip install torch --index-url https://download.pytorch.org/whl/cu126
venv\Scripts\python -c "import torch; print('Відеокарта:', torch.cuda.get_device_name(0) if torch.cuda.is_available() else 'НЕ ЗНАЙДЕНО - онови драйвер NVIDIA')"
pause
