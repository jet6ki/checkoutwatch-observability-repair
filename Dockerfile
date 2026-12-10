FROM node:22.14.0-bookworm-slim
WORKDIR /app
COPY package.json package-lock.json ./
RUN npm ci --omit=dev && npm cache clean --force
COPY server.js ./
USER node
EXPOSE 8080
HEALTHCHECK --interval=5s --timeout=3s --start-period=5s --retries=3 CMD node -e "require('node:http').get('http://localhost:8080/health',r=>{if (r.statusCode !== 200) process.exit(1); r.on('data', () => {}); r.on('end', () => process.exit(0));}).on ('error', () => process.exit(1))"
