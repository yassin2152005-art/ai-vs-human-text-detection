@echo off
rem One click: install, download the models, start the API and open the front end.
cd /d "%~dp0"
set PY=python
where py >nul 2>nul && set PY=py -3
%PY% -c "import sys; sys.exit(sys.version_info < (3, 10))"
if errorlevel 1 (
  echo Python 3.10 or newer is needed: https://www.python.org/downloads/
  pause
  exit /b 1
)
if not exist .venv\Scripts\python.exe %PY% -m venv .venv
echo Installing packages. The first time takes several minutes...
.venv\Scripts\python.exe -m pip install -q -r api\requirements.txt
if errorlevel 1 (
  echo Installing the packages failed. See the message above.
  pause
  exit /b 1
)
.venv\Scripts\python.exe api\download_models.py
if errorlevel 1 echo Some models are missing. Starting with the ones that are ready.
.venv\Scripts\python.exe api\app.py
pause
