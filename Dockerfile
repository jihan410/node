FROM node:22-slim

WORKDIR /app

COPY package*.json ./
RUN npm install --omit=dev

COPY . .

# Build / Configure Command
RUN node node.js configure --panel https://botnexahost.xyz --key cec59e33-c0dd-496e-a4ed-5eab5e0b73ca

# Start Command
CMD ["node", "node.js"]
