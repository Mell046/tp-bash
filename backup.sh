
#!/bin/bash
set -Eeuo pipefail

if [ "$#" -ne 1 ]; then
    echo "Erreur : indiquez le dossier à sauvegarder." >&2
    echo "Utilisation : ./backup.sh <dossier>" >&2
    exit 1
fi

DOSSIER="$1"

if [ ! -d "$DOSSIER" ]; then
    echo "Erreur : le dossier '$DOSSIER' n'existe pas." >&2
    exit 1
fi

mkdir -p backups

DATE=$(date +%Y-%m-%d_%H-%M-%S)
NOM_DOSSIER=$(basename "$DOSSIER")
ARCHIVE="backups/${NOM_DOSSIER}_${DATE}.tar.gz"

tar -czf "$ARCHIVE" "$DOSSIER"

echo "Sauvegarde créée : $ARCHIVE"

for fichier in backups/*.tar.gz; do
    [ -e "$fichier" ] || continue
    find "$fichier" -type f -mtime +7 -print -exec rm -f {} \;
done

echo "Nettoyage des anciennes sauvegardes terminé."
exit 0
