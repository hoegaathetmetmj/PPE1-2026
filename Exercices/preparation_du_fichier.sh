#!/bin/bash

if [ $# -ne 1 ]; then
    echo "erreur: veuillez saisir le chemin du fichier" >&2
    exit 1
fi

input_file=$1

grep -oE '[[:alpha:]]+' "$input_file" | tr '[:upper:]' '[:lower:]' | tr -d '[:punct:]'