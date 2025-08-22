@echo off
echo ============================================
echo  CORRIGINDO GRADLE-WRAPPER - ORGANIZADOR
echo ============================================
echo.

cd /d "C:\Users\taped\financial-tracking-app\organizador_financeiro\android_puro"
echo Pasta: %CD%
echo.

echo 🗑️ Removendo gradle-wrapper.jar corrompido...
if exist "gradle\wrapper\gradle-wrapper.jar" (
    del "gradle\wrapper\gradle-wrapper.jar"
    echo ✅ Arquivo corrompido removido
) else (
    echo ℹ️ Arquivo não existia
)

echo.
echo 📥 Baixando gradle-wrapper.jar funcional...
echo URL: https://repo1.maven.org/maven2/org/gradle/gradle-wrapper/8.4/gradle-wrapper-8.4.jar

powershell -Command "& {[Net.ServicePointManager]::SecurityProtocol = [Net.SecurityProtocolType]::Tls12; try { Invoke-WebRequest -Uri 'https://repo1.maven.org/maven2/org/gradle/gradle-wrapper/8.4/gradle-wrapper-8.4.jar' -OutFile 'gradle\wrapper\gradle-wrapper.jar' -UseBasicParsing; Write-Host '✅ Download bem-sucedido!' } catch { Write-Host '❌ Erro no download:' $_.Exception.Message } }"

echo.
echo 📏 Verificando tamanho do arquivo:
if exist "gradle\wrapper\gradle-wrapper.jar" (
    for %%I in (gradle\wrapper\gradle-wrapper.jar) do (
        set /a size=%%~zI/1024
        echo Tamanho: %%~zI bytes (aproximadamente !size! KB)
        
        if %%~zI LSS 10000 (
            echo ❌ Arquivo muito pequeno - ainda corrompido
        ) else (
            echo ✅ Tamanho OK - arquivo válido
        )
    )
) else (
    echo ❌ Arquivo não foi baixado
    echo.
    echo 📋 DOWNLOAD MANUAL:
    echo 1. Abra: https://repo1.maven.org/maven2/org/gradle/gradle-wrapper/8.4/gradle-wrapper-8.4.jar
    echo 2. Baixe e RENOMEIE para: gradle-wrapper.jar
    echo 3. Coloque em: gradle\wrapper\gradle-wrapper.jar
    echo.
    pause
    exit /b 1
)

echo.
echo 🧪 Testando gradle corrigido...
call gradlew.bat --version

if %ERRORLEVEL% EQU 0 (
    echo.
    echo ✅ GRADLE FUNCIONANDO!
    echo 🚀 Agora pode compilar o APK:
    echo.
    echo gradlew.bat clean
    echo gradlew.bat assembleDebug
    echo.
    
    set /p compile="Compilar APK agora? (s/n): "
    if /i "%compile%"=="s" (
        echo.
        echo 🔧 Compilando APK...
        call gradlew.bat clean
        call gradlew.bat assembleDebug
        
        if exist "app\build\outputs\apk\debug\app-debug.apk" (
            echo.
            echo 🎉 APK COMPILADO COM SUCESSO!
            echo 📁 Abrindo pasta do APK...
            start explorer "app\build\outputs\apk\debug"
        )
    )
    
) else (
    echo ❌ Gradle ainda com erro
    echo Tente baixar manualmente o gradle-wrapper.jar
)

echo.
pause