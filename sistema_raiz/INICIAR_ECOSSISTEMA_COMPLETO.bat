@echo off
chcp 65001 >nul
title RAIZ Marketplace (v5.0) - Central do Ecossistema Consolidado
cls

:MENU
cls
echo ============================================================================
echo        🌿 RAIZ MARKETPLACE DE PLANTAS E JARDINAGEM — VERSÃO 5.0 🌿
echo        CENTRAL DE EXECUÇÃO REPRODUZÍVEL (UC, UP, UE e UA + API REST)
echo ============================================================================
echo.
echo  Escolha uma opcao para iniciar ou validar:
echo.
echo  [1] Iniciar Ecossistema Completo: Backend Python (FastAPI :8000) + Web (:3000)
echo  [2] Iniciar Backend Spring Boot (Java :8080) + Frontend Web (:3000)
echo  [3] Executar Suite de 12 Testes Automatizados (RBAC, CRUDs, E2E e Dashboard)
echo  [4] Abrir Painel Administrativo (UA) e Portal Central no Navegador
echo  [5] Abrir Documento Final Consolidado (Versao 5.0 - PDF/HTML)
echo  [6] Abrir Documentacao Interativa da API REST (Swagger / ReDoc)
echo  [7] Sair
echo.
echo ============================================================================
set /p OPCAO="Digite a opcao desejada (1-7): "

if "%OPCAO%"=="1" goto OPCAO_PYTHON
if "%OPCAO%"=="2" goto OPCAO_SPRING
if "%OPCAO%"=="3" goto OPCAO_TESTES
if "%OPCAO%"=="4" goto OPCAO_ADMIN
if "%OPCAO%"=="5" goto OPCAO_DOC_V5
if "%OPCAO%"=="6" goto OPCAO_SWAGGER
if "%OPCAO%"=="7" goto FIM

echo Opcao invalida!
timeout /t 2 >nul
goto MENU

:OPCAO_PYTHON
cls
echo Iniciando Backend Python (FastAPI v5.0) na porta 8000...
start "RAIZ Backend Python (8000)" cmd /k "cd /d %~dp0backend_python && python -m pip install -r requirements.txt --quiet && python main.py"
echo Iniciando Servidor Web (Porta 3000)...
start "RAIZ Web Frontend (3000)" cmd /k "cd /d %~dp0..\RAIZ_Planta_Market_v2_Completo && INICIAR_PROJETO.bat"
goto FIM

:OPCAO_SPRING
cls
echo Iniciando Backend Spring Boot na porta 8080...
start "RAIZ Backend Spring Boot (8080)" cmd /k "cd /d %~dp0backend_spring && mvn spring-boot:run"
echo Iniciando Servidor Web (Porta 3000)...
start "RAIZ Web Frontend (3000)" cmd /k "cd /d %~dp0..\RAIZ_Planta_Market_v2_Completo && INICIAR_PROJETO.bat"
goto FIM

:OPCAO_TESTES
cls
echo Executando os 12 Casos de Teste Automatizados (CT-01 a CT-12)...
cd /d "%~dp0backend_python"
python test_backend.py
echo.
pause
goto MENU

:OPCAO_ADMIN
cls
echo Abrindo Portal Central e Painel Administrativo (UA)...
start "" "%~dp0..\RAIZ_Planta_Market_v2_Completo\index.html"
start "" "%~dp0..\RAIZ_Planta_Market_v2_Completo\admin\index.html"
goto MENU

:OPCAO_DOC_V5
cls
echo Abrindo Documento Final Consolidado (Versao 5.0)...
if exist "%~dp0..\RAIZ_Documento_Final_Consolidado_v5.0.pdf" (
    start "" "%~dp0..\RAIZ_Documento_Final_Consolidado_v5.0.pdf"
)
start "" "%~dp0..\DOCUMENTO_FINAL_CONSOLIDADO_V5.html"
goto MENU

:OPCAO_SWAGGER
cls
echo Abrindo documentacao Swagger...
start http://localhost:8000/docs
start http://localhost:8000/redoc
goto MENU

:FIM
exit
