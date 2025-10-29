#!/bin/bash
echo "CPU usage:"
top -bn1 | grep "Cpu(s)" | awk '{print $2 + $4"%"}'
echo "Memoria libre:"
free -h | grep Mem | awk '{print $4}'
echo "Espacio en disco:"
df -h | grep '/$' | awk '{print $4}'
echo "Dirección IP local:"
hostname -I | awk '{print $1}'
