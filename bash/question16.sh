#!/bin/bash
outfile="rapport_systeme.txt"
{
    echo "Nom de la machine : $(hostname)"
    echo "Noyau Linux : $(uname -r)"
    echo "Adresse IP : $(hostname -I | awk '{print $1}')"
    echo "Espace disque :"
    df -h /
    echo
    echo "Utilisation mémoire :"
    free -h
    echo
    echo "Utilisateurs actuellement connectés :"
    who
} > "$outfile"
echo "Rapport généré dans $outfile"
