# syntax=docker/dockerfile:1

# Build stage
FROM node:20-bookworm-slim AS build
WORKDIR /app

# Install deps (include dev deps for Nuxt build)
COPY package.json package-lock.json* ./
RUN npm ci

# Build
COPY . .
RUN npm run build


# Runtime stage
FROM node:20-bookworm-slim AS runtime
WORKDIR /app

ENV NODE_ENV=production
# Nuxt/Nitro runtime listens here
ENV NITRO_HOST=0.0.0.0
ENV HOST=0.0.0.0

# Port is intentionally not hardcoded here.
# Most platforms (including many PaaS) provide PORT, and Nuxt/Nitro will respect it.

# Copy the built output only
COPY --from=build /app/.output ./.output

# Ejecutar como usuario no-root
RUN chown -R node:node /app
USER node

EXPOSE 3000

CMD ["node", ".output/server/index.mjs"]
