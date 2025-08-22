@echo off
echo ================================
echo  TESTE RAPIDO - ORGANIZADOR FINANCEIRO
echo ================================
echo.

echo 1. Verificando Java...
java -version
echo.

echo 2. Verificando se estamos na pasta certa...
if exist "build.gradle" (
    echo ✅ build.gradle encontrado
) else (
    echo ❌ build.gradle não encontrado - pasta errada?
)

if exist "app\build.gradle" (
    echo ✅ app\build.gradle encontrado  
) else (
    echo ❌ app\build.gradle não encontrado
)

echo.
echo 3. Testando gradlew...
if exist "gradlew.bat" (
    echo ✅ gradlew.bat existe
    echo Tentando executar gradlew --version...
    gradlew.bat --version
) else (
    echo ❌ gradlew.bat não existe
)

echo.
echo ================================
echo  INFORMACOES DO SISTEMA
echo ================================
echo Pasta atual: %CD%
echo JAVA_HOME: %JAVA_HOME%
echo PATH contém Java: 
where java
echo.

pause