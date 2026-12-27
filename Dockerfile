
FROM node:22-bookworm-slim

WORKDIR /app

RUN apt-get update && apt-get install -y unzip \
    && rm -rf /var/lib/apt/lists/*

COPY lamma-stage11-clean.zip /tmp/project.zip

RUN unzip -q /tmp/project.zip -d /app \
    && rm /tmp/project.zip

WORKDIR /app/lamma

RUN npm install --omit=dev

ENV NODE_ENV=production

EXPOSE 3000

CMD ["npm", "start"]
