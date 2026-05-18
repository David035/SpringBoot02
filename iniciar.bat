@echo off
REM Script para ejecutar el CRUD de Usuarios
REM Asegúrate de que Java esté instalado y disponible en PATH

echo ============================================
echo CRUD Usuarios - Spring Boot + MySQL
echo ============================================
echo.

REM Verificar que Java está instalado
java -version >nul 2>&1
if errorlevel 1 (
    echo ERROR: Java no está instalado o no está en PATH
    echo Descarga Java desde: https://adoptium.net/
    pause
    exit /b 1
)

echo ✓ Java detectado correctamente
echo.

REM Verificar que Gradle tiene permisos de ejecución
if not exist "gradlew.bat" (
    echo ERROR: gradlew.bat no encontrado
    echo Asegúrate de estar en el directorio correcto del proyecto
    pause
    exit /b 1
)

echo ✓ Gradle encontrado
echo.

REM Limpiar y compilar
echo Compilando el proyecto...
call gradlew clean build -x test

if errorlevel 1 (
    echo ERROR: La compilación falló
    pause
    exit /b 1
)

echo.
echo ✓ Compilación exitosa
echo.

REM Pausa para que el usuario pueda ver los mensajes
echo Iniciando la aplicación...
echo La aplicación estará disponible en: http://localhost:8080
echo.
pause

REM Ejecutar la aplicación
call gradlew bootRun

pause

