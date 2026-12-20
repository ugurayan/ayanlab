#!/usr/bin/env python3
"""Build accounting mobile ARB files from the shared web message packs.

Reads ayanlab-accounting/ayanlab-accounting-ui/src/i18n/messages/<code>.json (the same packs the
web UI uses) and writes ayanlab-accounting/ayanlab-accounting-mobile/lib/core/i18n/app_<code>.arb
for every locale in locales/ayanlab-locales.json. Keys become camelCase Dart identifiers
(`invoices.col_number` -> `invoicesColNumber`). Run after build_accounting_ui_messages.py.

Usage:
  python3 scripts/i18n/build_accounting_mobile_arb.py
"""
from __future__ import annotations

import json
import re
import sys
from pathlib import Path

HERE = Path(__file__).resolve().parent
sys.path.insert(0, str(HERE))

from catalog import ROOT, locale_codes  # noqa: E402

PACKS = ROOT / "ayanlab-accounting" / "ayanlab-accounting-ui" / "src" / "i18n" / "messages"
OUT_DIR = ROOT / "ayanlab-accounting" / "ayanlab-accounting-mobile" / "lib" / "core" / "i18n"

_PLACEHOLDER = re.compile(r"\{(\w+)\}")


def to_identifier(key: str) -> str:
    parts = re.split(r"[._]", key)
    return parts[0].lower() + "".join(p.lower().capitalize() for p in parts[1:])


def to_arb(en: dict[str, str], pack: dict[str, str], code: str) -> dict:
    out: dict = {"@@locale": code}
    seen: dict[str, str] = {}
    for key in en:
        name = to_identifier(key)
        if name in seen:
            raise SystemExit(f"identifier clash: {key} and {seen[name]} -> {name}")
        seen[name] = key
        value = pack.get(key) or en[key]
        # ICU MessageFormat: a literal apostrophe must be doubled.
        out[name] = value.replace("'", "''")
        args = sorted(set(_PLACEHOLDER.findall(value)))
        if args:
            out[f"@{name}"] = {"placeholders": {a: {"type": "String"} for a in args}}
    return out


def main() -> int:
    en = json.loads((PACKS / "en.json").read_text(encoding="utf-8"))
    OUT_DIR.mkdir(parents=True, exist_ok=True)
    for code in locale_codes():
        pack_path = PACKS / f"{code}.json"
        pack = json.loads(pack_path.read_text(encoding="utf-8")) if pack_path.exists() else en
        arb = to_arb(en, pack, code)
        (OUT_DIR / f"app_{code}.arb").write_text(
            json.dumps(arb, ensure_ascii=False, indent=2) + "\n", encoding="utf-8"
        )
    print(f"wrote {len(locale_codes())} ARB files ({len(en)} keys) to {OUT_DIR}")
    return 0


if __name__ == "__main__":
    raise SystemExit(main())
