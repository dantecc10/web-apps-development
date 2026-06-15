#!/bin/bash

# ==========================================
# CONFIGURACIÓN DEL SERVIDOR
# ==========================================
SERVER="localhost"
PORT="8801"
BASE_URL="/school"

# ==========================================
# VALIDACIONES INICIALES
# ==========================================

if [ -z "$1" ]; then
    echo "Error: Debes indicar la ruta de un archivo .asp"
    echo "Uso: $0 practices/activity-X/archivo.asp"
    exit 1
fi

FILE_PATH="$1"

if [[ "$FILE_PATH" != *.asp ]]; then
    echo "Error: El archivo especificado no tiene extensión .asp"
    exit 1
fi

# ==========================================
# PROCESAMIENTO DE RUTAS (Local vs Servidor)
# ==========================================

# 1. Ruta Local: Mantenerla tal cual para guardar el archivo .html
DIR_NAME=$(dirname "$FILE_PATH")
BASE_NAME=$(basename "$FILE_PATH" .asp)
OUTPUT_FILE="${DIR_NAME}/${BASE_NAME}.html"

# 2. Ruta Servidor: Limpiar './' si existe y remover 'practices/' 
# de modo que 'practices/activity-3/foo.asp' se convierta en 'activity-3/foo.asp'
SERVER_PATH=$(echo "$FILE_PATH" | sed -E 's|^\./||; s|^practices/||')

# Construir la URL final uniendo /school + / + ruta_limpia
FULL_URL="http://${SERVER}:${PORT}${BASE_URL}/${SERVER_PATH}"

echo "Iniciando petición a: $FULL_URL"
echo "Guardando resultado en: $OUTPUT_FILE"

# Realizar el curl
curl -s -S -f "$FULL_URL" -o "$OUTPUT_FILE"

if [ $? -eq 0 ]; then
    echo "¡Éxito! El archivo HTML se ha generado correctamente."
else
    echo "Error: Hubo un problema al realizar la petición curl."
    exit 1
fi