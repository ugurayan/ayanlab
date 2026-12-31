# 002 — Literal font sizes outside the type scale

**Blocking status: REQUIRES-APPROVAL** (fork: the 13 px and 11 px and 12 px labels either get a named caption token or snap to the existing scale) and **TOUCHES-DS** (adds tokens to the `:root` block in `src/styles.css`).

Severity: orange. Detector: J-10 (19 distinct literal font-size values in `src/styles.css`), J-5 (font-size outside the scale), 11 findings. Canon: no rule in the canon covers type scale. TY-1 (plain numerals) is related but does not apply. Detector-only finding (J-10, J-5).

## Problem

The file declares a type scale: `--fs-body: 16px`, `--fs-lead: clamp(17px, 1.6vw, 20px)`, `--fs-h2: clamp(30px, 3.8vw, 46px)`, `--fs-h3: 19px`, `--fs-small: 14px` (`src/styles.css:51-55`). Literal sizes sit beside it:

| Line | Selector | Literal |
|---|---|---|
| 304 | `.mega-item .product-mark` | 13px |
| 311 | `.mega-text em` | 12px |
| 437 | `.eco-node` | 13px |
| 559 | `.eco-cat` | 13px |
| 565 | `.eco-caps li` | 13px |
| 608 | `.mockup-bar em` | 12px |
| 629 | `.mockup-kpis b` | 12px |
| 779 | `.case dt` | 13px |
| 1023 | `.res .muted` | 13px |
| 1117 | `.foot-bottom` | 13px |
| 1218 | `.eco-node span` | 11px |
| 1151 (mobile drawer) | `.lang-select` | 15px |
| 389 | `.stats strong` | 30px |

`.mockup-bar` and `.mockup-kpis` (lines 608, 629) style `ProductMockup`, which is no longer rendered. Those two rules are removed by plan 004, not re-tokened here.

## Target

- Add one token, `--fs-caption: 13px;`, under the `--fs-small` line in `:root`, only if the owner picks Route A below.
- Route A (caption token): 13px literals become `var(--fs-caption)`; 11px and 12px are removed or set to `--fs-caption`.
- Route B (snap): 13px becomes `var(--fs-small)` (14px); 11px and 12px become `var(--fs-caption)` in Route A or `var(--fs-small)` in Route B; 15px becomes `var(--fs-body)` (16px) or `var(--fs-small)`; 30px becomes `clamp(24px, 2.4vw, 30px)`.

Tradeoff: Route A keeps the dense product-tag look and adds one token. Route B has one fewer token but makes the small labels 1 px larger and changes the look of the mega menu and ecosystem diagram.

## Repo conventions

Existing use, `src/styles.css:307`: `.mega-text span { font-size: var(--fs-small); ... }`. Follow that form.

## Steps (after the owner chooses a route)

1. Read `src/styles.css:50-56` to confirm the token names above are still the ones in `:root`.
2. Apply the route to each line in the table, changing only the `font-size` declaration.
3. Do not change `line-height` or `letter-spacing` on these rules.
4. Run `npm run build`.

## Scope bounds

- Do not change the `h1`, `h2`, `h3` and `.stats` clamp values except `.stats strong` (line 389).
- Do not change the Hallmark stamp or the waiver lines.

## Verification

- `node /Users/ugurayan/.claude/plugins/cache/unslop/unslop/1.0.3/skills/audit/scripts/detect.mjs . --json` no longer reports J-10 or J-5 for `src/styles.css`.
- Render `/products` and the home page at 1440 px. Compare the mega menu and the ecosystem diagram labels to the before screenshots in `.hallmark/before/`. Report any label that now wraps.
- `npx sloplint` (Hallmark) rerun has no new FAIL.

## Uncovered

Not checked on mobile widths below 768 px; the drawer `.lang-select` line is the only mobile hit and is in scope.
