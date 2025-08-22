@echo off
echo ============================================
echo  BAIXANDO GRADLE-WRAPPER CORRETO
echo ============================================
echo.

cd /d "C:\Users\taped\financial-tracking-app\organizador_financeiro\android_puro"

echo 🗑️ Removendo arquivo corrompido...
if exist "gradle\wrapper\gradle-wrapper.jar" del "gradle\wrapper\gradle-wrapper.jar"

echo.
echo 📥 Tentando múltiplas URLs para gradle-wrapper...

echo.
echo URL 1: Gradle oficial (8.4)
powershell -Command "& {[Net.ServicePointManager]::SecurityProtocol = [Net.SecurityProtocolType]::Tls12; try { Invoke-WebRequest -Uri 'https://services.gradle.org/distributions/gradle-8.4-wrapper.jar' -OutFile 'gradle\wrapper\gradle-wrapper.jar' -UseBasicParsing; Write-Host '✅ URL 1 funcionou!' } catch { Write-Host '❌ URL 1 falhou:' $_.Exception.Message } }"

if not exist "gradle\wrapper\gradle-wrapper.jar" (
    echo.
    echo URL 2: GitHub do Gradle
    powershell -Command "& {[Net.ServicePointManager]::SecurityProtocol = [Net.SecurityProtocolType]::Tls12; try { Invoke-WebRequest -Uri 'https://github.com/gradle/gradle/raw/v8.4.0/gradle/wrapper/gradle-wrapper.jar' -OutFile 'gradle\wrapper\gradle-wrapper.jar' -UseBasicParsing; Write-Host '✅ URL 2 funcionou!' } catch { Write-Host '❌ URL 2 falhou:' $_.Exception.Message } }"
)

if not exist "gradle\wrapper\gradle-wrapper.jar" (
    echo.
    echo URL 3: Gradle 8.0 (versão mais compatível)
    powershell -Command "& {[Net.ServicePointManager]::SecurityProtocol = [Net.SecurityProtocolType]::Tls12; try { Invoke-WebRequest -Uri 'https://services.gradle.org/distributions/gradle-8.0-wrapper.jar' -OutFile 'gradle\wrapper\gradle-wrapper.jar' -UseBasicParsing; Write-Host '✅ URL 3 funcionou!' } catch { Write-Host '❌ URL 3 falhou:' $_.Exception.Message } }"
)

if not exist "gradle\wrapper\gradle-wrapper.jar" (
    echo.
    echo URL 4: Espelho alternativo
    powershell -Command "& {[Net.ServicePointManager]::SecurityProtocol = [Net.SecurityProtocolType]::Tls12; try { Invoke-WebRequest -Uri 'https://maven.aliyun.com/repository/gradle-plugin/org/gradle/gradle-wrapper/8.4/gradle-wrapper-8.4.jar' -OutFile 'gradle\wrapper\gradle-wrapper.jar' -UseBasicParsing; Write-Host '✅ URL 4 funcionou!' } catch { Write-Host '❌ URL 4 falhou:' $_.Exception.Message } }"
)

echo.
echo 📏 Verificando resultado:
if exist "gradle\wrapper\gradle-wrapper.jar" (
    for %%I in (gradle\wrapper\gradle-wrapper.jar) do (
        echo Arquivo baixado: %%~zI bytes
        set /a size=%%~zI/1024
        echo Tamanho: !size! KB
        
        if %%~zI LSS 10000 (
            echo ❌ Arquivo muito pequeno - provavelmente erro
        ) else (
            echo ✅ Tamanho OK!
        )
    )
    
    echo.
    echo 🧪 Testando gradle...
    call gradlew.bat --version
    
    if %ERRORLEVEL% EQU 0 (
        echo.
        echo 🎉 GRADLE FUNCIONANDO!
        echo 🚀 Pronto para compilar APK!
        
        set /p compile="Compilar APK agora? (s/n): "
        if /i "%compile%"=="s" (
            echo.
            echo 🔧 Compilando...
            call gradlew.bat assembleDebug
            
            if exist "app\build\outputs\apk\debug\app-debug.apk" (
                echo 🎉 APK GERADO!
                start explorer "app\build\outputs\apk\debug"
            )
        )
    ) else (
        echo ❌ Gradle ainda com erro
    )
    
) else (
    echo.
    echo ❌ TODOS OS DOWNLOADS FALHARAM
    echo.
    echo 📋 SOLUÇÃO MANUAL:
    echo.
    echo 1. Baixe Android Studio: https://developer.android.com/studio
    echo 2. Instale e abra o projeto na pasta android_puro
    echo 3. Build → Build APK
    echo.
    echo OU
    echo.
    echo 1. Baixe Gradle completo: https://gradle.org/releases/
    echo 2. Extraia e copie wrapper/gradle-wrapper.jar
    echo 3. Coloque em gradle\wrapper\gradle-wrapper.jar
)

echo.
pause