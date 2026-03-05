@echo off
echo === Compilador de RaidPlugin ===
echo.

REM Verificar Maven
where mvn >nul 2>nul
if %ERRORLEVEL% NEQ 0 (
    echo ERROR: Maven no esta instalado.
    echo.
    echo Para instalarlo:
    echo   1. Descarga Maven desde: https://maven.apache.org/download.cgi
    echo   2. Descomprime y agrega a PATH
    echo.
    pause
    exit /b 1
)

echo [OK] Maven encontrado
echo.
echo Compilando plugin...
call mvn clean package

if %ERRORLEVEL% EQU 0 (
    echo.
    echo [OK] Compilacion exitosa!
    echo.
    echo El archivo JAR esta en:
    echo    -^> target\RaidPlugin-1.0.0.jar
    echo.
    echo Proximos pasos:
    echo    1. Copia el JAR a tu carpeta plugins/
    echo    2. Reinicia tu servidor
    echo    3. Configura el config.yml
    echo.
) else (
    echo.
    echo [ERROR] Fallo la compilacion
    echo Revisa los mensajes de error arriba
    echo.
)

pause
