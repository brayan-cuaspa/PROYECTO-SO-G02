#!/bin/bash
# Respaldo de /srv/proyecto - Grupo 02 (Rocky Linux)
# Uso: ./respaldo_proyecto.sh <carpeta_destino>

if [ "$#" -ne 1 ]; then
    echo "Error: falta la carpeta de destino."
    echo "Uso: $0 /home/brayan17/respaldos"
    exit 1
fi

destino="$1"
origen="/srv/proyecto"

if [ ! -d "$origen" ]; then
    echo "Error: no existe la carpeta $origen"
    exit 2
fi

if ! mkdir -p "$destino" 2>/dev/null; then
    echo "Error: no se pudo crear o usar el destino $destino"
    exit 3
fi

if [ ! -w "$destino" ]; then
    echo "Error: no hay permisos de escritura en $destino"
    exit 4
fi

fecha=$(date +%Y%m%d_%H%M%S)
archivo="$destino/respaldo_proyecto_$fecha.tar.gz"

if tar -czf "$archivo" -C /srv proyecto 2>/dev/null; then
    echo "Respaldo listo: $archivo"
    exit 0
else
    echo "Error: no se pudo crear el respaldo."
    exit 5
fi
