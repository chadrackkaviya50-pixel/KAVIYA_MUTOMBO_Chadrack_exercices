#!/bin/bash
read -p "Chemin du dossier à sauvegarder : " dossier
if [ ! -d "$dossier" ]; then
    echo "Le dossier $dossier n'existe pas."
    exit 1
fi
mkdir -p sauvegardes
date_str=$(date +%F)
archive="backup_${date_str}.tar.gz"
tar -czf "sauvegardes/$archive" -C "$dossier" .
echo "Sauvegarde créée : sauvegardes/$archive"
