# FROM node:24-bookworm-slim
FROM ghcr.io/anomalyco/opencode:2.5.1

ENV NODE_ENV=production
ENV NPM_CONFIG_UPDATE_NOTIFIER=false
ENV NPM_CONFIG_FUND=false
ENV NPM_CONFIG_AUDIT=false

# RUN apt-get update \
#     && apt-get install -y --no-install-recommends \
#         bash \
#         ca-certificates \
#         curl \
#         git \
#     && rm -rf /var/lib/apt/lists/*
RUN apk add --no-cache bash ca-certificates curl git nodejs npm

# RUN npm install -g \
#         opencode-ai@latest \
#         typescript-language-server@latest \
#         typescript@latest \
#     && npm cache clean --force
RUN npm install -g typescript-language-server typescript \
    && npm cache clean --force

# The Render plugin is off until V2 operates. It can be V1 only.
# RUN curl -fsSL https://raw.githubusercontent.com/render-oss/render-opencode-plugin/main/install.sh \
#     | bash -s -- --force

WORKDIR /workspace

COPY start.sh /usr/local/bin/start-opencode
RUN chmod +x /usr/local/bin/start-opencode

EXPOSE 10000

ENTRYPOINT []
CMD ["/usr/local/bin/start-opencode"]
