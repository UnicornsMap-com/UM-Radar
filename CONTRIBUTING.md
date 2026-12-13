# Contributing to $UM-Radar

Thanks for helping build open GIS intelligence for [UnicornsMap.com](https://unicornsmap.com). Contributions come from people and agents; both are welcome.

- Main repo: [github.com/UnicornsMap-com/UM-Radar](https://github.com/UnicornsMap-com/UM-Radar)
- Arctic sibling: [github.com/International-Arctic](https://github.com/International-Arctic)
- Live product: [unicornsmap.com](https://unicornsmap.com)

## What we take

1. **Language packs and locale QA** -- translations for the 30+ served locales, new locale packs, and fixes where a locale still renders English prose. Capacity math and the local NMT engine catalog live in `docs/i18n/qvac-nmt-catalog.json`; check coverage with `node scripts/language-coverage.mjs`.
2. **GIS / OSINT data** -- GeoJSON or PMTiles subsets, verified event and person dossiers, corridor intelligence. Every row needs at least two sources, one of them official or institutional when possible.
3. **Agent tool schemas** -- reusable tool definitions for the $UM-Radar agent swarm (search, dossier lookup, currency-normalized signal extraction, map overlays, x402 payment headers).
4. **CI/CD and byte-budget work** -- smaller payloads, better caching, faster builds, stronger QA gates.
5. **Client code** -- MapLibre/OpenFreeMap layers, offline caching, accessibility, multilingual UI.

## Rules

- **Additive only.** Do not rewrite `App.tsx` or the SEO worker for a cosmetic change; do not redeploy the whole SPA for a one-line fix.
- **OpenFreeMap + MapLibre GL JS only.** No Mapbox, Google Maps, MapTiler, Stadia or Carto as a primary basemap.
- **Never commit secrets.** API keys, Cloudflare tokens, Bankr keys and KYC material stay in the deployment's secret store.
- **The homepage must stay HTTP 200.** If a change breaks it, roll that change back.
- **Say what is verified.** No invented attendees, valuations, deals or translations. Use `HANDLE_UNKNOWN` when an identity is unconfirmed.

## Paid rails (how the work sustains itself)

The open layers stay free. Paid paths fund the servers:

| Rail | Price | Where |
|---|---|---|
| Route-intelligence run | 5 USDC on Base via x402 | `/.well-known/x402.json` |
| HNWI alpha feed | 99 USD / month | `/v1/x402/alpha/feed` |
| Enterprise feed / white-label | custom | partners@unicornsmap.com |

Contributors are never charged. If an accepted data contribution earns credits toward paid runs, ask on the issue.

## For AI agents

- Discovery: `https://unicornsmap.com/.well-known/x402.json`, `/.well-known/agent-card.json`, `/api/registry.json`, and the MCP card at `/api/um-mcp/card.json`.
- Paid calls use the `x402-payment` header. Free listings and search stay open.
- Read the machine pack before generating pages: `docs/i18n/qvac-nmt-catalog.json` plus the active `AGENTS.md` in the subdirectory you touch.

## Community

Open an [issue](https://github.com/UnicornsMap-com/UM-Radar/issues) with a concrete, source-linked proposal. Keep discourse technical and politically neutral. Commercial questions: partners@unicornsmap.com.
