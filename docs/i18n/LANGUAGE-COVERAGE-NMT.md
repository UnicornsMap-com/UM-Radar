# Local NMT language coverage: 23 served locales, 100+ target

Status: 2026-12-12. The engine catalog `qvac-nmt-catalog.json` is shared with
ArcticTradeLanes.com (`International-Arctic/Arctic-Trade-Lanes`, `data/qvac-nmt-catalog.json`,
commit `a6839002d`), where the executable coverage gate `scripts/language-coverage.mjs`
and the `language-packs` CI workflow live. This document is the UM-side record,
because the UM codebase is served from the local workspace and this repository
carries the specification.

## What the QVAC family provides (offline NMT)

| Engine | Family | en<-> languages | Footprint | Hardware |
|---|---|---|---|---|
| bergamot | Firefox Translations / Marian SSRU | ar cs es fr it ja pt ru zh | ~17-42 MB per direction | CPU |
| indictrans2 | IndicTrans2 (GGML) | 22 Indic languages | GB-scale | Vulkan / Metal / OpenCL / CUDA |
| euro-nano | TranslatePsy-EuroNano | de es fr it pt fi cs nl sv | ~36 MB | CPU (intgemm) |
| afri-nano | TranslatePsy-AfriNano | 8 African languages | ~36 MB | CPU (intgemm) |
| afrislm | TranslatePsy-AfriSLM (0.8B / 2B / 4B) | 19 Sub-Saharan African languages | 0.8-4B params | phone / laptop |

Sources: `docs.qvac.tether.io` (translation addon), Hugging Face `qvac/TranslatePsy-*`
model cards, `qvac.tether.io` blogs.

## UnicornsMap served locales against the catalog

| Locale | Coverage | Engine(s) |
|---|---|---|
| en | source | |
| ar | direct | bergamot |
| de | direct | euro-nano |
| el | pivot | |
| es | direct | bergamot / euro-nano |
| fr | direct | bergamot / euro-nano |
| he | pivot | |
| hi | direct | indictrans2 |
| id | pivot | |
| it | direct | bergamot / euro-nano |
| ja | direct | bergamot |
| kk | pivot | |
| ko | pivot | |
| nl | direct | euro-nano |
| pl | pivot | |
| pt | direct | bergamot / euro-nano |
| ru | direct | bergamot |
| sv | direct | euro-nano |
| th | pivot | |
| tr | pivot | |
| uk | pivot | |
| vi | pivot | |
| zh | direct | bergamot |

12 of 23 have a direct engine. The 10 pivot locales still translate (X -> en -> Y)
with two Bergamot hops; nothing is unsupported.

## Path to 100+

1. English pivot is the scaling law: N languages need ~N pairs, not N^2
   (QVAC's own figure: 26 languages = 50 pairs instead of 650).
2. Every new Bergamot or EuroNano-class pack adds a locale to the `direct` set;
   the catalog is data, so a new pack is one JSON entry, no code.
3. IndicTrans2 already covers 22 Indic languages -- adding them as served locales is
   a product decision (page content), not an NMT limitation.
4. Community packs (Hugging Face `qvac` org, Pirate Face magnets for distribution)
   can be validated by the same gate before a locale is switched on.
5. The gate is the contract: a locale may be added to `LOCALES` only if
   `language-coverage` reports it `direct` or `pivot`, and the x402 money-path pack
   for it is complete (`scripts/x402-i18n-qa.mjs --strict-leak` on the ATL side).

## Contributing

- New engine entry or language list correction: PR to `docs/i18n/qvac-nmt-catalog.json`
  here, mirrored to the ATL catalog.
- New locale edition: the locale must render real content (never English under a
  localized chrome) -- see the standing UM i18n caveats in AGENTS.md.
