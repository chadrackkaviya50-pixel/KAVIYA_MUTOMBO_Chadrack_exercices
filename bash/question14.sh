#!/bin/bash
partition="/"
usage=$(df -h "$partition" | awk 'NR==2 {gsub(/%/, "", $5); print $5}')
if (( usage > 90 )); then
    echo "Critique : utilisation du disque à $usage %"
elif (( usage > 80 )); then
    echo "Alerte : utilisation du disque à $usage %"
else
    echo "Disque OK : utilisation à $usage %"
fi
