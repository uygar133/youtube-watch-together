@echo off
chcp 65001 > nul

echo [1/3] Bağımlılıklar yükleniyor (npm install)...
call npm install
if errorlevel 1 (
    echo npm install sırasında bir hata oluştu!
    pause
    exit /b
)

echo.
echo [2/3] Sunucu başlatılıyor (node server.js)...
start cmd /k "node server.js"

echo.
echo [3/3] Ngrok tüneli açılıyor (ngrok http 3000)...
ngrok http 3000

pause