---
name: messenger
description: "Vérifie la configuration Symfony Messenger : routage, transports, handlers, retries et serializers. Détecte les messages sans handler et les transports mal définis. À utiliser quand Maxime touche aux messages asynchrones ou à leur configuration. Sous-skill de /max:php."
---

# Vérification de Symfony Messenger

## Préalables

Racine de Max, notée `<max>` : lancer `(cd -P "<dossier de ce SKILL.md>/../../.." && pwd)`.

1. Lire `<max>/references/regles.md`, une fois par session.
2. Lire `<max>/stacks/symfony/index.md`, section `dev`, partie Messenger.

## Étapes

1. Lire `config/packages/messenger.yaml` (ou `.php`) : transports, routages, retry et failure transport.
2. Lister les messages (classes `*Message`, `*Command`, `*Event` routées) et leurs handlers (`#[AsMessageHandler]`).
3. Lancer `bin/console debug:messenger` pour confirmer ce que Symfony voit.
4. Croiser les deux listes et classer les écarts selon le tableau ci-dessous.

| Sévérité | Écart |
| :-- | :-- |
| Bloquant | message sans handler ; handler sans message ; routage vers un transport non défini ; message asynchrone sans transport explicite |
| Important | transport async sans `max_retries` ni failure transport ; retry infini ; handler qui fait un appel HTTP sans timeout ; handler qui flush dans une boucle |
| Suggestion | handler de plus de 50 lignes ; transport externe sans serializer explicite |

## Points d'arrêt

- Transport de production : ne jamais purger ni rejouer de message sans accord.
- Message déjà en `failed` : le montrer, ne pas le relancer.

## Ce qu'il ne fait pas

- Ne consomme pas de message réel.
- Ne change pas un transport partagé entre applications sans accord.

## Annexe

1. Résumé : nombre de messages, handlers et transports.
2. Matrice : quel message part sur quel transport.
3. Écarts classés par sévérité, avec `fichier:ligne`.
4. Corrections proposées, avec la configuration exacte.
