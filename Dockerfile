# Build the static Cooklang site.
FROM ghcr.io/cooklang/cookcli:0.42.0 AS build

WORKDIR /src
COPY *.cook /src/
COPY *.jpg /src/
COPY *.png /src/
COPY *.webp /src/
RUN cook build web /tmp/site

# Serve the generated site.
FROM ghcr.io/static-web-server/static-web-server:2.32.1

COPY --from=build /tmp/site /site

ENV SERVER_ROOT=/site \
    SERVER_PORT=8080

USER 65532:65532

EXPOSE 8080
