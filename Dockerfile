# syntax=docker/dockerfile:1.7
ARG NODE_VERSION=26.13.1
ARG PNPM_VERSION=11.15.1

# ---- Base Stage ----
FROM node:${NODE_VERSION}-alpine3.24@sha256:6bd9ab43c0ec0190ca7b2d193906cb8b7edf6e7f4afa43ddeccd6452710bffb5 AS base
ARG PNPM_VERSION
WORKDIR /usr/src/app

# ---- Dependencies Stage ----
FROM base AS deps
ARG PNPM_VERSION
RUN apk upgrade --no-cache && npm install -g pnpm@${PNPM_VERSION}
COPY package.json pnpm-lock.yaml pnpm-workspace.yaml ./
COPY tools ./tools
RUN pnpm install --frozen-lockfile
COPY prisma.config.ts ./
COPY prisma ./prisma
RUN DATABASE_URL="postgresql://user:pass@localhost:5432/db?schema=public" pnpm prisma generate

# ---- Build Stage ----
FROM base AS build
ARG PNPM_VERSION
RUN apk upgrade --no-cache && npm install -g pnpm@${PNPM_VERSION}
COPY --from=deps /usr/src/app/node_modules ./node_modules
COPY . .
RUN pnpm exec eslint "src/**/*.ts" && pnpm test --runInBand && pnpm test:dependency-compat && pnpm build

# ---- Production Dependencies ----
FROM deps AS prod-deps
RUN pnpm prune --prod

# ---- Production Stage ----
FROM alpine:3.24@sha256:be2656061b536c1883c4034790e21d0a09c5aaaf51968b89368a3c0371ea2c9a AS production
ARG NODE_VERSION
RUN apk upgrade --no-cache \
    && apk add --no-cache 'libcrypto3>=3.5.9-r1' 'libssl3>=3.5.9-r1' 'zlib>=1.4-r0' 'nodejs-current~26.13.1' \
    && test "$(node -p 'process.versions.node')" = "${NODE_VERSION}" \
    && addgroup -g 10001 app \
    && adduser -D -u 10001 -G app -h /home/app app

ENV NODE_ENV=production \
    HOME=/home/app
WORKDIR /usr/src/app
COPY --from=build --chown=10001:10001 /usr/src/app/dist ./dist
COPY --from=prod-deps --chown=10001:10001 /usr/src/app/node_modules ./node_modules

# Public RDS roots for verified PostgreSQL connections.
ADD --checksum=sha256:b1711d12bae51838581281e23b6cb97b1074016873b4dafc80ed14002462dd77 --chmod=0444 \
    https://truststore.pki.rds.amazonaws.com/us-east-1/us-east-1-bundle.pem /etc/ssl/certs/rds-us-east-1.pem

USER app

EXPOSE 3000

HEALTHCHECK --interval=30s --timeout=5s --start-period=120s --retries=3 \
  CMD ["node", "-e", "const r=require('node:http').get('http://127.0.0.1:3000/v6/procurement/health',r=>{r.resume();process.exit(r.statusCode>=200&&r.statusCode<300?0:1)});r.setTimeout(4000,()=>{r.destroy();process.exit(1)});r.on('error',()=>process.exit(1))"]
CMD ["node", "dist/main.js"]
