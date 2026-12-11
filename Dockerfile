# scratch-basiertes Image: nur ein statisches Rust-Binary, keine OS-Pakete, die CVEs mitbringen könnten.
FROM ghcr.io/static-web-server/static-web-server:2
COPY index.html /public/
ENV SERVER_ROOT=/public \
    SERVER_PORT=8080 \
    SERVER_HEALTH=true \
    SERVER_SECURITY_HEADERS=true
USER 65534:65534
EXPOSE 8080
