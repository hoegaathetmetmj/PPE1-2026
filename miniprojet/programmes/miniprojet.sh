#!/bin/bash

if [ $# -ne 2 ]; then
    echo "erreur: veuillez saisir le chemin du fichier en argument et nom du fichier de sortie" >&2
    exit 1
fi

input_file=$1
output_file=$2

line_num=1

echo -e "<table><tr><th>numéro</th><th>URL</th><th>code HTTP</th><th>encodage</th><th>nombre mots</th></tr>" > ../tableaux/"$output_file"

while read -r line;
do
    http_code=$(curl -s -L -o /dev/null -w "%{http_code}" "$line")

    if [ "${http_code}" = "000" ]
    then
        http_code="N/A"
    fi


    encoding=$(curl -s -L --max-time 5 "$line" | grep -i -m 1 "charset=" | sed -E 's/.*charset=["\x27]?([a-zA-Z0-9._-]+)["\x27]?.*/\1/I' | tr '[:lower:]' '[:upper:]')

    if [ -z "${encoding}" ]
    then
        encoding="N/A"
    fi

    word_count=$(lynx -dump -nolist "$line" | wc -w | tr -d ' ')

    if [ "${word_count}" = "0" ]
    then
        word_count="N/A"
    fi

    echo "    <tr>" >> ../tableaux/"$output_file"
    echo "        <td>$line_num</td>" >> ../tableaux/"$output_file"
    echo "        <td>$line</td>" >> ../tableaux/"$output_file"
    echo "        <td>$http_code</td>" >> ../tableaux/"$output_file"
    echo "        <td>$encoding</td>" >> ../tableaux/"$output_file"
    echo "        <td>$word_count</td>" >> ../tableaux/"$output_file"
    echo "    </tr>" >> ../tableaux/"$output_file"

    line_num=$((line_num + 1))

    sleep 2

done < "$input_file"

echo "</table>" >> ../tableaux/"$output_file"

echo "Traitement terminé !"