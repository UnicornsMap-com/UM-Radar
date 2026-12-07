# Nordic Locale Framework (NORDIC-LOCALE v1.0)

**Status:** active · **Owner:** @alexdolbun · **Applies to:** UnicornsMap.com `$UM-Radar` worker (`um-radar-seo-worker.js`) and every event/person/org node served from it.
**Goal 2026-2036:** make UnicornsMap a non-USD-first product. A visitor from Oslo, Stockholm, Copenhagen, Helsinki or Reykjavík should see prices, language and payment rails that feel local before they see a single dollar.

## 1. Why this exists

The Nordic market is small in population and large in capital: sovereign wealth (NBIM), family-owned industrial groups (Ferd, Wallenberg), private-equity houses (EQT, Axcel, Cubera), venture (Antler, NVCA) and a dense event calendar. It is also a high-trust market where English "works" but does not convert. The rule is simple:

> **Local language + local currency first; English stays the canonical fallback, never the default.**

## 2. Locale tiers

| Tier | Locales | Meaning |
|---|---|---|
| A - enabled | `nb` (bokmål), `nn` (nynorsk), `sv`, `da`, `fi` | Full route, labels, localized headline/summary/body on supported nodes. |
| B - review-gated | `se` (Northern Sámi), `is`, `fo`, `kl` | Route may exist but is **not enabled** until a native reviewer signs off. |
| C - fallback | `en` | Canonical content, `x-default` hreflang target. |

Norwegian has two official written standards (`nb`, `nn`), and Sámi is an official language of Norway. Tier B exists so that Sámi, Icelandic, Faroese and Greenlandic can join **with a native reviewer**, not with machine-invented text. A half-translated page is worse than an English one.

Source of truth for the machine-readable list: [`nordic-locales.json`](./nordic-locales.json).

## 3. Node contract - what must be localized

For every event, person or organization node:

1. `name` / `title` - keep proper names untranslated (person names, company names, event brand). Translate only generic descriptors.
2. `sub` - one-line factual summary: date, venue, organizer, edition, currency.
3. `desc` - the long OSINT body. Translations are optional per locale, but if a locale route is promoted it must carry a native `desc` in `tr.<lang>`, not English.
4. `venue` / `city` / `country` - street addresses stay in the local script; city names use the local endonym (Oslo, København, Stockholm, Helsingfors/Helsinki - pick the form the local audience searches).
5. `handle` - only if verified. Unverified handles stay `HANDLE_UNKNOWN`; never guess `@wiersholm`-style handles.
6. Labels - every enabled locale must translate the `I18N_LABELS` key set (contacts, osint, rel, opco, ccy, group, collect, disc, srcLabel, ue*, team, srcPhoto, gallery, legal, press, alpha*, opcoEmpty, outlook*).

## 4. Currency-first rules

- **Local currency first in every list.** Norwegian nodes: `NOK` before `USD`, then the rest. Swedish `SEK`, Danish `DKK`, Finnish `EUR`, Icelandic `ISK`.
- **x402 settlement currency follows the node's jurisdiction** (`x402Currency: "NOK"` on Norwegian nodes) while USD remains the accounting unit of the alpha feed.
- **Never convert away the local unit.** Show the local number the organizer published, then the USD equivalent with the rate date.
- **A rate is not a fact about the company.** FX lines carry a timestamp; valuations are always quoted in the currency and date the source used.

## 5. Translation canon

- No invented people, titles, employers, attendees or valuations.
- Organizer-published titles are kept verbatim (e.g. "Director General, National Security Agency" or "Chair, Schibsted and Delivery Hero") and translated only as a gloss.
- Honorifics: Nordic business language is informal by default (`du`/`du`/`du`/`sinä`). Use Mr./Ms. only when the source does, or when the person's own public profile does.
- One name = one node. Never merge similar names (see `NAME-DISAMBIG` in the anti-patterns list).
- Numbers, dates and times: ISO date in data, local written form in prose (`3. desember 2026`), 24-hour clock.

## 6. Pun and wordplay policy

Puns are allowed on **concepts**, never on:

- personal names,
- money amounts or valuations,
- legal status (charged / convicted / acquitted),
- deceased people or sensitive events.

Allowed example from this event: *Buy Out* is the event's own brand; Norwegian glosses it once as *oppkjøp / kjøpe ut* because "buy out" and "oppkjøp" describe the same transaction. The pun is a gloss, marked as such, and never replaces the factual sentence.

Test before shipping a pun: (a) back-translate it; (b) confirm the factual claim is unchanged without the pun; (c) if the pun does not survive translation, keep the plain meaning and drop the joke.

## 7. Route and hreflang pattern

