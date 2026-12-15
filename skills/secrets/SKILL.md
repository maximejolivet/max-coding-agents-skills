---
name: secrets
description: "Cherche des secrets - clés d'API, jetons, mots de passe, clés privées - dans l'arbre de travail et dans l'historique git, avec gitleaks ou trufflehog s'ils sont déjà installés, sinon une recherche de motifs, et ne recopie jamais une valeur trouvée. Classe chaque fuite et donne la rotation et la purge à suivre. À utiliser quand Maxime soupçonne une fuite, reprend un dépôt client, prépare la publication d'un dépôt, ou invoque /max:secrets."
argument-hint: "[chemin | 'historique']"
---

# Recherche de secrets

## Préalables

Racine de Max, notée `<max>` : lancer `(cd -P "<dossier de ce SKILL.md>/../.." && pwd)`.

1. Lire `<max>/references/regles.md`, une fois par session. La section 2 (confidentialité) gouverne tout le rapport.
2. Détecter la stack : suivre `<max>/stacks/DETECT.md`, nature **security**.
3. Relever les outils : `command -v gitleaks trufflehog`. Un outil absent se note « (indispo) » ; rien n'est installé sans accord.

## Étapes

1. **Scanner l'arbre de travail** avec l'outil présent : `gitleaks detect --source . --no-git --redact`, ou `trufflehog filesystem . --no-update --json | jq -c '{detector: .DetectorName, file: ([.. | objects | .file? // empty] | first), line: ([.. | objects | .line? // empty] | first)}'`. Le filtre `jq` ne garde que détecteur, fichier et ligne : la valeur brute ne doit jamais s'afficher.
2. **Scanner l'historique** : `gitleaks detect --source . --redact`, ou `trufflehog git file://. --no-update --json` avec le même filtre `jq`.
3. **Sans outil**, chercher les motifs : clés AWS (`AKIA[0-9A-Z]{16}`), en-têtes de clé privée (`BEGIN .*PRIVATE KEY`), jetons GitHub (`gh[pousr]_`), jetons Slack (`xox[baprs]-`), clés Stripe live (`sk_live_`), `password=` ou `secret=` suivi d'une valeur. Ne jamais afficher la ligne trouvée : `git grep -lIE '<motif>'` ne donne que les noms de fichiers, `git grep -cIE` les compteurs, et l'historique se lit de la même façon sur `git log -p --all`. Le résultat est non exhaustif : le dire.
4. **Classer et rendre le rapport.** Classer chaque détection : active (valeur valable, ou inconnue), révoquée, faux positif (exemple ou fixture fictive). Rapport : nombre par type, `fichier:ligne`, classe, action. Afficher seulement le fichier, la ligne et le type de motif, jamais la valeur.
5. **Proposer la suite** pour chaque fuite active : rotation chez le fournisseur d'abord, puis purge de l'historique si nécessaire.

## Points d'arrêt

- Une fuite active est trouvée : prévenir Maxime avant toute autre action. La rotation précède la purge.
- Une purge d'historique (`git filter-repo`, BFG) réécrit les SHA et casse les clones : accord explicite.
- Le dépôt est public ou miroité à l'extérieur : considérer la fuite comme publique.

## Ce qu'il ne fait pas

- N'affiche ni ne recopie une valeur, même partiellement.
- N'installe ni gitleaks ni trufflehog.
- Ne révoque aucune clé lui-même et ne réécrit pas l'historique sans accord.
- Ne remplace pas `/max:security` (dépendances, Docker, GitHub Actions) ni `/max:env` (variables déclarées).
