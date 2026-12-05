FROM node:22-slim AS builder

RUN apt-get update && apt-get install -y python3 make g++

WORKDIR /app

COPY package*.json .

RUN npm ci --omit=dev

FROM node:22-slim

WORKDIR /app

RUN chown node:node /app

COPY --from=builder --chown=node:node /app/node_modules ./node_modules

COPY --chown=node:node . .

USER node

EXPOSE 3000

CMD ["node", "src/index.js"]