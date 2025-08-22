@echo off
echo ================================================
echo  COMPILANDO APK - JAVA 21 DETECTADO
echo ================================================
echo.

echo ☕ Verificando Java...
java -version 2>&1 | findstr "java version\|openjdk version" >nul
if %ERRORLEVEL% EQU 0 (
    echo ✅ Java encontrado!
    java -version 2>&1 | findstr "version"
) else (
    echo ❌ Java não detectado pelo script
    echo.
    echo 🔧 Tentando forçar detecção...
    set JAVA_HOME=
    where java >nul 2>&1
    if %ERRORLEVEL% EQU 0 (
        echo ✅ Java está no PATH
        java -version
    ) else (
        echo ❌ Java não está no PATH do sistema
        echo.
        echo Solução:
        echo 1. Adicione Java ao PATH do Windows
        echo 2. Ou use Android Studio
        pause
        exit /b 1
    )
)

echo.
echo 📦 Verificando Gradle Wrapper...
if exist "gradle\wrapper\gradle-wrapper.jar" (
    echo ✅ gradle-wrapper.jar encontrado!
) else (
    echo 📥 Baixando gradle-wrapper.jar...
    powershell -Command "& {[Net.ServicePointManager]::SecurityProtocol = [Net.SecurityProtocolType]::Tls12; (New-Object System.Net.WebClient).DownloadFile('https://repo1.maven.org/maven2/org/gradle/gradle-wrapper/8.4/gradle-wrapper-8.4.jar', 'gradle\wrapper\gradle-wrapper.jar')}" 2>nul
    
    if exist "gradle\wrapper\gradle-wrapper.jar" (
        echo ✅ Download concluído!
    ) else (
        echo ❌ Falha no download automático
        echo.
        echo 📋 Download manual:
        echo 1. Acesse: https://repo1.maven.org/maven2/org/gradle/gradle-wrapper/8.4/gradle-wrapper-8.4.jar
        echo 2. Baixe e renomeie para: gradle-wrapper.jar
        echo 3. Coloque em: gradle\wrapper\
        pause
        exit /b 1
    )
)

echo.
echo 🧪 Testando Gradle...
call gradlew.bat --version >nul 2>&1
if %ERRORLEVEL% EQU 0 (
    echo ✅ Gradle funcionando!
    echo.
    echo 🚀 Iniciando compilação...
    echo ⏰ Primeira compilação pode demorar 15-20 minutos
    echo 📥 Baixando dependências do Android SDK...
    echo.
    
    echo 🧹 Limpando build anterior...
    call gradlew.bat clean
    
    echo 🔧 Compilando APK debug...
    call gradlew.bat assembleDebug --no-daemon --stacktrace
    
    if %ERRORLEVEL% EQU 0 (
        echo.
        echo ====================================
        echo   🎉 APK COMPILADO COM SUCESSO!
        echo ====================================
        echo.
        
        if exist "app\build\outputs\apk\debug\app-debug.apk" (
            echo 📁 APK gerado: app\build\outputs\apk\debug\app-debug.apk
            for %%I in (app\build\outputs\apk\debug\app-debug.apk) do (
                set /a size=%%~zI/1024
                echo 📏 Tamanho: !size! KB
            )
            echo.
            echo 📱 INSTALAR NO CELULAR:
            echo 1. Copie app-debug.apk para o celular
            echo 2. Ative 'Fontes desconhecidas'
            echo 3. Instale o APK
            echo 4. Configure permissões no app
            echo 5. Teste com PIX no C6 Bank
            echo.
            echo 🗂️ Abrindo pasta do APK...
            start explorer "app\build\outputs\apk\debug"
            
        ) else (
            echo ❌ APK não foi encontrado após compilação
            echo Verifique os logs de erro acima
        )
        
    ) else (
        echo.
        echo ❌ ERRO NA COMPILAÇÃO
        echo.
        echo 🔍 Possíveis soluções:
        echo 1. Execute como administrador
        echo 2. Verifique conexão com internet
        echo 3. Libere espaço em disco (mínimo 3GB)
        echo 4. Use Android Studio como alternativa
        echo 5. Verifique se antivírus não está bloqueando
        echo.
        echo 💡 Alternativa rápida: Android Studio
        echo https://developer.android.com/studio
        echo.
    )
    
) else (
    echo ❌ Gradle não funcionou
    echo.
    echo 🔧 Diagnósticos:
    echo.
    
    if not exist "gradlew.bat" (
        echo ❌ gradlew.bat não encontrado
    ) else (
        echo ✅ gradlew.bat existe
    )
    
    if not exist "gradle\wrapper\gradle-wrapper.properties" (
        echo ❌ gradle-wrapper.properties não encontrado
    ) else (
        echo ✅ gradle-wrapper.properties existe
    )
    
    if not exist "build.gradle" (
        echo ❌ build.gradle não encontrado
    ) else (
        echo ✅ build.gradle existe
    )
    
    echo.
    echo 💡 Recomendação: Use Android Studio
    echo É mais confiável e já vem com tudo configurado
    echo https://developer.android.com/studio
)

echo.
pause