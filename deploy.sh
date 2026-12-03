#!/bin/bash

# Définition des variables
APP_NAME="Sante+"
SRC_DIR="src/main/java"
WEB_DIR="src/main/webapp"
BUILD_DIR="build"
LIB_DIR="lib"
TOMCAT_HOME="/opt/apache-tomcat-11.0.26"
TOMCAT_WEBAPPS="$TOMCAT_HOME/webapps"
SERVLET_API_JAR="$LIB_DIR/*"

# Nettoyage et création du répertoire temporaire
rm -rf $BUILD_DIR
mkdir -p $BUILD_DIR/WEB-INF/classes

# Compilation des fichiers Java avec les JAR de lib
find $SRC_DIR -name "*.java" > sources.txt
javac -cp "$SERVLET_API_JAR" -d $BUILD_DIR/WEB-INF/classes @sources.txt
rm sources.txt

# Copier les fichiers web (web.xml, JSP, etc.)
cp -r $WEB_DIR/* $BUILD_DIR/

# Copier les fichiers JAR nécessaires dans WEB-INF/lib
mkdir -p $BUILD_DIR/WEB-INF/lib
cp "$LIB_DIR/mariadb-java-client-3.5.1.jar" "$BUILD_DIR/WEB-INF/lib/"

# Générer le fichier .war dans le dossier build
cd $BUILD_DIR || exit
jar -cvf $APP_NAME.war *
cd ..

# Arrêt de Tomcat
echo "Arrêt de Tomcat..."
"$TOMCAT_HOME/bin/catalina.sh" stop || true
sleep 5

# Déploiement dans Tomcat
cp -f $BUILD_DIR/$APP_NAME.war $TOMCAT_WEBAPPS/

# Démarrage de Tomcat
echo "Démarrage de Tomcat..."
"$TOMCAT_HOME/bin/catalina.sh" start

echo ""
echo "Déploiement terminé. Tomcat a été redémarré."
echo ""