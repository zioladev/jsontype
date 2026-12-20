# Container image for jsontype.
FROM oven/bun:1.3-slim
WORKDIR /app

# Lockfile first so the install layer caches, and --frozen-lockfile fails the
# build instead of silently resolving different versions. There are no runtime
# dependencies; --production skips the typecheck-only dev dependencies.
COPY package.json bun.lock ./
RUN bun install --frozen-lockfile --production

# Bundle the frontend into src/page.gen.ts, which server.ts imports.
COPY . .
RUN bun run build

# SQLite storage for saved shares.
ENV NODE_ENV=production \
    JSONTYPE_DB=/data/jsontype.sqlite
RUN mkdir -p /data

# Default server port.
EXPOSE 3000
CMD ["bun", "server.ts"]
