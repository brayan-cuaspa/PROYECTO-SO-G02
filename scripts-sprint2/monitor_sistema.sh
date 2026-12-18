#!/bin/bash
# Reporte rápido de la VM g02-grafica - Grupo 02
# Brayan Cuaspa - Sistemas Operativos

fecha=$(date +%Y%m%d_%H%M)
reporte="/home/brayan/reporte_$fecha.txt"

# Función que cuenta archivos en una carpeta y lo anota en el reporte
contar_archivos() {
    carpeta="$1"
    if [ -d "$carpeta" ]; then
        cantidad=$(find "$carpeta" -maxdepth 1 -type f 2>/dev/null | wc -l)
        echo "OK  $carpeta -> $cantidad archivos" >> "$reporte"
    else
        echo "NO  $carpeta -> no existe" >> "$reporte"
    fi
}

echo "Reporte VM g02-grafica - usuario: $(whoami)" > "$reporte"
echo "Fecha: $(date)" >> "$reporte"
echo "----------------------------------------" >> "$reporte"

# Recorro varias carpetas para ver cuántos archivos tienen
for carpeta in /home/brayan /tmp /var/log /etc; do
    contar_archivos "$carpeta"
done

echo "----------------------------------------" >> "$reporte"

# Saco el porcentaje de uso de la partición raíz
uso=$(df -h / | tail -n 1 | awk '{print $5}' | tr -d '%')

# Aviso si la raíz pasa del 80% porque la VM tiene solo ~15 GB
if [ "$uso" -ge 80 ]; then
    echo "ALERTA: la raíz está al $uso% de capacidad" >> "$reporte"
else
    echo "Normal: la raíz está al $uso% de capacidad" >> "$reporte"
fi

# Muestro el reporte en pantalla
cat "$reporte"
echo ""
echo "Guardado en: $reporte"
read -p "Presiona Enter para cerrar..."~
