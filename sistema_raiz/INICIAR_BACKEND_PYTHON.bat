@echo off
chcp 65001 >nul
title RAIZ Marketplace - Backend Python (FastAPI)
cls

echo ======================================================================
echo       🌿 RAIZ MARKETPLACE — BACKEND PYTHON (FASTAPI + SQLALCHEMY)
echo ======================================================================
echo.
echo  Acessando pasta do backend Python...
cd /d "%~dp0backend_python"

echo  Verificando dependências...
python -m pip install -r requirements.txt --quiet --no-warn-script-location

echo.
echo  [OK] Iniciando servidor FastAPI na porta 8000...
echo  [OK] Documentacao Swagger interativa: http://localhost:8000/docs
echo  [OK] Documentacao ReDoc: http://localhost:8000/redoc
echo.
start http://localhost:8000/docs
python main.py

pause
