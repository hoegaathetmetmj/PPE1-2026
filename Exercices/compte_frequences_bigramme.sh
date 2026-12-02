#!/bin/bash

if [ $# -lt 1 ] || [ $# -gt 2 ]; then
    echo "erreur: veuillez saisir le chemin du fichier et le nombre de pairs à afficher" >&2
    exit 1
fi

input_file=$1
nombre_mots=${2:-25} # Si le deuxième argument n'est pas fourni, on utilise 25 par défaut

./preparation_du_fichier.sh "$input_file" > mots.txt
tail -n +2 mots.txt > mot_suivant.txt

paste "mots.txt" "mot_suivant.txt" | sort | uniq -c | sort -nr | head -n "$nombre_mots" | awk  '{$1=$1; print}'

rm mots.txt mot_suivant.txt