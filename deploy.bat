@echo off
chcp 65001 >nul
setlocal enabledelayedexpansion

REM ===== Variables =====
set APP_NAME=AppSante
set SRC_DIR=src\main\java
set WEB_DIR=src\main\webapp
set BUILD_DIR=build
set LIB_DIR=lib
set TOMCAT_HOME=E:\Nouveau dossier\School\L2\Reseaux\apache-tomcat-11.0.29
set TOMCAT_WEBAPPS=%TOMCAT_HOME%\webapps
set CATALINA_HOME=%TOMCAT_HOME%

REM Décommente et adapte si JAVA_HOME n'est pas défini
REM set JAVA_HOME=C:\Program Files\Eclipse Adoptium\jdk-21.0.5.11-hotspot
REM set PATH=%JAVA_HOME%\bin;%PATH%

REM Classpath : JAR de lib + servlet-api de Tomcat 11 (jakarta)
set CP=%LIB_DIR%\*;%TOMCAT_HOME%\lib\servlet-api.jar

REM ===== Nettoyage =====
if exist %BUILD_DIR% rmdir /s /q %BUILD_DIR%
if exist %APP_NAME%.war del %APP_NAME%.war
mkdir %BUILD_DIR%\WEB-INF\classes

REM ===== Liste des sources (chemins entre guillemets, avec des /) =====
if exist sources.txt del sources.txt
for /r "%SRC_DIR%" %%f in (*.java) do (
    set "F=%%f"
    set "F=!F:\=/!"
    echo "!F!">>sources.txt
)

REM ===== Compilation =====
javac -cp "%CP%" -d %BUILD_DIR%\WEB-INF\classes @sources.txt
if errorlevel 1 (
    echo.
    echo Erreur de compilation.
    del sources.txt
    pause
    exit /b 1
)
del sources.txt

REM ===== Copier les fichiers web (web.xml, JSP, etc.) =====
xcopy "%WEB_DIR%" "%BUILD_DIR%" /E /I /Y

REM ===== Copier le driver MariaDB dans WEB-INF\lib =====
mkdir %BUILD_DIR%\WEB-INF\lib
copy /Y "%LIB_DIR%\mariadb-java-client-3.5.1.jar" "%BUILD_DIR%\WEB-INF\lib\"

REM ===== Générer le .war à la racine du projet =====
jar -cvf %APP_NAME%.war -C %BUILD_DIR% .

echo.
echo ===== Contenu du WAR =====
jar tf %APP_NAME%.war
echo ==========================

REM ===== Arrêt de Tomcat =====
echo.
echo Arrêt de Tomcat...
call "%TOMCAT_HOME%\bin\shutdown.bat"
timeout /t 5 /nobreak >nul

REM ===== Suppression de l'ancienne version déployée =====
if exist "%TOMCAT_WEBAPPS%\%APP_NAME%" rmdir /s /q "%TOMCAT_WEBAPPS%\%APP_NAME%"
if exist "%TOMCAT_WEBAPPS%\%APP_NAME%.war" del "%TOMCAT_WEBAPPS%\%APP_NAME%.war"

REM ===== Déploiement =====
copy /Y %APP_NAME%.war "%TOMCAT_WEBAPPS%\"

REM ===== Démarrage de Tomcat =====
echo.
echo Démarrage de Tomcat...
call "%TOMCAT_HOME%\bin\startup.bat"

echo.
echo Déploiement terminé. Tomcat a été redémarré.
echo Teste : http://localhost:8080/%APP_NAME%/
echo.
pause