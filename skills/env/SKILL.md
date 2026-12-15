---
name: env
description: "Compare les variables d'environnement lues par le code avec celles déclarées dans .env.example, docker-compose, les workflows GitHub Actions et Vercel - repère les variables manquantes, orphelines, sans valeur de repli, ou exposées au navigateur à tort - sans jamais afficher de valeur. À utiliser quand Maxime reprend un projet, ajoute une variable, prépare un déploiement, ou invoque /max:env."
argument-hint: "[dossier ou service]"
---

# Variables d'environnement

## Préalables

Racine de Max, notée `<max>` : lancer `(cd -P "<dossier de ce SKILL.md>/../.." && pwd)`.

1. Lire `<max>/references/regles.md`, une fois par session. La section 2 (confidentialité) s'applique à chaque ligne du rapport.
2. Détecter la stack : suivre `<max>/stacks/DETECT.md`, nature **dev**.
3. Ne jamais ouvrir `.env`, `.env.local` ni un fichier de secrets. Vérifier seulement leur présence avec `ls -a`.

## Étapes

1. **Lire les déclarations.** Ouvrir `.env.example` s'il existe, `docker-compose*` (`environment:`, `env_file:`), `.github/workflows/*` (`env:`, `secrets.`), `vercel.json`.
2. **Lire les usages dans le code.** Chercher `process.env.`, `import.meta.env.`, `env(`, `getenv(`, `os.environ`, `$_ENV`, `%env(`, `runtimeConfig` et les équivalents de la stack.
3. **Croiser** et classer : manquante (lue, non déclarée), orpheline (déclarée, jamais lue), sans repli (lue sans valeur par défaut et absente d'un environnement), exposée (préfixe public comme `NUXT_PUBLIC_`, `NEXT_PUBLIC_` ou `VITE_` sur un nom qui ressemble à un secret : KEY, SECRET, TOKEN, PASSWORD).
4. **Interroger les services** en lecture seule, noms seulement : `vercel env ls` et `gh secret list`. Absent ou non authentifié : « (indispo) ».
5. **Rendre le tableau et proposer les corrections** : nom, constat, `fichier:ligne`, action proposée, sans aucune valeur. Corrections : une ligne d'exemple fictive dans `.env.example`, suppression des orphelines. Appliquer sur accord.

## Points d'arrêt

- Une variable secrète est présente dans un fichier versionné : citer `fichier:ligne`, ne pas recopier la valeur, recommander une rotation.
- Une variable sert au build et au runtime à la fois : demander laquelle est attendue.
- Les services distants demandent une authentification : noter « (indispo) » et poursuivre sur les fichiers.

## Ce qu'il ne fait pas

- N'affiche aucune valeur, même partielle, et ne déchiffre rien.
- Ne crée, ne modifie ni ne supprime une variable sur Vercel ou GitHub : c'est `/max:ci` ou `vercel:env`, sur accord.
- Ne cherche pas de secrets dans l'historique git : `/max:secrets`.
