# 006 — Lines between list rows where spacing already separates them

**Blocking status: none** (no fork; the canon rule removes the line). TOUCHES-DS: no.

Severity: orange. Canon (full text read, `public-2026.11.06-1`): DEC-2 "Lines only where structure needs them" (hard): "Lines between list rows belong only in dense data where the eye follows a row across columns; when space already separates the rows, the lines are a finding." Also "Test by hand: remove the line; if nothing is lost, it is a finding." Detector: not covered (the detector's line checks do not read row structure).

## Problem

Each row below has padding of 16–28px and still carries a bottom rule. Removing the rule changes neither grouping nor state.

| Selector | `src/styles.css` line | Current rule |
|---|---|---|
| `.eco-card.is-row` (home product rows) | 516 | `border-bottom: 1px solid var(--line)` on each row, `padding: 24px 0` |
| `.steps-list li` | 671 | `border-top` on each row, `padding: 24px 0` |
| `.feature-list li` | 874 | `border-bottom` on each row, `padding: 20px 0` |
| `.plain-list li` | 928 | `border-bottom` on each row, `padding: 16px 0` |
| `.faq details` | 931 | `border-bottom` on each item |
| `.res` (Resources rows) | 1018 | `border-bottom` on each row, `padding: 28px 0` |

Not in this plan, kept by the canon's exception for dense data: `.api-list li` (line 998). Its rows hold three columns (name, code, link), so the eye follows a row across columns; the rule stays.

## Target

On each row selector above, delete the per-row `border-bottom` (or `border-top`). Keep one rule on the list's container edge so the list still has a top boundary. Keep the last row's bottom rule so the list closes, for lists that already have a container top rule (`.steps-list li:last-child` already does this; keep it).

Concretely:
- `.eco-rows` (line 507) keeps `border-top`. `.eco-card.is-row` loses `border-bottom`.
- `.steps-list li` loses `border-top`. `.steps-list` gets one `border-top` on the list itself (the list already has rows separated by spacing; the `:last-child` bottom rule stays).
- `.feature-list`, `.plain-list` keep `border-top` on the list and lose the row `border-bottom`. Add `.feature-list li:last-child, .plain-list li:last-child { border-bottom: 1px solid var(--line-strong); }` so the list still closes.
- `.faq` keeps `border-top`; `.faq details` loses `border-bottom`, and `.faq details:last-child` gets a bottom rule.
- `.res-grid` keeps the first-row top rule (`.res:first-child`, line 1012); `.res` loses `border-bottom`; `.res:last-child` gets one bottom rule.

## Scope bounds

- Do not change `.cap-grid` / `.cap` (a grid of cells, not a list; a separate check if wanted).
- Do not change `.api-list`.
- Do not change padding or any text.

## Verification

- Screenshot at 1440 px and 390 px: home (`eco-rows`, `steps-list`, `feature-list`), `/resources`, `/developers` (`.api-list` unchanged), a product page with `.faq`. Each list must still show where it starts and ends, and each row must still read as separate.
- Keyboard: the FAQ disclosure still shows its marker (J-12 in the canon: a visible indicator must remain).
- `npm run build` passes.
