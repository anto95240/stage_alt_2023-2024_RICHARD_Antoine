@echo off
setlocal
set "PROJECT_ROOT=%~dp0"

if /I "%~1"=="backend" goto run_backend
if /I "%~1"=="frontend" goto run_frontend

cd /d "%PROJECT_ROOT%"
where python >nul 2>nul
if errorlevel 1 (
    echo Python is not installed or is not on PATH. Install Python 3.11 or newer.
    goto failed
)
where npm >nul 2>nul
if errorlevel 1 (
    echo Node.js and npm are not installed or are not on PATH.
    goto failed
)

if not exist ".venv\Scripts\python.exe" (
    echo Creating the Python virtual environment...
    python -m venv .venv
    if errorlevel 1 goto failed
)

".venv\Scripts\python.exe" -c "import django, rest_framework, corsheaders, djoser, colorfield, PIL, pymysql" >nul 2>nul
if errorlevel 1 (
    echo Installing Python dependencies...
    ".venv\Scripts\python.exe" -m pip install -r requirements.txt
    if errorlevel 1 goto failed
)

if not exist "font_side\node_modules" (
    echo Installing frontend dependencies...
    pushd "%PROJECT_ROOT%font_side"
    call npm install
    if errorlevel 1 goto failed
    popd
)

if not defined DB_ENGINE set "DB_ENGINE=sqlite"
echo Moteur de base de donnees : %DB_ENGINE%
if /I not "%DB_ENGINE%"=="sqlite" if /I not "%DB_ENGINE%"=="mysql" (
    echo DB_ENGINE must be set to sqlite or mysql.
    goto failed
)

netstat -ano | findstr ":8000" | findstr "LISTENING" >nul
if not errorlevel 1 (
    echo Le port 8000 est deja utilise. Fermez le serveur Django deja lance puis reessayez.
    goto failed
)
netstat -ano | findstr ":5173" | findstr "LISTENING" >nul
if not errorlevel 1 (
    echo Le port 5173 est deja utilise. Fermez le serveur frontend deja lance puis reessayez.
    goto failed
)

echo Initialisation de la base de donnees...
pushd "%PROJECT_ROOT%back_side"
"%PROJECT_ROOT%.venv\Scripts\python.exe" manage.py migrate --noinput
if errorlevel 1 goto failed
popd

echo Demarrage du backend et du frontend...
start "EduCool Backend" "%ComSpec%" /k ""%PROJECT_ROOT%start.bat" backend"
start "EduCool Frontend" "%ComSpec%" /k ""%PROJECT_ROOT%start.bat" frontend"
echo.
echo Ouvrez http://localhost:5173 dans votre navigateur.
echo Gardez les deux fenetres serveur ouvertes. Ctrl+C dans chacune pour arreter.
exit /b 0

:run_backend
pushd "%PROJECT_ROOT%back_side"
"%PROJECT_ROOT%.venv\Scripts\python.exe" manage.py runserver 127.0.0.1:8000
exit /b %ERRORLEVEL%

:run_frontend
pushd "%PROJECT_ROOT%font_side"
call npm run dev -- --host 127.0.0.1
exit /b %ERRORLEVEL%

:failed
echo.
echo Le demarrage a echoue. Lisez l'erreur ci-dessus puis consultez le README.md.
pause
exit /b 1
