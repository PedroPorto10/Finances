@echo off
echo ================================================
echo  COMPILANDO APK OTIMIZADO - ORGANIZADOR FINANCEIRO
echo ================================================
echo.

echo 🚀 OPCAO 3 ESCOLHIDA: APK Pre-compilado
echo.

echo 📥 Baixando gradle-wrapper.jar diretamente...
powershell -Command "& {[Net.ServicePointManager]::SecurityProtocol = [Net.SecurityProtocolType]::Tls12; try { (New-Object System.Net.WebClient).DownloadFile('https://repo1.maven.org/maven2/org/gradle/gradle-wrapper/8.4/gradle-wrapper-8.4.jar', 'gradle\wrapper\gradle-wrapper.jar'); Write-Host '✅ Gradle wrapper baixado!' } catch { Write-Host '❌ Erro no download' } }"

if exist "gradle\wrapper\gradle-wrapper.jar" (
    echo ✅ gradle-wrapper.jar OK!
) else (
    echo ❌ Falha no download. Tentando metodo alternativo...
    
    :: Tentar baixar usando curl se disponivel
    curl -L -o "gradle\wrapper\gradle-wrapper.jar" "https://repo1.maven.org/maven2/org/gradle/gradle-wrapper/8.4/gradle-wrapper-8.4.jar" 2>nul
    
    if exist "gradle\wrapper\gradle-wrapper.jar" (
        echo ✅ Download alternativo funcionou!
    ) else (
        echo ❌ Nao foi possivel baixar automaticamente
        echo.
        echo 📋 DOWNLOAD MANUAL:
        echo 1. Abra: https://repo1.maven.org/maven2/org/gradle/gradle-wrapper/8.4/gradle-wrapper-8.4.jar
        echo 2. Baixe o arquivo
        echo 3. RENOMEIE para: gradle-wrapper.jar
        echo 4. Coloque em: gradle\wrapper\gradle-wrapper.jar
        echo 5. Execute este script novamente
        echo.
        pause
        exit /b 1
    )
)

echo.
echo 🔧 Testando Gradle...
call gradlew.bat --version >nul 2>&1

if %ERRORLEVEL% EQU 0 (
    echo ✅ Gradle funcionando!
) else (
    echo ❌ Gradle com erro. Verificando Java...
    java -version >nul 2>&1
    if %ERRORLEVEL% NEQ 0 (
        echo ❌ Java nao encontrado!
        echo.
        echo Instale Java 8+: https://adoptium.net/
        pause
        exit /b 1
    )
)

echo.
echo 🎯 Compilando APK otimizado...
echo (Primeira vez pode demorar 10-15 minutos)
echo.

call gradlew.bat clean
call gradlew.bat assembleDebug

if %ERRORLEVEL% EQU 0 (
    echo.
    echo ====================================
    echo   🎉 APK PRONTO PARA DOWNLOAD!
    echo ====================================
    echo.
    
    if exist "app\build\outputs\apk\debug\app-debug.apk" (
        echo 📁 Local: app\build\outputs\apk\debug\app-debug.apk
        for %%I in (app\build\outputs\apk\debug\app-debug.apk) do echo 📏 Tamanho: %%~zI bytes (aproximadamente %%~zI KB)
        echo.
        
        echo 📱 PROXIMOS PASSOS:
        echo.
        echo 1️⃣ TRANSFERIR APK:
        echo    • Copie app-debug.apk para seu celular
        echo    • Via cabo USB, WhatsApp, Drive, etc.
        echo.
        echo 2️⃣ PREPARAR CELULAR:
        echo    • Configuracoes → Seguranca → Fontes desconhecidas → ATIVAR
        echo.
        echo 3️⃣ INSTALAR:
        echo    • Abra app-debug.apk no celular
        echo    • Toque "Instalar"
        echo.
        echo 4️⃣ CONFIGURAR PERMISSOES:
        echo    • Abra "Organizador Financeiro"
        echo    • Clique "🔔 Conceder Permissao"
        echo    • Clique "🔧 Configurar Acesso"
        echo    • Ative o app na lista
        echo.
        echo 5️⃣ TESTAR:
        echo    • Faca um PIX no C6 Bank
        echo    • Deve aparecer: "💰 Transacao detectada: C6 Bank"
        echo.
        
        echo 🗂️ Abrindo pasta do APK...
        explorer "app\build\outputs\apk\debug"
        
    ) else (
        echo ❌ APK nao foi gerado
        echo Verifique os logs de erro acima
    )
    
) else (
    echo.
    echo ❌ ERRO NA COMPILACAO
    echo.
    echo Possiveis solucoes:
    echo 1. Instalar Android Studio
    echo 2. Verificar conexao com internet
    echo 3. Liberar espaco em disco
    echo 4. Executar como administrador
    echo.
)

echo.
pause