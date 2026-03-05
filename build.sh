#!/bin/bash
# Script para compilar RaidPlugin

echo "=== Compilador de RaidPlugin ==="
echo ""

# Verificar Maven
if ! command -v mvn &> /dev/null; then
    echo "❌ Maven no está instalado."
    echo ""
    echo "📥 Para instalarlo:"
    echo ""
    echo "Windows:"
    echo "  1. Descarga Maven desde: https://maven.apache.org/download.cgi"
    echo "  2. Descomprime y agrega a PATH"
    echo ""
    echo "Linux/Mac:"
    echo "  sudo apt install maven  (Ubuntu/Debian)"
    echo "  brew install maven      (Mac)"
    echo ""
    exit 1
fi

echo "✅ Maven encontrado"
echo ""
echo "🔨 Compilando plugin..."
mvn clean package

if [ $? -eq 0 ]; then
    echo ""
    echo "✅ ¡Compilación exitosa!"
    echo ""
    echo "📦 El archivo JAR está en:"
    echo "   → target/RaidPlugin-1.0.0.jar"
    echo ""
    echo "📋 Próximos pasos:"
    echo "   1. Copia el JAR a tu carpeta plugins/"
    echo "   2. Reinicia tu servidor"
    echo "   3. Configura el config.yml"
    echo ""
else
    echo ""
    echo "❌ Error en la compilación"
    echo "Revisa los mensajes de error arriba"
    exit 1
fi
