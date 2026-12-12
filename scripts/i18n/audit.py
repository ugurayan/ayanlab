#!/usr/bin/env python3
"""Audit: every catalog language must have the same keys as English for core packs."""
from __future__ import annotations

import json
import re
import sys
from pathlib import Path

from catalog import ROOT, locale_codes, non_english_codes
from jsobj import extract_export_const_object
from treeutil import arb_string_keys, flatten

CODES = locale_codes()


def _audit_flat_ts(path: Path, var_hint: str = "messages") -> list[str]:
    errors: list[str] = []
    if not path.exists():
        return [f"missing {path}"]
    text = path.read_text(encoding="utf-8")
    en_m = re.search(r"\ben:\s*\{([\s\S]*?)\n  \},", text)
    if not en_m:
        return [f"{path}: en block missing"]
    en_keys = set(re.findall(r'"([^"]+)":\s*"', en_m.group(1)))
    for lang in non_english_codes():
        m = re.search(rf"\b{lang}:\s*\{{([\s\S]*?)\n  \}},", text)
        if not m:
            errors.append(f"{path.name}: missing locale {lang}")
            continue
        keys = set(re.findall(r'"([^"]+)":\s*"', m.group(1)))
        missing = en_keys - keys
        if missing:
            errors.append(f"{path.name}:{lang} missing {len(missing)} keys (e.g. {next(iter(missing))})")
    return errors


def _audit_arb(arb_dir: Path) -> list[str]:
    errors: list[str] = []
    en_path = arb_dir / "app_en.arb"
    if not en_path.exists():
        return [f"missing {en_path}"]
    en = arb_string_keys(json.loads(en_path.read_text(encoding="utf-8")))
    for lang in CODES:
        p = arb_dir / f"app_{lang}.arb"
        if not p.exists():
            errors.append(f"{arb_dir.name}: missing app_{lang}.arb")
            continue
        keys = set(arb_string_keys(json.loads(p.read_text(encoding="utf-8"))))
        missing = set(en) - keys
        if missing:
            errors.append(f"{p.name}: missing {len(missing)} keys")
    return errors


def _audit_hrm_pack(path: Path, export_name: str) -> list[str]:
    errors: list[str] = []
    obj = extract_export_const_object(path.read_text(encoding="utf-8"), export_name)
    if not obj or "en" not in obj:
        return [f"{path}:{export_name} missing en"]
    en_keys = set(flatten(obj["en"]))
    for lang in non_english_codes():
        if lang not in obj:
            errors.append(f"{path.name}:{export_name} missing {lang}")
            continue
        keys = set(flatten(obj[lang]))
        missing = en_keys - keys
        if missing:
            errors.append(f"{path.name}:{export_name}:{lang} missing {len(missing)} keys")
    return errors


def run_audit() -> int:
    errors: list[str] = []
    errors += _audit_flat_ts(ROOT / "ayanlab-platform/ayanlab-platform-ui/src/i18n/messages.ts")
    errors += _audit_flat_ts(ROOT / "ayanlab-platform/ayanlab-platform-ui/src/i18n/columnMessages.ts")

    hrm = ROOT / "ayanlab-hrm/ayanlab-hrm-ui/src"
    for path in sorted(hrm.rglob("**/i18n/**/*.ts")):
        text = path.read_text(encoding="utf-8")
        for name in set(re.findall(r"export const ([A-Z][A-Z0-9_]*)\s*=", text)):
            errors += _audit_hrm_pack(path, name)
        if re.search(r"export\s+const\s+TEXTS\s*=", text):
            errors += _audit_hrm_pack(path, "TEXTS")

    pms_types = (ROOT / "ayanlab-pms/ayanlab-pms-ui/src/i18n/types.ts").read_text(encoding="utf-8")
    for code in CODES:
        if f'"{code}"' not in pms_types:
            errors.append(f"pms types missing locale {code}")

    for d in [
        ROOT / "ayanlab-hrm/ayanlab-hrm-mobile/lib/core/i18n",
        ROOT / "ayanlab-pms/ayanlab-pms-mobile/lib/core/i18n",
        ROOT / "ayanlab-vault/ayanlab-vault-mobile/lib/core/i18n",
        ROOT / "ayanlab-crm/ayanlab-crm-mobile/lib/core/i18n",
        ROOT / "ayanlab-comm/ayanlab-comm-mobile/lib/core/i18n",
        ROOT / "ayanlab-booking/ayanlab-booking-mobile/lib/core/i18n",
    ]:
        if d.exists():
            errors += _audit_arb(d)

    for app in ("vault", "crm", "comm", "booking"):
        msg = ROOT / f"ayanlab-{app}/ayanlab-{app}-ui/src/i18n/messages.ts"
        if msg.exists():
            errors += _audit_flat_ts(msg)

    if errors:
        print(f"AUDIT FAILED ({len(errors)} issues):")
        for e in errors[:80]:
            print(" -", e)
        if len(errors) > 80:
            print(f" ... and {len(errors) - 80} more")
        return 1
    print("AUDIT OK — all checked packs cover 25 locales.")
    return 0


if __name__ == "__main__":
    sys.exit(run_audit())
