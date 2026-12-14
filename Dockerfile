FROM node:22-slim

WORKDIR /app

COPY package*.json ./
RUN npm install --omit=dev

COPY . .

CMD ["sh", "-c", "node node.js configure --panel https://botnexahost.xyz --key 62ce2397-5a4d-4426-8f70-e08ee5000b74 && node node.js"]
