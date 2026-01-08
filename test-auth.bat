@echo off
echo Arret processus existant...
taskkill /F /IM CinemaWeb.exe 2>nul

echo Compilation...
cd /d "%~dp0CinemaWeb"
dotnet build --no-incremental -v q

echo Demarrage serveur...
start /B dotnet run --urls "http://localhost:5000" > server.log 2>&1

echo Attente demarrage...
timeout /t 5 /nobreak > nul

echo Test inscription...
curl -sS -X POST http://localhost:5000/api/register -H "Content-Type: application/json" -d "{\"username\":\"alice\",\"password\":\"test123456\",\"email\":\"alice@test.com\"}"
echo.

echo.
echo Test connexion...
curl -sS -X POST http://localhost:5000/api/login -H "Content-Type: application/json" -d "{\"username\":\"alice\",\"password\":\"test123456\"}"
echo.

echo.
echo Serveur demarre sur http://localhost:5000
echo Appuyez sur une touche pour arreter...
pause > nul

taskkill /F /IM CinemaWeb.exe 2>nul
