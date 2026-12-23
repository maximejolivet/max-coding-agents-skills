---
name: php-test
description: "Écrit des tests PHPUnit pour une classe ou un fichier PHP ou Symfony : cas nominal, cas limites, cas d'erreur, en respectant les conventions du dépôt. À utiliser quand Maxime veut des tests pour du code existant ou nouveau. Sous-skill de /max:php ; pour le lancement et le diagnostic général, voir /max:test."
---

# Tests PHPUnit

## Préalables

Racine de Max, notée `<max>` : lancer `(cd -P "<dossier de ce SKILL.md>/../../.." && pwd)`.

1. Lire `<max>/references/regles.md`, une fois par session.
2. Lire `<max>/stacks/symfony/index.md`, section `dev`, si le projet est Symfony.

## Étapes

1. Lire la classe cible pour comprendre sa logique et ses dépendances.
2. Inspecter `tests/` pour relever la structure, la classe de base, le nommage des méthodes et l'usage des data providers. Suivre ce qui existe.
3. Choisir le type de test :
   - Unitaire dans `tests/Unit/`, en miroir de `src/`, sans kernel. Mocker les interfaces, pas les classes concrètes.
   - Fonctionnel dans `tests/Functional/`, sans mock de base de données, avec les fixtures du projet.
4. Couvrir le cas nominal, au moins un cas limite (`null`, vide, valeur extrême) et au moins un cas d'erreur.
5. Utiliser un data provider dès que trois cas ou plus testent la même méthode.
6. Lancer les tests créés, puis la suite complète du fichier touché.

Assertions : `assertSame` d'abord, puis `assertEquals`, puis `assertTrue` seulement si rien d'autre ne convient. Un test vérifie un comportement.

## Points d'arrêt

- Le test échoue : décider s'il révèle un bug dans le code ou un test faux. Ne jamais adapter le test au code sans le dire.
- Une fixture manque : la signaler, la créer seulement si Maxime accepte.

## Ce qu'il ne fait pas

- Ne déclare pas un test « passé » sans l'avoir lancé.
- Ne mocke pas la base dans un test fonctionnel.

## Annexe

Le fichier de test complet, avec imports, classe et méthodes, prêt à exécuter, et la commande qui l'a lancé avec son résultat.
