FROM node:25-bookworm-slim@sha256:81db02c4b671288a03915da9534dbd54f96d0e7c24d80ccc54f5b36b2e684370
ENV NODE_ENV=production HOST=0.0.0.0 PORT=4174
WORKDIR /app
COPY --chown=node:node index.html 404.html favicon.svg social-preview.png robots.txt sitemap.xml ./
COPY --chown=node:node .well-known ./.well-known
COPY --chown=node:node scripts/build.mjs ./scripts/build.mjs
COPY --chown=node:node package.json server.mjs routing.mjs ./
RUN node scripts/build.mjs
USER node
EXPOSE 4174
CMD ["node", "server.mjs"]
