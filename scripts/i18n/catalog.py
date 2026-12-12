#!/usr/bin/env python3
"""Load AyanLab locale catalog (25 languages)."""
from __future__ import annotations

import json
from pathlib import Path

ROOT = Path(__file__).resolve().parents[2]
CATALOG_PATH = ROOT / "locales" / "ayanlab-locales.json"

# Google / deep-translator target codes (pcm has no MT target → keep English).
MT_TARGET = {
    "en": "en",
    "zh": "zh-CN",
    "hi": "hi",
    "es": "es",
    "ar": "ar",
    "fr": "fr",
    "bn": "bn",
    "pt": "pt",
    "id": "id",
    "ur": "ur",
    "ru": "ru",
    "de": "de",
    "ja": "ja",
    "pcm": None,
    "mr": "mr",
    "vi": "vi",
    "te": "te",
    "sw": "sw",
    "ha": "ha",
    "it": "it",
    "pl": "pl",
    "uk": "uk",
    "ro": "ro",
    "nl": "nl",
    "tr": "tr",
}


def load_locales() -> list[dict]:
    data = json.loads(CATALOG_PATH.read_text(encoding="utf-8"))
    return sorted(data["locales"], key=lambda x: x["sortOrder"])


def locale_codes() -> list[str]:
    return [l["code"] for l in load_locales()]


def non_english_codes() -> list[str]:
    return [c for c in locale_codes() if c != "en"]
