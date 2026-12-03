#!/bin/bash
set -Eeuo pipefail

# Recuperer l'URL du depot
REPO_URL="${1:-}"

# Definir le dossier de travail et le fichier journal
REPO_DIR="ci_workspace"
LOG_FILE="ci.log"

# Fonction pour enregistrer les messages avec la date et l'heure
log() {
    echo "[$(date '+%Y-%m-%d %H:%M:%S')] $1" | tee -a "$LOG_FILE"
}

# Verifier si l'URL du depot est fournie
if [ -z "$REPO_URL" ]; then
    log "Erreur : URL du depot manquante."
    echo "Utilisation : ./ci.sh <URL_du_depot>"
    exit 1
fi

# Cloner le depot ou le mettre a jour
if [ -d "$REPO_DIR/.git" ]; then
    log "Mise a jour du depot..."
    if ! git -C "$REPO_DIR" pull; then
        log "Erreur lors de la mise a jour."
        exit 1
    fi
else
    log "Clonage du depot..."
    if ! git clone "$REPO_URL" "$REPO_DIR"; then
        log "Erreur lors du clonage."
        exit 1
    fi
fi

# Fonction qui simule les tests
run_tests() {
    log "Debut des tests..."

    if bash -n "$REPO_DIR/check_disk.sh" &&
       bash -n "$REPO_DIR/backup.sh"; then
        log "Tests reussis : aucune erreur de syntaxe."
        return 0
    else
        log "Echec des tests."
        return 1
    fi
}

# Executer les tests
if run_tests; then
    log "Pipeline termine avec succes."
    exit 0
else
    log "Pipeline termine avec des erreurs."
    exit 1
fi