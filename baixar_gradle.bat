@echo off
echo ================================================
echo  BAIXANDO GRADLE WRAPPER - ORGANIZADOR FINANCEIRO
echo ================================================
echo.

echo 📥 Criando diretorio gradle\wrapper...
if not exist "gradle\wrapper" mkdir "gradle\wrapper"

echo 📥 Baixando gradle-wrapper.jar...
powershell -Command "& {[Net.ServicePointManager]::SecurityProtocol = [Net.SecurityProtocolType]::Tls12; try { Invoke-WebRequest -Uri 'https://repo1.maven.org/maven2/org/gradle/gradle-wrapper/8.4/gradle-wrapper-8.4.jar' -OutFile 'gradle\wrapper\gradle-wrapper.jar' -UseBasicParsing; Write-Host '✅ Download concluido!' } catch { Write-Host '❌ Erro no download. Tentando URL alternativa...'; Invoke-WebRequest -Uri 'https://services.gradle.org/distributions/gradle-8.4-bin.zip' -OutFile 'gradle-temp.zip' -UseBasicParsing; Expand-Archive 'gradle-temp.zip' -Force; Copy-Item 'gradle-8.4\lib\gradle-wrapper-8.4.jar' 'gradle\wrapper\gradle-wrapper.jar'; Remove-Item 'gradle-temp.zip', 'gradle-8.4' -Recurse -Force; Write-Host '✅ Gradle wrapper extraido!' } }"

if exist "gradle\wrapper\gradle-wrapper.jar" (
    echo ✅ gradle-wrapper.jar baixado com sucesso!
    
    echo.
    echo 🔧 Testando gradlew...
    call gradlew.bat --version
    
    if %ERRORLEVEL% EQU 0 (
        echo ✅ Gradle funcionando!
        echo.
        echo 🚀 Agora execute:
        echo .\gradlew.bat assembleDebug
        echo.
        echo Ou execute: instalar_simples.bat
    ) else (
        echo ❌ Erro ao testar gradle
    )
) else (
    echo ❌ Falha no download do gradle-wrapper.jar
    echo.
    echo Solucoes alternativas:
    echo 1. Instale Android Studio
    echo 2. Baixe manualmente: https://repo1.maven.org/maven2/org/gradle/gradle-wrapper/8.4/gradle-wrapper-8.4.jar
    echo 3. Salve como: gradle\wrapper\gradle-wrapper.jar
)

echo.
pause