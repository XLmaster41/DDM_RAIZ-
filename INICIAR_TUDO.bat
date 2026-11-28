@echo off
setlocal
cd /d "%~dp0"
title RAIZ - Inicializador Completo
echo ==============================================
echo RAIZ Marketplace - Inicializando componentes
echo 1. API FastAPI / SQLite  : http://127.0.0.1:8000/docs
echo 2. Frontend web          : http://127.0.0.1:3000/index.html
echo 3. CRUD online / offline: http://127.0.0.1:3000/dados/index.html
echo ==============================================
echo.
if not exist "sistema_raiz\backend_python\INICIAR_BACKEND.bat" (
    echo Falta a pasta sistema_raiz\backend_python.
    pause
    exit /b 1
)
if not exist "RAIZ_Planta_Market_v2_Completo\INICIAR_PROJETO.bat" (
    echo Falta a pasta RAIZ_Planta_Market_v2_Completo.
    pause
    exit /b 1
)
start "RAIZ Backend" /D "%~dp0sistema_raiz\backend_python" cmd /k INICIAR_BACKEND.bat
call "RAIZ_Planta_Market_v2_Completo\INICIAR_PROJETO.bat"
