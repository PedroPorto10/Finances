@echo off
echo ========================================
echo  ORGANIZADOR FINANCEIRO - INSTALADOR
echo ========================================
echo.

echo Verificando requisitos...

:: Verificar Java
java -version >nul 2>&1
if %ERRORLEVEL% NEQ 0 (
    echo.
    echo ❌ JAVA NAO ENCONTRADO!
    echo.
    echo Solucao:
    echo 1. Baixe Java 17: https://adoptium.net/
    echo 2. Instale e reinicie o terminal
    echo 3. Execute este script novamente
    echo.
    pause
    exit /b 1
)

echo ✅ Java encontrado!

:: Criar gradle-wrapper.jar se não existir
if not exist "gradle\wrapper\gradle-wrapper.jar" (
    echo.
    echo 📥 Baixando Gradle Wrapper...
    
    :: Usar PowerShell para baixar
    powershell -Command "& {[Net.ServicePointManager]::SecurityProtocol = [Net.SecurityProtocolType]::Tls12; Invoke-WebRequest -Uri 'https://github.com/gradle/gradle/raw/v8.4.0/gradle/wrapper/gradle-wrapper.jar' -OutFile 'gradle\wrapper\gradle-wrapper.jar'}"
    
    if %ERRORLEVEL% NEQ 0 (
        echo ❌ Erro ao baixar Gradle Wrapper
        echo.
        echo Solucao alternativa:
        echo 1. Instale Android Studio
        echo 2. Use o Gradle integrado
        echo.
        pause
        exit /b 1
    )
    
    echo ✅ Gradle Wrapper baixado!
)

echo.
echo 🔧 Compilando aplicativo...
echo (Primeira compilacao pode demorar 10-15 minutos)
echo.

:: Executar gradlew
call gradlew.bat clean
call gradlew.bat assembleDebug

if %ERRORLEVEL% EQU 0 (
    echo.
    echo ====================================
    echo   🎉 APK GERADO COM SUCESSO!
    echo ====================================
    echo.
    echo 📁 Local do APK:
    echo app\build\outputs\apk\debug\app-debug.apk
    echo.
    
    :: Mostrar tamanho do arquivo
    if exist "app\build\outputs\apk\debug\app-debug.apk" (
        for %%I in (app\build\outputs\apk\debug\app-debug.apk) do echo 📏 Tamanho: %%~zI bytes
        echo.
    )
    
    echo 📱 PROXIMOS PASSOS:
    echo 1. Copie o APK para seu celular
    echo 2. Ative 'Fontes desconhecidas' no Android
    echo 3. Instale o APK
    echo 4. Configure as permissoes no app
    echo 5. Teste com PIX no C6 Bank
    echo.
    
    :: Tentar instalação automática se celular conectado
    echo 🔌 Tentando instalacao automatica...
    call gradlew.bat installDebug
    
    if %ERRORLEVEL% EQU 0 (
        echo ✅ App instalado automaticamente no celular!
        echo.
        echo Configure as permissoes e teste!
    ) else (
        echo ⚠️ Instalacao automatica falhou
        echo Copie o APK manualmente para o celular
    )
    
) else (
    echo.
    echo ❌ ERRO NA COMPILACAO!
    echo.
    echo Possiveis causas:
    echo 1. Android SDK nao instalado
    echo 2. Versao do Java incompativel
    echo 3. Conexao com internet instavel
    echo 4. Espaco em disco insuficiente
    echo.
    echo Solucoes:
    echo 1. Instale Android Studio (inclui SDK)
    echo 2. Verifique conexao com internet
    echo 3. Execute como administrador
    echo.
)

echo.
pause