FROM alpine:3.24

# Versión de PocketBase fijada (ver .pocketbase-version)
ARG POCKETBASE_VERSION=0.39.7
# Si se sobrescribe la versión, proporcionar también el SHA-256 del ZIP oficial.
ARG POCKETBASE_SHA256=0fe09a4e1a8f6e5b53d206c2e6b94a5812febcb43082d66d69bc8ba4d8e8429c

RUN apk add --no-cache ca-certificates unzip wget \
    && wget -O /tmp/pocketbase.zip "https://github.com/pocketbase/pocketbase/releases/download/v${POCKETBASE_VERSION}/pocketbase_${POCKETBASE_VERSION}_linux_amd64.zip" \
    && printf '%s  %s\n' "$POCKETBASE_SHA256" /tmp/pocketbase.zip | sha256sum -c - \
    && unzip /tmp/pocketbase.zip -d /usr/local/bin \
    && chmod +x /usr/local/bin/pocketbase \
    && rm /tmp/pocketbase.zip

WORKDIR /pb

EXPOSE 8090

# Los datos viven en /pb/pb_data, montado como volumen ./pb_data desde el host.
CMD ["pocketbase", "serve", "--http=0.0.0.0:8090", "--dir=/pb/pb_data"]
