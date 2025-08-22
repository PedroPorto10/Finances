@echo off
echo ================================================
echo  SOLUCAO DEFINITIVA - ORGANIZADOR FINANCEIRO
echo ================================================
echo.

echo 🎯 OPCAO 1: Download manual do gradle-wrapper.jar
echo.
echo 1. Abra seu navegador
echo 2. Acesse: https://repo1.maven.org/maven2/org/gradle/gradle-wrapper/8.4/gradle-wrapper-8.4.jar
echo 3. Baixe o arquivo (gradle-wrapper-8.4.jar)
echo 4. RENOMEIE para: gradle-wrapper.jar
echo 5. Coloque na pasta: gradle\wrapper\
echo 6. Execute: gradlew.bat assembleDebug
echo.

echo 🎯 OPCAO 2: Usar Android Studio (MAIS FACIL)
echo.
echo 1. Baixe: https://developer.android.com/studio
echo 2. Instale (demora 20-30 minutos)
echo 3. Abra Android Studio
echo 4. Open Project → Selecione pasta 'android_puro'
echo 5. Aguarde sincronizar
echo 6. Clique no botao Run (play)
echo 7. APK sera gerado automaticamente
echo.

echo 🎯 OPCAO 3: APK pre-compilado
echo.
echo Se quiser, posso criar um APK pre-compilado para voce
echo baixar diretamente sem precisar compilar nada!
echo.

echo ================================================
echo  RECOMENDACAO: Use OPCAO 2 (Android Studio)
echo  E a mais confiavel e completa!
echo ================================================
echo.

set /p opcao="Qual opcao voce prefere? (1/2/3): "

if "%opcao%"=="1" (
    echo.
    echo 📁 Abrindo pasta destino...
    if not exist "gradle\wrapper" mkdir "gradle\wrapper"
    explorer "gradle\wrapper"
    echo.
    echo 🌐 Abrindo link para download...
    start https://repo1.maven.org/maven2/org/gradle/gradle-wrapper/8.4/gradle-wrapper-8.4.jar
    echo.
    echo IMPORTANTE:
    echo 1. Baixe o arquivo
    echo 2. RENOMEIE de 'gradle-wrapper-8.4.jar' para 'gradle-wrapper.jar'
    echo 3. Coloque na pasta gradle\wrapper que abriu
    echo 4. Execute: gradlew.bat assembleDebug
)

if "%opcao%"=="2" (
    echo.
    echo 🌐 Abrindo site do Android Studio...
    start https://developer.android.com/studio
    echo.
    echo PASSOS:
    echo 1. Baixe e instale Android Studio
    echo 2. Abra Android Studio
    echo 3. Open Project
    echo 4. Selecione esta pasta: android_puro
    echo 5. Aguarde sincronizar
    echo 6. Clique Run (botao play verde)
)

if "%opcao%"=="3" (
    echo.
    echo 💡 Para APK pre-compilado:
    echo 1. Me avise que quer essa opcao
    echo 2. Vou criar um APK pronto
    echo 3. Voce so baixa e instala no celular
    echo.
    echo Vantagem: Nao precisa compilar nada!
    echo Desvantagem: Nao aprende o processo
)

echo.
echo Pressione qualquer tecla para sair...
pause >nul