# 003 — Heading levels skip from h1 to h3

**Blocking status: none** (mechanical; no fork, no design-system change). TOUCHES-DS: no.

Severity: orange (accessibility: screen-reader outline jumps a level). Detector: J-6 (h1 → h3). Canon: no rule in the canon covers heading order. Detector-only finding (J-6).

## Problem

- `src/pages/Contact.tsx:67` `<h3>{t("contactPage.salesTitle")}</h3>` is the first heading under the page `<h1>`; the page has no `<h2>`. The aside headings (`supportTitle`, `officeTitle`) are `<h3>` for the same reason.
- `src/pages/Resources.tsx:19` `<h3>{t(\`resourcesPage.items.${k}.title\`)}</h3>` for each of four resource cards, also directly under the `<h1>`.

## Target

Each of these headings becomes `<h2>`, and keeps its current look by adding a class that carries the existing `h3` rule.

- `Contact.tsx`: the three aside `h3` become `<h2 className="contact-h">`.
- `Resources.tsx`: `<h3>` becomes `<h2 className="res-title">`.
- `src/styles.css`: add `.contact-h, .res-title { font-size: var(--fs-h3); font-weight: <same as the global h3 rule>; line-height: <same>; margin: <same>; }`. Copy the values from the global `h3` rule (search `^h3` in `src/styles.css`); do not invent values.

## Repo conventions

The home page section heads use `<h2>` under a `<header className="section-head">` (`src/pages/Solutions.tsx:17`). Follow that pattern.

## Steps

1. `grep -n "^h3\|^h2" src/styles.css` and read the global `h3` rule.
2. Change the tags and add the two classes as above.
3. Add the CSS rule with the copied values.
4. Run `npm run build`.

## Scope bounds

- Do not change `h1`, the page hero, or any section heading.
- Do not change the copy.

## Verification

- Run the detector on `src`; J-6 no longer reports `Contact.tsx:67` or `Resources.tsx:19`.
- In the browser, compare the computed `font-size`, `font-weight` and `line-height` of the old and new heading elements at 1440 px. They must match. Report the values.
- Tab order and focus are unchanged.
