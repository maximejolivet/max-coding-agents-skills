# FastAPI

```bash
grep -iE '^[[:space:]"]*fastapi([^a-z-]|$)' pyproject.toml requirements.txt 2>/dev/null
```

Lire `## core`, puis la section de la nature (tableau : `<max>/stacks/detect.md`). La stack Python (`python`) s'applique aussi.

---

## core

- Signaux : dépendance `fastapi` dans `pyproject.toml` ou `requirements*.txt`.
- Modèles Pydantic (v2) pour l'entrée et la sortie ; `response_model` sur chaque route.
- Injection de dépendances par `Depends` ; `Annotated[..., Depends(...)]` dans le nouveau code.
- Démarrage et arrêt par `lifespan`, pas par `on_event` (déprécié).
- Routes groupées dans des `APIRouter`, un par domaine.
- Commandes : `fastapi dev` ou `uvicorn`, `pytest`.

---

## dev

- `async def` seulement si l'appel interne est `await`able. Une fonction `def` bloquante reste en `def` : FastAPI l'exécute dans un pool de threads.
- Codes HTTP explicites (`status_code=`), erreurs avec `HTTPException`.
- Tâches après réponse avec `BackgroundTasks`, pas de tâche sans suivi.
- Configuration typée avec `pydantic-settings`.

---

## review

- Appel bloquant (requête SQL synchrone, `requests`, lecture de fichier) dans un `async def`.
- Route sans `response_model` : des champs internes sortent dans la réponse.
- Route sans dépendance d'authentification alors que les routes voisines en ont une.
- `CORSMiddleware` avec `allow_origins=["*"]` et `allow_credentials=True`.
- Session de base de données ouverte dans une dépendance sans fermeture dans `finally`.

---

## security

- Authentification : `OAuth2PasswordBearer` ou jeton signé ; algorithme JWT fixé à la vérification, jamais lu depuis le jeton.
- Documentation `/docs` et `/openapi.json` désactivée en production si l'API n'est pas publique.
- Limitation de débit au niveau du proxy ou d'un middleware.
- Audit des dépendances : `pip-audit`.

---

## test

- `TestClient` ou `httpx.AsyncClient` avec `ASGITransport`.
- Remplacer les dépendances (`app.dependency_overrides`) pour la base et les services externes.
- `pytest` avec fixtures pour la base de test.

---

## deploy

- `uvicorn` derrière un proxy : `--proxy-headers` et `--forwarded-allow-ips` réglés.
- Point de santé dédié pour la sonde (`/health`), sans accès à la base si possible.
- Plusieurs workers : `gunicorn` avec la classe `uvicorn.workers.UvicornWorker`, ou `uvicorn --workers`.
