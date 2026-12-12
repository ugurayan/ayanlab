#!/usr/bin/env python3
"""Adapters: extract EN / write full 25-locale packs for each app format."""
from __future__ import annotations

import json
import re
from pathlib import Path
from typing import Any, Callable

from catalog import ROOT, locale_codes, non_english_codes
from jsobj import extract_export_const_object, replace_export_const_object
from translate_engine import translate_flat
from treeutil import arb_string_keys, emit_ts_object, flatten, merge_arb, unflatten

CODES = locale_codes()


def _write_flat_ts_messages(path: Path, en: dict[str, str], packs: dict[str, dict[str, str]], header: str) -> None:
    lines = [header.rstrip(), "", "import { LOCALES, type Locale } from \"./localeCatalog\";", "", "type Dict = Record<string, string>;", "", "export const messages: Record<Locale, Dict> = {"]
    for code in CODES:
        flat = en if code == "en" else packs.get(code, {})
        lines.append(f"  {code}: {{")
        for k, v in flat.items():
            lines.append(f"    {json.dumps(k)}: {json.dumps(v, ensure_ascii=False)},")
        lines.append("  },")
    lines.append("};")
    lines.append("")
    path.write_text("\n".join(lines), encoding="utf-8")


def fill_platform_messages() -> None:
    path = ROOT / "ayanlab-platform/ayanlab-platform-ui/src/i18n/messages.ts"
    text = path.read_text(encoding="utf-8")
    m = re.search(r"en:\s*\{([\s\S]*?)\n  \},", text)
    if not m:
        raise SystemExit("platform messages: en block not found")
    en = {k: v.encode("utf-8").decode("unicode_escape") if "\\" in v else v for k, v in re.findall(r'"([^"]+)":\s*"((?:\\.|[^"\\])*)"', m.group(1))}
    packs = {lang: translate_flat(en, lang) for lang in non_english_codes()}
    # Preserve existing non-empty translations where present (prefer existing over MT for quality)
    for lang in non_english_codes():
        block = re.search(rf"{lang}:\s*\{{([\s\S]*?)\n  \}},", text)
        if not block:
            continue
        existing = dict(re.findall(r'"([^"]+)":\s*"((?:\\.|[^"\\])*)"', block.group(1)))
        if not existing:
            continue
        merged = dict(packs[lang])
        for k, v in existing.items():
            if v.strip():
                merged[k] = v.encode("utf-8").decode("unicode_escape") if "\\" in v else v
        packs[lang] = merged
    header = "// Generated/filled by scripts/i18n — English is source of truth; other locales machine-translated."
    _write_flat_ts_messages(path, en, packs, header)
    print(f"filled {path.relative_to(ROOT)} ({len(en)} keys × {len(CODES)} locales)")


def fill_platform_columns() -> None:
    path = ROOT / "ayanlab-platform/ayanlab-platform-ui/src/i18n/columnMessages.ts"
    text = path.read_text(encoding="utf-8")
    cm = re.search(r"COL_EN[^=]*=\s*\{([\s\S]*?)\};", text)
    if not cm:
        raise SystemExit("COL_EN not found")
    en = dict(re.findall(r'"([^"]+)":\s*"((?:\\.|[^"\\])*)"', cm.group(1)))
    packs = {lang: translate_flat(en, lang) for lang in non_english_codes()}
    # keep existing tr/ar/etc if fuller
    for lang in non_english_codes():
        block = re.search(rf"\n  {lang}:\s*\{{([\s\S]*?)\n  \}},", text)
        if not block:
            continue
        existing = dict(re.findall(r'"([^"]+)":\s*"((?:\\.|[^"\\])*)"', block.group(1)))
        if len(existing) >= len(en) * 0.8:
            packs[lang] = {**packs[lang], **existing}

    lines = [
        'import type { Locale } from "./localeCatalog";',
        "",
        "const COL_EN: Record<string, string> = {",
    ]
    for k, v in en.items():
        lines.append(f"  {json.dumps(k)}: {json.dumps(v, ensure_ascii=False)},")
    lines.append("};")
    lines.append("")
    lines.append("export const columnMessages: Record<Locale, Record<string, string>> = {")
    lines.append("  en: COL_EN,")
    for code in non_english_codes():
        lines.append(f"  {code}: {{")
        for k, v in packs[code].items():
            lines.append(f"    {json.dumps(k)}: {json.dumps(v, ensure_ascii=False)},")
        lines.append("  },")
    lines.append("};")
    lines.append("")
    path.write_text("\n".join(lines), encoding="utf-8")
    print(f"filled {path.relative_to(ROOT)} ({len(en)} keys)")


