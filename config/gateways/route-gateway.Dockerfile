# route-gateway — glibc Node 24 image so @ruvector/rvf and @ruvector/ruvllm resolve their
# prebuilt linux-{x64,arm64}-gnu native bindings (node:*-alpine is musl and has none).
FROM node:24-slim@sha256:f3690d9da7fcdea20facb2f14f08cbd0f6e442164d8b4bae44f11e850597b48f

WORKDIR /app

# Install first, from the manifests alone, so dependency layers cache across code-only changes.
COPY package.json package-lock.json ./
RUN npm ci --omit=dev

COPY scripts ./scripts
COPY config/routing ./config/routing

ENV GATEWAY_PORT=4000
EXPOSE 4000

CMD ["node", "scripts/gateway-server.mjs"]
