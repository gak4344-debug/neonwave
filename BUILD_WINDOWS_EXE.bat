@echo off
chcp 65001 >nul
echo ===================================================
echo   NEONWAVE - Сборка Windows EXE (Electron Builder)
echo ===================================================
echo.

where node >nul 2>nul
if %errorlevel% neq 0 (
    echo [ОШИБКА] Node.js не найден! Установите Node.js LTS с https://nodejs.org/
    pause
    exit /b 1
)

echo [1/2] Установка зависимостей (npm install)...
call npm install
if %errorlevel% neq 0 (
    echo [ОШИБКА] Не удалось установить зависимости.
    pause
    exit /b 1
)

echo [2/2] Сборка установщика и portable .exe...
call npm run build:win
if %errorlevel% neq 0 (
    echo [ОШИБКА] Ошибка сборки .exe.
    pause
    exit /b 1
)

echo.
echo [ГОТОВО] Файлы .exe находятся в папке: dist-win\
if exist dist-win explorer dist-win
pause
