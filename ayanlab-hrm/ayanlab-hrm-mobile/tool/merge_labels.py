"""Merge UI label batches into the HRM mobile ARB files.

Every file in tool/labels/*.json maps a message key to a text per locale:

    { "regAcceptTerms": { "en": "...", "ar": "...", ... } }

All 24 locales (the 24 files in lib/core/i18n) must be present for every key.
Placeholders written as {name} get a placeholders entry in the English
template, the same way the existing ARB keys do.

Run from the app root:  python3 tool/merge_labels.py
"""
import glob
import json
import os
import re
import sys

ROOT = os.path.join(os.path.dirname(os.path.abspath(__file__)), "..")
ARB_DIR = os.path.join(ROOT, "lib", "core", "i18n")
LABEL_DIR = os.path.join(os.path.dirname(os.path.abspath(__file__)), "labels")
PLACEHOLDER = re.compile(r"\{([A-Za-z_][A-Za-z0-9_]*)\}")
PLURAL = re.compile(r"\{([A-Za-z_][A-Za-z0-9_]*), plural,")


def locales():
    return sorted(
        os.path.basename(p)[len("app_"):-len(".arb")]
        for p in glob.glob(os.path.join(ARB_DIR, "app_*.arb"))
    )


def load_batches():
    merged = {}
    for path in sorted(glob.glob(os.path.join(LABEL_DIR, "*.json"))):
        with open(path, encoding="utf-8") as fh:
            batch = json.load(fh)
        for key, texts in batch.items():
            if key in merged:
                sys.exit(f"duplicate label key {key} in {path}")
            merged[key] = texts
    return merged


def main():
    all_locales = locales()
    if "en" not in all_locales:
        sys.exit("app_en.arb missing")
    labels = load_batches()
    problems = []
    for key, texts in labels.items():
        missing = [loc for loc in all_locales if not texts.get(loc)]
        if missing:
            problems.append(f"{key}: missing {', '.join(missing)}")
    if problems:
        sys.exit("incomplete labels:\n" + "\n".join(problems))

    for loc in all_locales:
        path = os.path.join(ARB_DIR, f"app_{loc}.arb")
        with open(path, encoding="utf-8") as fh:
            arb = json.load(fh)
        for key, texts in labels.items():
            arb[key] = texts[loc]
            if loc == "en":
                names = PLACEHOLDER.findall(texts["en"])
                plural_names = PLURAL.findall(texts["en"])
                if names or plural_names:
                    placeholders = {n: {} for n in dict.fromkeys(names)}
                    for n in plural_names:
                        placeholders[n] = {"type": "int"}
                    arb["@" + key] = {"placeholders": placeholders}
        with open(path, "w", encoding="utf-8") as fh:
            json.dump(arb, fh, ensure_ascii=False, indent=2)
            fh.write("\n")
    print(f"merged {len(labels)} labels into {len(all_locales)} locales")


if __name__ == "__main__":
    main()
