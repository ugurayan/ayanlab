#!/usr/bin/env python3
"""Build accounting web UI message packs from ayanlab-accounting-ui/src/i18n/en.json.

Writes ayanlab-accounting/ayanlab-accounting-ui/src/i18n/messages/<code>.json for every locale in
locales/ayanlab-locales.json. English is copied verbatim; other languages are machine
translated through translate_engine (disk-cached). Locales with no MT target (pcm) fall
back to English. Re-run after editing en.json, then have a native speaker review.

Usage:
  python3 scripts/i18n/build_accounting_ui_messages.py
"""
from __future__ import annotations

import json
import sys
from pathlib import Path

HERE = Path(__file__).resolve().parent
sys.path.insert(0, str(HERE))

from catalog import ROOT, locale_codes  # noqa: E402
from translate_engine import translate_all_langs  # noqa: E402

SRC = ROOT / "ayanlab-accounting" / "ayanlab-accounting-ui" / "src" / "i18n" / "en.json"
OUT_DIR = ROOT / "ayanlab-accounting" / "ayanlab-accounting-ui" / "src" / "i18n" / "messages"


def main() -> int:
    en = json.loads(SRC.read_text(encoding="utf-8"))
    codes = locale_codes()
    OUT_DIR.mkdir(parents=True, exist_ok=True)

    packs = {"en": en}
    packs.update(translate_all_langs(en, [c for c in codes if c != "en"]))

    for code in codes:
        pack = packs.get(code, en)
        # Keep every key present so the runtime never has to guess.
        complete = {k: pack.get(k) or en[k] for k in en}
        (OUT_DIR / f"{code}.json").write_text(
            json.dumps(complete, ensure_ascii=False, indent=2) + "\n", encoding="utf-8"
        )
    print(f"wrote {len(codes)} packs ({len(en)} keys) to {OUT_DIR}")
    return 0


if __name__ == "__main__":
    raise SystemExit(main())
