# Audit plans — ayanlab-web

Canon: `public-2026.11.06-1`, index checksum `2ff9cedd…ab78f`. Routed pass run through the remote endpoint `https://oleg.design/unslop/mcp`: topics `copy`, `interface`, `process` requested; 62,724 bytes received, equal to the full canon. Audit status from the helper: `needs-review`, because the judgement rules need a reviewer's sign-off. The detector ran without bindings, so its findings are detector findings, not canon-based passes.

Full rule texts read for every rule a plan cites: XP-33, DEC-5, DEC-2, ST-13, UR-1, US-010.

## Execution order

| # | Plan | Blocking | TOUCHES-DS | Status |
|---|---|---|---|---|
| 002 | Type scale off-token (11 literal sizes) | REQUIRES-APPROVAL (caption token vs snap) | yes | open, awaiting route |
| 005 | Letter monograms stand in for logos (ST-13) | REQUIRES-APPROVAL (real mark vs text wordmark) | yes | open, awaiting route |
| 001 | Placeholder copy in production (XP-33, DEC-5) | REQUIRES-APPROVAL (remove vs owner copy) | no | open, awaiting route |
| 006 | Lines between list rows (DEC-2) | none | no | open |
| 003 | Heading levels skip h1 → h3 | none | no | open |
| 004 | Remove unused mockup component and CSS (UR-1, US-010) | none | no | open |

Design-system plans first (002, 005), because other plans may reference their tokens.

## Dismissed (verified false positives, not defects, or out of canon)

- **DS-2a × 17** (`src/styles.css:16-38`, colours in the `:root` block): the flagged values are the token definitions themselves. The file is the design-system source, so these are not hardcoded instances.
- **C-6 × 4** (negative letter-spacing on h1, `.stats strong`, `.final-inner h2`, `.mission`): tight display tracking is a deliberate choice; the detector cannot tell it from a defect. No canon rule in the `interface` topic covers letter-spacing.
- **J-3a** (`.nav-links .nav-link { padding: 16px 4px }`): inside the mobile drawer each link is a full-width row.
- **J-4** (`.btn { line-height: 1 }`): single-line control with `min-height: 44px`.
- **DEC-8** (product card grid with letter tiles): the eight products are distinct, equivalent options; the canon exempts "truly equivalent options (pricing tiers, comparisons)". The letter tiles are handled by plan 005.
- **DEC-3** (cards): product cards are objects clicked as a whole, which the canon allows. The case cards hold no nested cards.
- **DEC-7** (labels above headings): the site has no eyebrows (removed in the Hallmark redesign).
- **DEC-9** (gradients and glow): none found (`grep gradient src/styles.css` returns nothing).
- **ST-2, ST-11, LK-01, XP-22, XP-23**: no AI sparkle, no emoji in interface, no false urgency, no competitor claims found.

## Not covered by this run

- Solutions, Developers and Company pages: read, not checked page-by-page against every canon rule.
- Mobile widths other than the drawer and the list rows named in plan 006.
- Canon rules in the `interface` topic not named above were checked only by reading the code for the obvious cases (shadow, radius, hover, motion); no detector binding confirms them.
