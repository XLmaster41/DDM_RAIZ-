@echo off
chcp 65001 >nul
title RAIZ Marketplace - Backend Spring Boot (Java)
cls

echo ======================================================================
echo       🌿 RAIZ MARKETPLACE — BACKEND SPRING BOOT (JAVA + JPA + H2)
echo ======================================================================
echo.
echo  Acessando pasta do backend Spring Boot...
cd /d "%~dp0backend_spring"

echo  Verificando se o Maven (mvn) está disponível no sistema...
where mvn >nul 2>&1
if %ERRORLEVEL% EQU 0 (
    echo  [OK] Apache Maven detectado!
    echo  Iniciando aplicação Spring Boot na porta 8080...
    echo  [OK] Swagger UI: http://localhost:8080/swagger-ui.html
    echo  [OK] Console H2: http://localhost:8080/h2-console
    start http://localhost:8080/swagger-ui.html
    mvn spring-boot:run
) else (
    echo  [AVISO] O comando 'mvn' nao foi encontrado no PATH global.
    echo  Tentando compilar e rodar via Gradle ou verificar instalacao do JDK...
    where java >nul 2>&1
    if %ERRORLEVEL% EQU 0 (
        echo  [OK] Java detectado:
        java -version
        echo.
        echo  Instale o Apache Maven ou configure o Maven Wrapper para executar diretamente.
    ) else (
        echo  [ERRO] Nem o Maven nem o Java foram detectados no PATH.
        echo  Certifique-se de ter o JDK 17+ instalado no computador.
    )
)

pause
