# Splintershards (SPS) Docs

Standalone documentation site for Splintershards (SPS), split from the Splinterlands docs repo.

| Site | Subdomain | Source |
| --- | --- | --- |
| SPS | `sps.splinterlands.com` | this repository |

## Run locally

```powershell
docker compose up -d --build
```

Open `http://sps.localhost:8080/`. If this name does not resolve on your machine, add this line to your hosts file:

```text
127.0.0.1 sps.localhost
```

To stop the local server:

```powershell
docker compose down
```

## Build and self-host

`docker compose build` builds the SPS site and serves it from nginx at the root. Point `sps.splinterlands.com` at the server and terminate HTTPS at nginx or your reverse proxy.

## Configuration notes

- `mkdocs.yml` — site config; `site_url` uses `${SITE_URL}` and is replaced at build time (do not hardcode localhost in production).
- `mkdocs.local.yml` — local override (`http://localhost:8000/`).
- `repo_url` / `edit_uri` in `mkdocs.yml` still point at the original `steem-monsters/docs` repo; update them to this repository's URL after creating it on GitHub.
