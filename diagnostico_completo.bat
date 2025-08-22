@echo off
echo ============================================
echo  DIAGNOSTICO COMPLETO - ORGANIZADOR FINANCEIRO  
echo ============================================
echo.

echo 📁 VERIFICANDO ESTRUTURA DE ARQUIVOS:
echo Pasta atual: %CD%
echo.

if exist "build.gradle" (
    echo ✅ build.gradle encontrado
) else (
    echo ❌ build.gradle NÃO encontrado
)

if exist "app\build.gradle" (
    echo ✅ app\build.gradle encontrado
) else (
    echo ❌ app\build.gradle NÃO encontrado  
)

if exist "gradlew.bat" (
    echo ✅ gradlew.bat encontrado
) else (
    echo ❌ gradlew.bat NÃO encontrado
)

if exist "gradle\wrapper\gradle-wrapper.jar" (
    echo ✅ gradle-wrapper.jar encontrado
    for %%I in (gradle\wrapper\gradle-wrapper.jar) do echo    Tamanho: %%~zI bytes
) else (
    echo ❌ gradle-wrapper.jar NÃO encontrado
)

if exist "gradle\wrapper\gradle-wrapper.properties" (
    echo ✅ gradle-wrapper.properties encontrado
) else (
    echo ❌ gradle-wrapper.properties NÃO encontrado
)

echo.
echo ☕ VERIFICANDO JAVA:
java -version 2>&1
echo.
echo JAVA_HOME: %JAVA_HOME%
echo.

echo 🔧 TESTANDO GRADLEW DETALHADAMENTE:
echo Executando: gradlew.bat --version
echo.
call gradlew.bat --version

echo.
echo ============================================
echo  TESTE DE COMPILACAO SIMPLES
echo ============================================
echo.

echo Tentando: gradlew.bat tasks
call gradlew.bat tasks

echo.
echo ============================================
echo  INFORMACOES ADICIONAIS
echo ============================================
echo.

echo Conteúdo da pasta:
dir /B

echo.
echo Conteúdo gradle\wrapper:
dir gradle\wrapper /B

echo.
echo Primeiras linhas do build.gradle:
type build.gradle | more +1

echo.
pause