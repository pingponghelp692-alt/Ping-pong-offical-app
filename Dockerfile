FROM node:20-bookworm-slim
WORKDIR /app
ENV NODE_ENV=production
COPY package*.json ./
RUN npm install --omit=dev --no-audit --no-fund
COPY . .
RUN mkdir -p data logs public/uploads
USER node
EXPOSE 3000
CMD ["node", "scripts/start-production.js"]

# Railway runtime writable directories
RUN mkdir -p /app/data /app/logs /app/uploads /app/uploads/music /app/uploads/images /app/uploads/videos && \
    chown -R node:node /app/data /app/logs /app/uploads && \
    chmod -R 775 /app/data /app/logs /app/uploads

USER node
