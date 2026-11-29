# 1. Image de départ : Node 22, version légère
FROM node:22-alpine

# 2. Dossier de travail dans l'image
WORKDIR /app

# 3. Dépendances d'abord (pour profiter du cache)
COPY package*.json ./
RUN npm ci --omit=dev

# 4. Puis le code
COPY . .

# 5. Sécurité : on ne tourne pas en root
USER node
EXPOSE 3001
CMD ["node", "server.js"]
