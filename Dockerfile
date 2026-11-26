# Dierennetwerk prototype: statische site geserveerd door Caddy
FROM caddy:2.8-alpine
COPY Caddyfile /etc/caddy/Caddyfile
COPY public/ /srv/
