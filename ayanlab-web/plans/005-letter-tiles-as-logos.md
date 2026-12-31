# 005 — Letter monograms in coloured squares stand in for logos

**Blocking status: REQUIRES-APPROVAL** (fork: the owner supplies a real mark, or the name is set as a text wordmark). TOUCHES-DS: yes (`.logo-mark` and `.product-mark` in `src/styles.css`).

Severity: orange (visible brand signal that reads as generated). Canon (full text read, `public-2026.11.06-1`): ST-13 "No invented logo" (hard): "A letter or symbol in a colored square or circle made up to stand in for a logo is a finding." Exception in the same rule: "the product name set as a text wordmark when no mark exists." Detector: not covered.

## Problem

- The site logo is the letter "A" in a dark or red square, plus the word AyanLab: `src/components/Nav.tsx:41` and `src/components/Footer.tsx:14` (`<span className="logo-mark" aria-hidden="true">A</span>`). The styling is `.logo-mark` in `src/styles.css:171`.
- Each product has a letter monogram in a coloured square, rendered by `src/components/ProductMark.tsx`, which states its own purpose: "Ürün logosu yerine geçen monogram" (a monogram standing in for a product logo). It is used on product cards, the mega menu, the ecosystem diagram and the Developers API list.
- No logo asset exists in the project: no `public/` directory, and no file named logo or mark anywhere outside `node_modules`.

## Fork (owner decides before Step 1)

- **Route A, supply a real mark.** The owner provides the company mark and each product's real logo file. Those files replace `.logo-mark` and `ProductMark`. Tradeoff: the most accurate result, but it needs assets the project does not have.
- **Route B, text wordmark.** Remove the square tile. The header shows "AyanLab" as a text wordmark. Product rows show the product name in type, with the accent colour applied to a thin rule or to text, not to a tile. Tradeoff: no invented mark, works now, looks less like a finished brand.

## Target (Route B; for Route A, replace the tile with the supplied files, same sizes)

- `Nav.tsx` and `Footer.tsx`: delete the `<span className="logo-mark">` element; the `.logo` link keeps only its text.
- `src/styles.css`: delete `.logo-mark` and the `.foot-brand .logo-mark` rule (around line 1098). Keep `.logo` text styling.
- `ProductMark.tsx`: stop rendering a coloured square. Render the product name in the existing text style, with the product accent as a 2px left border on the row (only if the row needs a cue, per DEC-2 in the canon; otherwise no accent).
- Callers of `ProductMark` (product cards, mega menu, ecosystem diagram, Developers API list) must still compile. Update their markup in the same change; do not leave an unused import.

## Repo conventions

Text-only logo pattern already in the project: `.foot-brand .logo { color: var(--paper); }` (`src/styles.css:1097`). Follow that.

## Scope bounds

- Do not change product names or `src/data/projects.ts` fields other than `mark` (the field may stay, unused).
- Do not change the colour tokens.

## Verification

- `grep -rn "logo-mark\|ProductMark" src` returns no matches (or only the Route A asset path).
- Render the home page and `/products` at 1440 px; screenshot both. Check that the header still reads as a brand and the product rows still scan.
- `npm run build` and `npx tsc --noEmit` pass.
