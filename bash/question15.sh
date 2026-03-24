#!/bin/bash
read -p "Fichier contenant les noms d’utilisateurs : " fichier
if [ ! -f "$fichier" ]; then
    echo "Fichier inexistant."
    exit 1
fi
while IFS= read -r username; do
    if id "$username" &>/dev/null; then
        echo "Utilisateur $username existe déjà."
        continue
    fi
    sudo useradd -m "$username"
    temp_pass=$(openssl rand -base64 12)
    echo "$username:$temp_pass" | sudo chpasswd
    sudo chage -d 0 "$username"
    echo "Utilisateur $username créé avec mot de passe temporaire : $temp_pass"
done < "$fichier"
