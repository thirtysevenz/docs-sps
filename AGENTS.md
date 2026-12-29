# AGENTS.md — SPS Docs AI Guide

## What to Do

### Internal Links
Use root-relative paths starting with `/`:

```markdown
[Reward Pools](/rewards.md)
[Delegated Proof of Stake](/sps-chain/delegated-proof-of-stake-dpos.md)
```

Keep external links (splinterlands.com, peakd.com, etc.) as absolute URLs.

### Images
Images are served from CloudFront at `https://d36mxiodymuqjm.cloudfront.net/docs/images/sps/`. Use absolute CloudFront URLs:

```markdown
![SPS Icon](https://d36mxiodymuqjm.cloudfront.net/docs/images/sps/sps-favicon.png)
```

### Nav Structure
Edit `mkdocs.yml` directly (at the repository root) to add or modify navigation entries using standard indentation.

### New Pages
Whenever you create a new page, register it under `nav` in `mkdocs.yml` so it appears in the sidebar. Keep new pages concise, accurate, and self-contained.

## What NOT to Do

### Links
Do NOT link to `support.splinterlands.com` for active gameplay docs. Document the feature internally instead.

Do NOT use `https://docs.splinterlands.com/` absolute URLs internally. Always use root-relative `/path` references.

Do NOT reintroduce `next.splinterlands.com` or `www.` subdomains. Standardize to `splinterlands.com`.

### Configuration
Do NOT hardcode `site_url` to `http://localhost:8000/` in production `mkdocs.yml` files — preserve `${SITE_URL}`. Use `mkdocs.local.yml` for local testing overrides.

### Repository Hygiene
Do NOT commit credentials, secrets, API keys, or private keys to the repository.
