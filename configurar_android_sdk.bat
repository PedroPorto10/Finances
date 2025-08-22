@echo off
echo ============================================
echo  CONFIGURANDO ANDROID SDK - ORGANIZADOR
echo ============================================
echo.

cd /d "C:\Users\taped\financial-tracking-app\organizador_financeiro\android_puro"

echo 📁 Criando estrutura do Android SDK...
set SDK_PATH=C:\Users\%USERNAME%\AppData\Local\Android\Sdk
echo SDK Path: %SDK_PATH%

if not exist "%SDK_PATH%" mkdir "%SDK_PATH%"

echo.
echo 📥 Baixando Android Command Line Tools...
echo URL: https://dl.google.com/android/repository/commandlinetools-win-9477386_latest.zip

powershell -Command "& {[Net.ServicePointManager]::SecurityProtocol = [Net.SecurityProtocolType]::Tls12; try { Invoke-WebRequest -Uri 'https://dl.google.com/android/repository/commandlinetools-win-9477386_latest.zip' -OutFile 'android-tools.zip' -UseBasicParsing; Write-Host '✅ Download concluído!' } catch { Write-Host '❌ Erro no download:' $_.Exception.Message } }"

if exist "android-tools.zip" (
    echo.
    echo 📦 Extraindo Android Tools...
    powershell -Command "Expand-Archive -Path 'android-tools.zip' -DestinationPath '%SDK_PATH%' -Force"
    
    echo ✅ Android SDK básico configurado!
    
    echo.
    echo 🧪 Testando compilação...
    call gradlew.bat assembleDebug
    
    if exist "app\build\outputs\apk\debug\app-debug.apk" (
        echo.
        echo 🎉 APK COMPILADO COM SUCESSO!
        echo 📁 Abrindo pasta...
        start explorer "app\build\outputs\apk\debug"
    ) else (
        echo ❌ APK não foi gerado
        echo.
        echo 💡 RECOMENDAÇÃO: Use Android Studio
        echo É mais confiável e já vem com tudo configurado
        echo https://developer.android.com/studio
    )
    
) else (
    echo ❌ Falha no download do Android SDK
    echo.
    echo 💡 SOLUÇÃO ALTERNATIVA:
    echo.
    echo 1. Baixe Android Studio: https://developer.android.com/studio
    echo 2. Instale (inclui Android SDK automaticamente)
    echo 3. File → Open → Selecione pasta 'android_puro'
    echo 4. Build → Build APK(s)
    echo 5. APK gerado sem complicações!
    echo.
    echo ✅ Android Studio é a opção mais fácil e confiável
)

echo.
pause