# Notes

Application de prise de notes composée d'une interface React et d'une API Express. Les notes sont enregistrées dans le fichier `notes-backend/db.json`.

## Prérequis

- Node.js et npm

## Lancer le projet

Ouvrez deux terminaux à la racine du projet.

Dans le premier, démarrez le backend :

```powershell
cd notes-backend
npm install
node server.js
```

L'API démarre à l'adresse `http://localhost:3001`.

Dans le second, démarrez le frontend :

```powershell
cd notes-frontend
npm install
npm run dev
```

Ouvrez ensuite l'adresse locale indiquée par Vite dans le terminal.

## Structure

- `notes-frontend/` : interface React, TypeScript et Vite.
- `notes-backend/` : API REST Express et stockage des notes dans `db.json`.

Consultez les README de chaque dossier pour plus de détails :

- [Frontend](./notes-frontend/README.md)
- [Backend](./notes-backend/README.md)

## Lancer avec Docker

Prérequis : Docker Desktop démarré. Node et MySQL ne sont pas nécessaires sur le PC.

```bash
cp .env.example .env      # puis choisir un mot de passe
npm run docker:up         # production : http://localhost:8080 (API sur :3001)
npm run docker:dev        # développement avec rechargement : http://localhost:5173
npm run docker:down       # arrêter (les notes sont conservées)
npm run docker:reset      # arrêter et effacer la base (db/init.sql sera rejoué)
```

Lancer les tests dans le conteneur (mode dev démarré) :

```bash
docker compose -f docker-compose.yml -f docker-compose.dev.yml exec frontend npm run test:run
```