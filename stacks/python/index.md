# Python

```bash
ls pyproject.toml requirements.txt setup.py setup.cfg Pipfile 2>/dev/null
```

Lire `## core`, puis la section de la nature (tableau : `<max>/stacks/detect.md`). Ce fichier couvre le langage. Un framework Python (Django, FastAPI, Flask) a sa propre ressource, lue en plus.

---

## core

- Signaux : `pyproject.toml`, `requirements*.txt`, `setup.py`, `setup.cfg`, `Pipfile`.
- Environnement isolé : `uv`, `poetry` ou `venv`, selon le lockfile présent. Ne jamais installer dans le Python du système.
- Dépendances épinglées par le lockfile ; en CI, installer avec le lockfile (`uv sync --frozen`, `poetry install --no-root`, `pip install -r` avec versions fixées).
- Commandes : `ruff check`, `ruff format --check`, `mypy` ou `pyright` si configuré, `pytest`.
- Secrets lus dans l'environnement ; `.env` jamais versionné.

---

## dev

- Chemins avec `pathlib.Path`, pas de concaténation de chaînes.
- Pas de valeur par défaut mutable (`def f(x=[])`) ; utiliser `None`.
- Gestionnaires de contexte (`with`) pour les fichiers, connexions et verrous.
- Données structurées avec `dataclass` ou des modèles Pydantic, pas des dictionnaires à rallonge.
- `logging` plutôt que `print` dans le code de production.
- Exceptions précises, jamais `except:` nu.

---

## review

- `except:` ou `except Exception: pass` qui avale l'erreur.
- `eval`, `exec` ou `pickle.loads` sur une donnée non fiable.
- `subprocess` avec `shell=True` et une entrée utilisateur.
- `yaml.load` sans `SafeLoader`.
- `assert` utilisé pour valider une entrée : il disparaît avec `python -O`.
- Appel bloquant dans une fonction `async`.

---

## security

- Audit des dépendances : `pip-audit` sur le lockfile, ou l'équivalent du gestionnaire.
- `bandit -r` si installé : lire les constats, ne pas les désactiver sans raison écrite.
- Secrets jamais écrits dans le code, les logs ni les exceptions.
- Désérialisation : JSON ou formats déclaratifs, pas de `pickle` venant de l'extérieur.

---

## test

- `pytest`, fixtures pour les données, `monkeypatch` pour l'environnement.
- Pas de réseau dans les tests unitaires : simuler les appels externes.
- Couverture de la logique nouvelle, pas seulement des lignes.

---

## deploy

- Image Docker avec une base slim, dépendances installées depuis le lockfile.
- Processus lancé sans root.
- Variables d'environnement pour la configuration, pas de fichier de config secret dans l'image.
