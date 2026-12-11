# B3nScan Website

Statische Projektseite für [B3nScan](https://github.com/herrbenn/b3nscan), erreichbar unter https://scanner.b3ncloud.net.

Die Download-Buttons holen das neueste Release per GitHub-API; bei einem neuen Release ist kein Website-Update nötig.

## Betrieb mit Docker

Jeder Push auf `main` baut `ghcr.io/herrbenn/b3nscan-website:latest` (static-web-server auf `scratch`, läuft als Nicht-Root, read-only).

```sh
docker compose pull && docker compose up -d
```

Der Container hängt im externen Docker-Netz `cybernews_default` und lauscht auf Port `3005`; der Reverse Proxy im selben Netz leitet `scanner.b3ncloud.net` auf `http://b3nscan-website:3005` weiter. Health-Check: `/health`.
