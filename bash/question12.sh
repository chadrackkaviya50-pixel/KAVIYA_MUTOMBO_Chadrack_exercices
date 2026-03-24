#!/bin/bash
read -p "Chemin du fichier de logs : " logf
if [ ! -f "$logf" ]; then
    echo "Le fichier $logf n'existe pas."
    exit 1
fi
total=$(wc -l < "$logf")
errors=$(grep -c "ERROR" "$logf")
warnings=$(grep -c "WARNING" "$logf")
last_lines=$(tail -n 3 "$logf")
echo "Nombre total de lignes : $total"
echo "Nombre de lignes contenant ERROR : $errors"
echo "Nombre de lignes contenant WARNING : $warnings"
echo "Dernières lignes :"
echo "$last_lines"
