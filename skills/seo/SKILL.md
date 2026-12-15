---
name: seo
description: "Audite le référencement technique d'un site web - balises title et meta, canonical, hreflang, robots.txt, sitemap, données structurées, rendu côté serveur, codes HTTP et redirections - puis corrige les écarts sur une branche dédiée, après vérification du rendu. À utiliser quand Maxime veut auditer ou corriger le SEO d'un site, vérifier l'indexation, ajouter des données structurées, ou invoque /max:seo."
argument-hint: "[URL | dossier de pages]"
---

# SEO technique

## Préalables

Racine de Max, notée `<max>` : lancer `(cd -P "<dossier de ce SKILL.md>/../.." && pwd)`.

1. Lire `<max>/references/regles.md`, une fois par session.
2. Détecter la stack : suivre `<max>/stacks/DETECT.md`, nature **dev**. Le mode de rendu (SSR, SSG, SPA) se lit dans la config du framework.
3. Fixer le périmètre : domaine, liste bornée d'URLs (accueil, pages clés, une page par gabarit).

## Étapes

1. **Lire le rendu.** Vérifier que le contenu principal sort dans le HTML initial, sans JavaScript. Un rendu vide côté serveur est un écart bloquant.
2. **Lire les métadonnées** dans le code de chaque gabarit : `<title>`, `meta description`, `canonical`, `og:*`, `hreflang`, `meta robots`.
3. **Contrôler les fichiers de référence** : `robots.txt` (pages autorisées, sitemap déclaré), `sitemap.xml` (URLs valides, sans 404 ni redirection).
4. **Valider les données structurées** localement : JSON-LD bien formé, type adapté, champs requis présents. Aucun validateur en ligne sans accord.
5. **Mesurer les codes HTTP** des URLs de la liste bornée, en lecture : `curl -sI <url>`. Relever les 404, 5xx et chaînes de redirection.
6. **Corriger** par gravité sur `fix/seo-<slug>` : bloquant (noindex, 5xx, rendu vide), important (title dupliqué, description absente, canonical manquant), mineur. Refaire le contrôle après chaque lot : build, puis HTML brut.

## Points d'arrêt

- Un `noindex` ou un `Disallow` sur une page de production : demander avant de changer, il est peut-être voulu.
- Un changement d'URL ou de redirection : accord, car il touche le trafic.
- Pas de build ni de site accessible : auditer le code seul et marquer les constats « non vérifié en rendu ».

## Ce qu'il ne fait pas

- Ne soumet rien à Search Console et n'envoie aucun sitemap sans accord.
- N'envoie l'URL d'un client à aucun service externe sans accord.
- Ne crawle pas le site entier : seule la liste bornée est lue.
- Ne réécrit pas le contenu éditorial : il signale, Maxime décide.
- Ne traite pas l'accessibilité (`/max:a11y`) ni les performances (`/max:perf`).
