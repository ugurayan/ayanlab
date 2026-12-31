# 004 — Remove the unused product mockup component and its CSS

**Blocking status: REQUIRES-APPROVAL** (fork: keep a stand-in screenshot on product pages, or remove it). TOUCHES-DS: no.

> **Correction (found while executing):** this plan assumed `ProductMockup` was unused. It is not. `src/pages/ProductDetail.tsx:6,61,93` imports and renders it in the product hero and in the "Product screens" section. Deleting it changes what every product page shows. Not executed.

Severity: low (dead code; ships unused CSS). Canon (full text read): UR-1 "Ship only requested content" (hard) and US-010 "Product-wide removal covers every occurrence" (hard): the removal must cover every occurrence and each affected route must be checked. Detector: not reported.

## Problem

- `src/components/ProductMockup.tsx` is still rendered twice by `src/pages/ProductDetail.tsx` (lines 61 and 93). The earlier redesign removed it from `ProductCard.tsx` only.
- Its CSS remains in `src/styles.css`: the `.mockup-*` rules (around lines 590-640, including `.mockup-bar em` at 608 and `.mockup-kpis b` at 629).

## Fork (owner decides first)

- **Route A, keep a stand-in.** Keep the mockup as the product screenshot placeholder and fix the copy with plan 001. Tradeoff: the placeholder stays visible to visitors, and it is a hand-drawn browser window, which the Hallmark floor forbids.
- **Route B, remove it.** Delete the mockup from both product page sections; the hero keeps its copy and CTAs, and the "Product screens" section is removed or replaced by real screenshots. Tradeoff: product pages lose their visual until real screenshots exist.

## Target (after the owner chooses Route B)

Delete the file and every `.mockup-*` rule. Nothing else changes.

## Steps

1. `grep -rni "ProductMockup\|mockup" src` and confirm only the component file and the CSS match. Also check `src/pages/ProductDetail.tsx` and the locale keys: the `productPage.screensNote` string ("Interface mockup. Replace with production screenshots.") is handled by plan 001, not here, but do not delete its key in this plan.
2. Delete `src/components/ProductMockup.tsx`.
3. Delete each `.mockup-*` rule block in `src/styles.css`. Read each block fully before deleting it; leave any rule that a non-mockup selector shares (such as a shared `.kpi` class), and say which one you kept.
4. Run `npx tsc --noEmit` and `npm run build`. Both must pass.

## Scope bounds

- Do not change `ProductCard.tsx`.
- Do not touch the `.eco-*` rules.

## Verification

- `grep -rn "mockup" src` returns no matches (or only the kept shared rule, named in the report).
- Render `/products` at 1440 px: the card and row layout is unchanged (compare to `.hallmark/shots/localhost-5181-products-1440-full.png`).
