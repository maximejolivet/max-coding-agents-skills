---
name: php-security
description: "Audite la sécurité d'un périmètre PHP ou Symfony selon l'OWASP Top 10 : contrôle d'accès, injections, XSS, secrets, désérialisation, configuration de production. À utiliser avant un commit ou pour un audit ciblé de code PHP. Sous-skill de /max:php ; pour les dépendances et l'infrastructure, voir /max:security."
---

# Audit de sécurité PHP et Symfony

## Préalables

Racine de Max, notée `<max>` : lancer `(cd -P "<dossier de ce SKILL.md>/../../.." && pwd)`.

1. Lire `<max>/references/regles.md`, une fois par session.
2. Lire `<max>/stacks/symfony/index.md`, section `core`, si le projet est Symfony.

## Étapes

1. Prendre le périmètre : fichiers modifiés (`git diff`), ou celui que Maxime précise.
2. Contrôler les catégories OWASP ci-dessous, par ordre de gravité.

| Catégorie | Points à vérifier | Gravité |
| :-- | :-- | :-- |
| A01 Contrôle d'accès | action sans `#[IsGranted]` ni voter ; IDOR sur un identifiant passé en paramètre ; firewall désactivé en production | Bloquant |
| A02 Cryptographie | mot de passe en MD5 ou SHA1 ; secret en dur ; `.env` avec des valeurs réelles commité | Bloquant |
| A03 Injection | DQL ou SQL concaténé ; commande shell sans `escapeshellarg()` | Bloquant |
| A05 Configuration | `APP_DEBUG=true` ou profiler accessibles en production ; CORS `*` ; en-têtes de sécurité absents | Important |
| A07 XSS | `\|raw` sur donnée utilisateur ; donnée dans un attribut HTML ou dans du JavaScript inline | Bloquant |
| A08 Désérialisation | `unserialize()` sur donnée utilisateur ; `deserialize()` sans groupes | Bloquant |

3. Vérifier les fichiers sensibles : `.env.local` suivi par git, `composer.lock` absent.
4. Pour chaque constat, donner le code vulnérable et le code corrigé.

## Points d'arrêt

- Vulnérabilité active en production : le signaler en premier, et demander si Maxime veut un correctif immédiat.
- Périmètre trop large pour être vu en entier : demander un découpage.

## Ce qu'il ne fait pas

- Ne teste pas un exploit sur une cible réelle.
- Ne décrit pas une vulnérabilité comme confirmée sans l'avoir lue dans le code.

## Annexe

Pour chaque constat : fichier et ligne, catégorie OWASP, gravité, code vulnérable, code corrigé, lien vers la doc Symfony Security si elle s'applique.
