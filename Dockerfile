FROM node:22-slim

RUN apt-get update && apt-get install -y \
    git \
    curl \
    python3 \
    build-essential \
    && rm -rf /var/lib/apt/lists/*

# Install pi coding agent — pinned to match piguild peer dependency
RUN npm install -g @mariozechner/pi-coding-agent@0.64.0

WORKDIR /app

# Build piguild Discord extension from GitHub (TypeScript → dist/)
ARG PIGUILD_REPO=https://github.com/aboros/piguild.git
ARG PIGUILD_REF=main
RUN git clone --depth 1 --single-branch --branch "${PIGUILD_REF}" "${PIGUILD_REPO}" /app/piguild
WORKDIR /app/piguild
RUN npm ci && npm run build && npm prune --omit=dev

WORKDIR /app

# Mount points (see compose)
VOLUME ["/workspace", "/app/config", "/root/.pi"]

ENV PIGUILD_CONFIG=/app/config/piguild.config.json

CMD ["sh", "-c", "rm -f /app/config/piguild.state.json.lock && pi -e /app/piguild/dist/index.js --no-session"]
