#!/bin/sh
# Met à jour le plugin max depuis le marketplace GitHub, sans le désinstaller.
# Équivalent en ligne de commande de :
#   /plugin marketplace update max
#   /plugin install max@max
# À lancer hors d'une session Claude Code, puis relancer `claude` : une session
# ouverte garde l'ancienne liste de plugins.
#
# Usage : sh scripts/update-plugin.sh

set -eu

PLUGIN="max@max"
MARKETPLACE="max"

command -v claude >/dev/null 2>&1 || { echo "claude introuvable dans le PATH" >&2; exit 1; }

echo "==> Rafraîchissement du marketplace $MARKETPLACE"
claude plugin marketplace update "$MARKETPLACE"

echo "==> Installation de $PLUGIN"
claude plugin install "$PLUGIN"

echo "==> État"
claude plugin list 2>/dev/null | grep -A4 "$PLUGIN" || true
echo "Terminé. Relance maintenant claude (nouvelle session)."
