#!/bin/bash
echo "Iniciando mantenimiento del sistema..."
echo "Limpiando archivos temporales..."
sudo rm -rf /tmp/*
echo "Espacio en disco actual:"
df -h
echo "Procesos más pesados:"
ps aux --sort=-%mem | head -5
echo "Mantenimiento completado."