def expand_hrm_ui_pack(path: Path, export_name: str) -> None:
    """Expand a HRM UI `export const X = { en, de, tr, ...}` pack to all 25 langs."""
    text = path.read_text(encoding="utf-8")
    obj = extract_export_const_object(text, export_name)
    if not obj or "en" not in obj:
        print(f"skip {path}: no {export_name}.en")
        return
    en_tree = obj["en"]
    flat_en = flatten(en_tree)
    new_obj: dict[str, Any] = {"en": en_tree}
    for lang in non_english_codes():
        if lang in obj and isinstance(obj[lang], dict) and flatten(obj[lang]).keys() == flat_en.keys():
            # keep complete existing pack
            existing_flat = flatten(obj[lang])
            if len(existing_flat) == len(flat_en):
                new_obj[lang] = obj[lang]
                continue
        translated = translate_flat(flat_en, lang)
        # overlay any existing keys
        if lang in obj:
            for k, v in flatten(obj[lang]).items():
                if k in translated and v:
                    translated[k] = v
        new_obj[lang] = unflatten(translated)
    body = emit_ts_object(new_obj)
    # drop `as const` — literal variance across langs breaks TS
    new_text = replace_export_const_object(text, export_name, body)
    new_text = re.sub(r"\s*as const\s*;", ";", new_text)
    if not new_text.rstrip().endswith(";"):
        # ensure statement end
        pass
    path.write_text(new_text if new_text.endswith("\n") else new_text + "\n", encoding="utf-8")
    print(f"expanded {path.relative_to(ROOT)}::{export_name}")


_HRM_SKIP_FILES = {
    "localeCatalog.ts",
    "localePersistence.ts",
    "timeZoneCatalog.ts",
    "timeZonePersistence.ts",
    "verificationNotice.ts",
    "contractTypes.ts",
    "wizardTexts.ts",
}


def expand_all_hrm_ui() -> None:
    mapping: list[tuple[str, str]] = []
    base = ROOT / "ayanlab-hrm/ayanlab-hrm-ui/src"
    for path in sorted(base.rglob("**/i18n/**/*.ts")):
        if path.name in _HRM_SKIP_FILES:
            continue
        text = path.read_text(encoding="utf-8")
        names = set(re.findall(r"export const ([A-Z][A-Z0-9_]*)\s*=", text))
        if re.search(r"export\s+const\s+TEXTS\s*=", text):
            names.add("TEXTS")
        # Only translation packs
        names = {n for n in names if n == "TEXTS" or n.endswith("_TEXTS")}
        for name in names:
            mapping.append((str(path), name))
    seen = set()
    for p, name in mapping:
        key = (p, name)
        if key in seen:
            continue
        seen.add(key)
        try:
            expand_hrm_ui_pack(Path(p), name)
        except Exception as e:
            print(f"ERROR {p}::{name}: {e}")
            raise