- Route: `/{lang}/radar/{slug}` for events, `/{lang}/person/{slug}` for people. English stays at `/radar/{slug}`.
- Every page emits the reciprocal hreflang cluster for all enabled locales plus `x-default` → English canonical.
- `og:locale` comes from `I18N_SEO[lang].ogLocale` (`nb_NO`, `nn_NO`, `sv_SE`, `da_DK`, `fi_FI`).
- Language switcher order is `ALL_LANGS`; add a locale there **and** in `I18N_SEO` or it will not be reachable.

## 8. QA gate (NORDIC-QA)

Run [`qa-nordic.sh`](./qa-nordic.sh) for a slug, or by hand:

```bash
./docs/i18n/qa-nordic.sh nordic-buy-out-forum-2026
```

Gate checks:

1. HTTP 200 for `en nb nn sv da fi`.
2. `<html lang="…">` matches the locale.
3. `x402` commerce block present.
4. hreflang cluster count is stable across locales (27 on the worked example).
5. Native `sub` and `desc` appear on the localized page (grep a native phrase, not a translated name).
6. No English sentence in the headline block of a promoted locale.
7. Person pages for the key people return 200 in their own locale.
8. Homepage `/` returns 200 after deploy (rollback gate).

## 9. Commerce readiness - "ready to buy"

A Nordic node is commerce-ready when it carries:

- the x402 collect button with the node's settlement currency (NOK on Norwegian nodes),
- the alpha-feed tier ($99/mo HNWI premium) and the Bankr affiliate link,
- a listing contact (`partners@unicornsmap.com`) and the 5 USDC profile listing path,
- a local-currency line before any USD line.

No unicorn, AUM or deal value is ever added to make a page look richer. Empty is a valid state.

## 10. Community contribution flow

The Nordic community (lawyers, VCs, family offices, journalists, native speakers) joins like this:

1. **Locale PR** - add or complete `I18N_SEO[lang]` + `I18N_LABELS[lang]` + a `nordic-locales.json` entry; a native reviewer signs the locale off by opening a PR titled `locale: <lang> native review`.
2. **Event node PR** - a pack under `docs/` following the node shape (event + people + orgs + sources), one node per file, `HANDLE_UNKNOWN` when unverified.
3. **Correction PR** - attach the public source URL; corrections are additive and never delete a verified claim without a replacement source.
4. **Review checklist** - the maintainer applies the QA gate in §8 plus the canon in §5/§6 before merge.

Tier B locales (`se`, `is`, `fo`, `kl`) start as a volunteer issue: "native reviewer wanted".

## 11. Anti-patterns

- Machine-translating a Sámi or Icelandic page and shipping it as "native".
- Guessing an organizer X handle.
- Putting the USD number first on a NOK page.
- Punning on a person's name or on a court status.
- Merging two people with similar names (the `Yehoshua Abramovich ≠ Roman Abramovich` rule).
- Adding a unicorn valuation the source did not publish.
- Enabling a locale route without adding it to `ALL_LANGS` (invisible locale).

## 12. Worked example - Nordic Buy Out Forum 2026

- Event: `nordic-buy-out-forum-2026`, Clarion Hotel The Hub, Oslo, 3 December 2026, Wiersholm × NVCA, 16th edition.
- Locales: `nb nn sv da fi` enabled; `se` review-gated.
- Currency: NOK first, x402 settlement NOK.
- People: 23 organizer-listed speakers as person nodes (Stoltenberg, Skogen Lund, Reiten, Grimeland, Groth and others), each with organizer sources.
- Orgs: Wiersholm, NVCA, Antler Global, Antler Nordics, Ferd, Kongsberg Gruppen, Norges Bank Investment Management (NBIM), Schibsted, Delivery Hero, Inflexion, Bain & Company, Jefferies, EQT, DNB Carnegie, Axcel, Cubera, Blue Owl, HitecVision and others.
- Live check: `./docs/i18n/qa-nordic.sh nordic-buy-out-forum-2026` → PASS (6/6 locales 200, x402 present, 27 hreflang).

## 13. Implementation map

| Concern | File |
|---|---|
| Locale SEO blocks | `unicornsmap-com/um-radar-seo-worker.js` → `I18N_SEO` |
| UI labels | same file → `I18N_LABELS` |
| Language switcher | same file → `ALL_LANGS` |
| Locale node translations | event/person node `tr.{lang}.{name,title,sub,desc,venue}` |
| Event pack generator | `unicornsmap-com/scripts/gen-nbof-2026-pack.py` |
| QA | `docs/i18n/qa-nordic.sh` |
| Machine-readable locale registry | `docs/i18n/nordic-locales.json` |
