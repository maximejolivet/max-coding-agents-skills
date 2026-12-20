---
name: hooks
description: "Lit le journal des refus des garde-fous de Max (refus.log) et résume ce qui a été bloqué, par hook et par jour, en signalant les refus répétés qui pourraient être des faux positifs. Lecture seule. À utiliser quand Maxime se demande pourquoi une commande a été refusée, veut vérifier les garde-fous, ou invoque /max:hooks."
---

# Journal des garde-fous

## Préalables

Racine de Max, notée `<max>` : lancer `(cd -P "<dossier de ce SKILL.md>/../.." && pwd)`.

1. Lire `<max>/references/regles.md`, une fois par session.
2. Repérer le journal : `d="${XDG_STATE_HOME:-$HOME/.local/state}/max"` puis `ls -l "$d/refus.log"`. S'il n'existe pas, passer au point d'arrêt.

## Étapes

1. **Compter les lignes.** `wc -l < "$d/refus.log"`, puis `tail -n 200 "$d/refus.log"`. Chaque ligne a la forme `date heure script motif`.
2. **Regrouper.** Par script (`guard-git.sh`, `guard-commit.sh`, `guard-install.sh`, `guard-write.sh`) et par motif, avec le nombre et la date du premier et du dernier refus.
3. **Repérer les répétitions.** Un même motif plus de trois fois dans la même journée est signalé : c'est soit un réflexe à corriger, soit un faux positif du garde-fou.
4. **Rendre le tableau** : script, motif, nombre, premier et dernier refus. Ajouter une ligne par constat : légitime, à vérifier, ou faux positif probable, avec la raison.
5. **Proposer la suite.** Un faux positif probable se corrige dans `<max>/scripts/<script>` avec un cas `guard 0 '…'` dans `<max>/tests/check.sh`, sur accord. Un refus légitime ne demande rien.

## Points d'arrêt

- `refus.log` est absent : « aucun refus journalisé » et arrêt. Un hook qui n'a pas tourné ne prouve rien : le dire.
- Le fichier est illisible ou contient des lignes qui ne suivent pas le format : citer le nombre de lignes concernées et ne pas deviner leur sens.
- Un motif sans trace de la commande : ne pas reconstituer la commande. Le journal ne l'enregistre pas, c'est volontaire.

## Ce qu'il ne fait pas

- N'efface, ne tronque et ne modifie jamais le journal.
- Ne désactive, ne retire ni ne modifie un hook dans `hooks/hooks.json` : c'est `/max:dev`, sur accord.
- N'affiche pas le contenu des commandes refusées au-delà de ce que le journal contient.
- Ne relance aucune commande refusée.