def fill_pms_ui() -> None:
    types_path = ROOT / "ayanlab-pms/ayanlab-pms-ui/src/i18n/types.ts"
    en_path = ROOT / "ayanlab-pms/ayanlab-pms-ui/src/i18n/catalog/en.ts"
    packs_path = ROOT / "ayanlab-pms/ayanlab-pms-ui/src/i18n/catalog/packs.ts"
    messages_path = ROOT / "ayanlab-pms/ayanlab-pms-ui/src/i18n/messages.ts"

    codes_lit = ",\n  ".join(f'"{c}"' for c in CODES)
    types_path.write_text(
        f"""export const SUPPORTED_LOCALES = [
  {codes_lit}
] as const;

export type Locale = (typeof SUPPORTED_LOCALES)[number];

export type MessageTree = {{
  [key: string]: string | MessageTree;
}};

export function isLocale(value: string): value is Locale {{
  return (SUPPORTED_LOCALES as readonly string[]).includes(value);
}}
""",
        encoding="utf-8",
    )

    en_obj = extract_export_const_object(en_path.read_text(encoding="utf-8"), "en")
    if not en_obj:
        raise SystemExit("pms en catalog missing")
    flat_en = flatten(en_obj)
    patches: dict[str, Any] = {}
    for lang in non_english_codes():
        flat = translate_flat(flat_en, lang)
        patches[lang] = unflatten(flat)

    # Write packs.ts as full trees (not sparse patches) for reliability
    packs_body = emit_ts_object(patches)
    packs_path.write_text(
        f"""import type {{ MessageTree }} from "../types";

/** Full locale trees (machine-translated from English). */
export const LOCALE_PATCHES: Partial<Record<string, MessageTree>> = {packs_body};
""",
        encoding="utf-8",
    )

    # messages.ts already deepMerges — keep, but also add generated locale files option
    messages_path.write_text(
        """import type { Locale, MessageTree } from "./types";
import { SUPPORTED_LOCALES } from "./types";
import { deepMerge } from "./deepMerge";
import { en } from "./catalog/en";
import { LOCALE_PATCHES } from "./catalog/packs";

function buildMessages(): Record<Locale, MessageTree> {
  const out = {} as Record<Locale, MessageTree>;
  for (const code of SUPPORTED_LOCALES) {
    if (code === "en") out[code] = en;
    else out[code] = deepMerge(en, LOCALE_PATCHES[code] ?? {});
  }
  return out;
}

export const MESSAGES = buildMessages();

function resolve(obj: MessageTree | string, path: string[]): string | undefined {
  let cur: MessageTree | string | undefined = obj;
  for (const key of path) {
    if (typeof cur !== "object" || cur === null) return undefined;
    cur = cur[key];
  }
  return typeof cur === "string" ? cur : undefined;
}

export function translate(locale: Locale, key: string): string {
  const v = resolve(MESSAGES[locale], key.split("."));
  if (v) return v;
  const fallback = resolve(MESSAGES.en, key.split("."));
  return fallback ?? key;
}
""",
        encoding="utf-8",
    )
    # remove dependency on catalog/tr.ts if messages no longer imports it
    print(f"filled PMS UI for {len(CODES)} locales ({len(flat_en)} keys)")


def fill_arb_dir(arb_dir: Path) -> None:
    en_path = arb_dir / "app_en.arb"
    if not en_path.exists():
        print(f"skip arb dir {arb_dir}: no app_en.arb")
        return
    en_arb = json.loads(en_path.read_text(encoding="utf-8"))
    flat = arb_string_keys(en_arb)
    for lang in non_english_codes():
        translated = translate_flat(flat, lang)
        out = merge_arb(en_arb, translated)
        out["@@locale"] = lang
        out_path = arb_dir / f"app_{lang}.arb"
        out_path.write_text(json.dumps(out, ensure_ascii=False, indent=2) + "\n", encoding="utf-8")
    print(f"filled ARBs in {arb_dir.relative_to(ROOT)} ({len(flat)} keys × {len(CODES)} langs)")


MOBILE_ARB_DIRS = [
    ROOT / "ayanlab-hrm/ayanlab-hrm-mobile/lib/core/i18n",
    ROOT / "ayanlab-pms/ayanlab-pms-mobile/lib/core/i18n",
    ROOT / "ayanlab-vault/ayanlab-vault-mobile/lib/core/i18n",
    ROOT / "ayanlab-crm/ayanlab-crm-mobile/lib/core/i18n",
    ROOT / "ayanlab-comm/ayanlab-comm-mobile/lib/core/i18n",
    ROOT / "ayanlab-booking/ayanlab-booking-mobile/lib/core/i18n",
    ROOT / "scripts/mobile-template/lib/core/i18n",
]


