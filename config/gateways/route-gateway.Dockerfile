# route-gateway — glibc Node 24 image so @ruvector/rvf and @ruvector/ruvllm resolve their
# prebuilt linux-{x64,arm64}-gnu native bindings (node:*-alpine is musl and has none).
FROM node:24-slim@sha256:57701ab7c5e907b8a28c043c4ae5dad66156fc2016bc05602f07d688cf2c0202

WORKDIR /app

# Install first, from the manifests alone, so dependency layers cache across code-only changes.
COPY package.json package-lock.json ./
RUN npm ci --omit=dev

COPY scripts ./scripts
COPY config/routing ./config/routing

ENV GATEWAY_PORT=4000
EXPOSE 4000

CMD ["node", "scripts/gateway-server.mjs"]
