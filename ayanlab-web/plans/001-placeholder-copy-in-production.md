# 001 — Placeholder copy reaches production pages

**Blocking status: REQUIRES-APPROVAL** (the owner must choose the route below before any step runs). TOUCHES-DS: no.

Severity: high (visitor-visible, undermines trust). Canon (full text read, `public-2026.11.06-1`): XP-33 "No placeholder or service text in production" (hard) and DEC-5 "No fabricated proof" (soft; metrics without a source). Detector: not covered; found by reading the copy.

## Problem

Visible on the production build:

- `src/i18n/messages/en.json:147` `"certsBody": "[Certifications such as ISO/IEC 27001 or SOC 2. List only audited certifications.]"`
- `src/i18n/messages/en.json:150-152` `"metricOne": "[Number] products in production"`, `"metricTwo": "[Number] organisations on the platform"`, `"metricThree": "[Percent] uptime, last 12 months"`. Rendered in the home "Business results" strip.
- `src/i18n/messages/en.json:218` `"lead": "Case studies are published only with the customer's approval. The entries below are structure placeholders."`; `:224-233` customer `"[Customer name], [industry]"` and outcomes `"[Measured result, with unit and period]"`. Rendered in the home "Customer stories" section.
- `src/pages/Resources.tsx:21` renders `common.placeholderNote` ("Replace with verified data before publishing.") under each of four resource rows.
- `src/i18n/messages/en.json:262` `"screensNote": "Interface mockup. Replace with production screenshots."`, rendered under "Product screens" on every product detail page (`src/pages/ProductDetail.tsx:91`).
- `src/i18n/messages/en.json:149` `"metricsBody": "[Metric value] [Metric label]"` and `:279` `"useCaseItems": ["[Use case 1]", "[Use case 2]", "[Use case 3]"]`, rendered on every product page (Use cases list). Also `:149` is the home metrics body.
- `src/pages/Legal.tsx:11` renders `common.placeholder` ("Placeholder") and the same note as the lead of the privacy and terms pages.

The same 25 locale files carry these strings.

## Target

Owner chooses one route for each group. Both routes are stated; the tradeoff is in the table.

| Group | Route A | Route B |
|---|---|---|
| Home metrics strip and case stories | Remove both sections from the home page until verified figures exist. Delete the `metrics`, `cases` keys' render calls only; keep the keys for later. | Keep the sections, rewrite each as a statement with no figure or name (for example "Teams run finance, HR and operations on one account"). Remove every bracket. |
| Certifications line | Remove the line. | Replace with a true sentence the owner has approved, or remove. |
| Resources notes | Remove the `placeholderNote` span from `Resources.tsx:21`. | Same. Replace the body copy with real page descriptions. |
| Legal pages | Keep the route, replace the lead with the approved legal text or a single sentence "Published soon" in all 25 locales. | Remove the footer links to `/privacy` and `/terms` until the text exists. |

Tradeoff: Route A ships less content but no false claim. Route B keeps the layout and needs owner-written copy.

## Steps (after the owner chooses)

1. Apply the chosen route to `src/pages/Home.tsx`, `src/pages/Resources.tsx`, `src/pages/Legal.tsx`.
2. For each locale file in `src/i18n/messages/*.json`, apply the same copy change to the same keys. Keep the key set equal to `en.json` (314 keys, check with `node -e` counting leaf keys).
3. Run `npm run build` in the project root. It must pass.

## Scope bounds

- Do not change `src/data/projects.ts`, product names or product copy.
- Do not change the detector-free Hallmark stamp or waivers in `src/styles.css` except to remove a waiver whose page no longer exists.

## Verification

- `grep -rn "\[Number\]\|\[Customer name\]\|\[Measured\|\[Percent\|\[Certif\|placeholderNote\|Placeholder" src` returns no production hits (the `common.placeholderNote` key itself may remain if unused; then delete it from all 25 files).
- Render `/`, `/resources`, `/privacy` at 1440 px and check that no bracket text is visible. Screenshot evidence in the report.
- Key parity: each locale has the same leaf keys as `en.json`.

## Notes

Shipping any of these as they stand is the one failure in this audit a visitor would see. The owner's decision comes first.
