#!/bin/bash

# Script desarrollado por José Manuel López

# Función: Escaneo ligero de direcciones disponibles en un red

# Uso: Al ejecutar el script le indicamos la dirección de red /24 Ej: 192.168.120.0

read -rp "[?] Introduce la dirección de red: " ip
subred="${ip%.*}"

for i in $(seq 1 254); do
	timeout 1 ping -c 1 "${subred}.${i}" &>/dev/null && echo -e "\n${subred}.${i} - [+] DISPONIBLE" &
done
wait