def fill_all_mobile_arbs() -> None:
    for d in MOBILE_ARB_DIRS:
        if d.exists():
            fill_arb_dir(d)


def bootstrap_stub_ui(app: str, title: str) -> None:
    """Thin i18n for vault/crm/comm/booking UI stubs."""
    ui = ROOT / f"ayanlab-{app}/ayanlab-{app}-ui"
    if not ui.exists():
        return
    i18n = ui / "src" / "i18n"
    i18n.mkdir(parents=True, exist_ok=True)
    # copy locale catalog codes
    en = {
        "app.title": title,
        "app.subtitle": f"{title} console",
        "common.language": "Language",
        "common.loading": "Loading…",
        "nav.home": "Home",
        "nav.settings": "Settings",
    }
    packs = {lang: translate_flat(en, lang) for lang in non_english_codes()}
    # messages.ts
    lines = [
        'import { LOCALES, type Locale } from "./localeCatalog";',
        "",
        "type Dict = Record<string, string>;",
        "",
        "export const messages: Record<Locale, Dict> = {",
    ]
    for code in CODES:
        flat = en if code == "en" else packs[code]
        lines.append(f"  {code}: {{")
        for k, v in flat.items():
            lines.append(f"    {json.dumps(k)}: {json.dumps(v, ensure_ascii=False)},")
        lines.append("  },")
    lines.append("};")
    lines.append("")
    lines.append("export function t(locale: Locale, key: string): string {")
    lines.append("  return messages[locale]?.[key] ?? messages.en[key] ?? key;")
    lines.append("}")
    lines.append("")
    (i18n / "messages.ts").write_text("\n".join(lines), encoding="utf-8")

    # localeCatalog — sync from JSON
    locales = json.loads((ROOT / "locales/ayanlab-locales.json").read_text(encoding="utf-8"))["locales"]
    locales = sorted(locales, key=lambda x: x["sortOrder"])
    codes = ", ".join(f'"{l["code"]}"' for l in locales)
    (i18n / "localeCatalog.ts").write_text(
        f"""// Synced shape with locales/ayanlab-locales.json
export const LOCALES = [{codes}] as const;
export type Locale = (typeof LOCALES)[number];

export function isLocale(value: string): value is Locale {{
  return (LOCALES as readonly string[]).includes(value as Locale);
}}
""",
        encoding="utf-8",
    )

    # Preferences helper
    (i18n / "locale.tsx").write_text(
        """import React, { createContext, useContext, useMemo, useState, useEffect } from "react";
import { LOCALES, isLocale, type Locale } from "./localeCatalog";
import { t as translate } from "./messages";

const KEY = "ayanlab.locale";

type Ctx = { locale: Locale; setLocale: (l: Locale) => void; t: (key: string) => string };

const LocaleCtx = createContext<Ctx | null>(null);

export function LocaleProvider({ children }: { children: React.ReactNode }) {
  const [locale, setLocaleState] = useState<Locale>(() => {
    if (typeof localStorage === "undefined") return "en";
    const raw = localStorage.getItem(KEY);
    return raw && isLocale(raw) ? raw : "en";
  });
  const setLocale = (l: Locale) => {
    setLocaleState(l);
    localStorage.setItem(KEY, l);
    document.documentElement.lang = l;
  };
  useEffect(() => {
    document.documentElement.lang = locale;
  }, [locale]);
  const value = useMemo(
    () => ({ locale, setLocale, t: (key: string) => translate(locale, key) }),
    [locale]
  );
  return <LocaleCtx.Provider value={value}>{children}</LocaleCtx.Provider>;
}

export function useLocale() {
  const ctx = useContext(LocaleCtx);
  if (!ctx) throw new Error("useLocale requires LocaleProvider");
  return ctx;
}

export { LOCALES };
""",
        encoding="utf-8",
    )
    print(f"bootstrapped stub i18n for {app}")
