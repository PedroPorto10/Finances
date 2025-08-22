@echo off
echo ============================================
echo  COMPILADOR FINAL - ORGANIZADOR FINANCEIRO
echo ============================================
echo.

echo Forçando mudança de pasta...
cd /d "C:\Users\taped\financial-tracking-app\organizador_financeiro\android_puro"

echo Pasta atual: %CD%
echo.

if exist "build.gradle" (
    echo ✅ build.gradle encontrado - pasta correta!
) else (
    echo ❌ Ainda na pasta errada. Execute manualmente:
    echo cd "C:\Users\taped\financial-tracking-app\organizador_financeiro\android_puro"
    pause
    exit /b 1
)

echo.
echo ☕ Java:
java -version
echo.

echo 🔧 Testando Gradle:
gradlew.bat --version
echo.

if %ERRORLEVEL% EQU 0 (
    echo ✅ Gradle OK! Compilando APK...
    echo.
    gradlew.bat clean
    gradlew.bat assembleDebug
    
    if exist "app\build\outputs\apk\debug\app-debug.apk" (
        echo.
        echo 🎉 APK GERADO COM SUCESSO!
        echo 📁 Local: app\build\outputs\apk\debug\app-debug.apk
        start explorer "app\build\outputs\apk\debug"
    )
) else (
    echo ❌ Gradle com erro
)

echo.
pause