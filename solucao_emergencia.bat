@echo off
echo ============================================
echo  SOLUÇÃO DE EMERGÊNCIA - GRADLE WRAPPER
echo ============================================
echo.

cd /d "C:\Users\taped\financial-tracking-app\organizador_financeiro\android_puro"

echo 💡 OPÇÕES DISPONÍVEIS:
echo.
echo 1 - Tentar download com curl
echo 2 - Baixar Gradle completo e extrair wrapper
echo 3 - Usar Android Studio (recomendado)
echo 4 - Copiar de outro projeto
echo.

set /p opcao="Escolha uma opção (1-4): "

if "%opcao%"=="1" (
    echo.
    echo 📥 Tentando download com curl...
    curl --version >nul 2>&1
    if %ERRORLEVEL% EQU 0 (
        echo ✅ curl disponível
        curl -L -o "gradle\wrapper\gradle-wrapper.jar" "https://services.gradle.org/distributions/gradle-8.4-bin.zip" --fail --silent --show-error
    ) else (
        echo ❌ curl não disponível
    )
)

if "%opcao%"=="2" (
    echo.
    echo 🌐 Abrindo página de downloads do Gradle...
    start https://gradle.org/releases/
    echo.
    echo INSTRUÇÕES:
    echo 1. Baixe 'gradle-8.4-bin.zip'
    echo 2. Extraia o arquivo
    echo 3. Copie: gradle-8.4\lib\gradle-wrapper.jar
    echo 4. Cole em: gradle\wrapper\gradle-wrapper.jar
    echo.
    pause
)

if "%opcao%"=="3" (
    echo.
    echo 🌐 Abrindo Android Studio...
    start https://developer.android.com/studio
    echo.
    echo INSTRUÇÕES:
    echo 1. Baixe e instale Android Studio
    echo 2. File → Open → Selecione pasta 'android_puro'
    echo 3. Build → Build APK(s)
    echo 4. APK será gerado automaticamente!
    echo.
    echo ✅ Esta é a opção mais confiável!
)

if "%opcao%"=="4" (
    echo.
    echo 💡 Procurando gradle-wrapper.jar no sistema...
    
    for /r C:\ %%f in (gradle-wrapper.jar) do (
        if exist "%%f" (
            echo Encontrado: %%f
            set /p copy="Copiar este arquivo? (s/n): "
            if /i "!copy!"=="s" (
                copy "%%f" "gradle\wrapper\gradle-wrapper.jar"
                echo ✅ Arquivo copiado!
                goto test
            )
        )
    )
    
    echo ❌ Nenhum gradle-wrapper.jar encontrado no sistema
)

:test
if exist "gradle\wrapper\gradle-wrapper.jar" (
    echo.
    echo 🧪 Testando gradle...
    call gradlew.bat --version
    
    if %ERRORLEVEL% EQU 0 (
        echo ✅ FUNCIONOU!
    ) else (
        echo ❌ Ainda com erro
    )
)

echo.
pause