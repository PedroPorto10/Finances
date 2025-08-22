@echo off
echo Testando compilação simples...
echo.

echo Pasta: %CD%
echo.

echo Java:
java -version
echo.

echo Tentando gradlew --version:
gradlew.bat --version
echo.

echo Tentando gradlew clean:
gradlew.bat clean
echo.

echo Tentando gradlew assembleDebug:
gradlew.bat assembleDebug
echo.

pause