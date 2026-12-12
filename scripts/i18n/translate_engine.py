#!/usr/bin/env python3
"""Machine-translate English UI strings with disk cache (Google gtx endpoint)."""
from __future__ import annotations

import hashlib
import json
import re
import time
import urllib.parse
import urllib.request
from concurrent.futures import ThreadPoolExecutor, as_completed
from pathlib import Path

from catalog import MT_TARGET, non_english_codes

CACHE_DIR = Path(__file__).resolve().parent / ".cache" / "mt"
CACHE_DIR.mkdir(parents=True, exist_ok=True)

_MIN_INTERVAL_S = 0.05
_last_call = 0.0
_PH = re.compile(r"\{[^{}]+\}")


def _mask_placeholders(text: str) -> tuple[str, list[str]]:
    ph = _PH.findall(text)
    masked = text
    for i, token in enumerate(ph):
        masked = masked.replace(token, f"⟪{i}⟫", 1)
    return masked, ph


def _unmask_placeholders(text: str, ph: list[str]) -> str:
    out = text
    for i, token in enumerate(ph):
        out = out.replace(f"⟪{i}⟫", token)
        out = out.replace(f"<<{i}>>", token)
    found = _PH.findall(out)
    if found != ph and ph:
        idx = 0

        def repl(_m: re.Match[str]) -> str:
            nonlocal idx
            if idx < len(ph):
                t = ph[idx]
                idx += 1
                return t
            return _m.group(0)

        out = _PH.sub(repl, out)
    return out


def _cache_path(lang: str, text: str) -> Path:
    h = hashlib.sha1(text.encode("utf-8")).hexdigest()
    d = CACHE_DIR / lang
    d.mkdir(parents=True, exist_ok=True)
    return d / f"{h}.txt"


def _throttle() -> None:
    global _last_call
    now = time.time()
    wait = _MIN_INTERVAL_S - (now - _last_call)
    if wait > 0:
        time.sleep(wait)


def _gtx_translate(text: str, tl: str) -> str:
    global _last_call
    _throttle()
    q = urllib.parse.urlencode({"client": "gtx", "sl": "en", "tl": tl, "dt": "t", "q": text})
    url = f"https://translate.googleapis.com/translate_a/single?{q}"
    req = urllib.request.Request(url, headers={"User-Agent": "Mozilla/5.0 AyanLab-i18n/1.0"})
    for attempt in range(5):
        try:
            with urllib.request.urlopen(req, timeout=45) as r:
                data = json.loads(r.read().decode("utf-8"))
            _last_call = time.time()
            return "".join(part[0] for part in data[0] if part and part[0])
        except Exception:
            time.sleep(0.8 * (attempt + 1))
            _last_call = time.time()
    return text


def translate_text(text: str, lang: str) -> str:
    if not text or lang == "en":
        return text
    target = MT_TARGET.get(lang)
    if target is None:
        return text
    cache = _cache_path(lang, text)
    if cache.exists():
        cached = cache.read_text(encoding="utf-8")
        # ensure placeholders still match English source
        return _unmask_placeholders(cached, _PH.findall(text)) if _PH.search(text) else cached
    masked, ph = _mask_placeholders(text)
    translated = _unmask_placeholders(_gtx_translate(masked, target), ph)
    cache.write_text(translated, encoding="utf-8")
    return translated


def _translate_batch_marked(vals: list[str], target: str) -> list[str]:
    masked_vals = []
    ph_lists: list[list[str]] = []
    for v in vals:
        m, ph = _mask_placeholders(v)
        masked_vals.append(m)
        ph_lists.append(ph)
    parts = [f"⟦{i}⟧{v}" for i, v in enumerate(masked_vals)]
    blob = "\n".join(parts)
    translated_blob = _gtx_translate(blob, target)
    out: list[str | None] = [None] * len(vals)
    for m in re.finditer(r"⟦(\d+)⟧\s*(.*?)(?=\n⟦\d+⟧|$)", translated_blob, re.S):
        idx = int(m.group(1))
        if 0 <= idx < len(vals):
            out[idx] = m.group(2).strip()
    result: list[str] = []
    for i, v in enumerate(vals):
        if out[i] is not None and out[i] != "":
            result.append(_unmask_placeholders(out[i], ph_lists[i]))  # type: ignore[arg-type]
        else:
            result.append(translate_text(v, next(k for k, t in MT_TARGET.items() if t == target)))
    return result


def translate_flat(flat_en: dict[str, str], lang: str, batch_size: int = 25) -> dict[str, str]:
    if lang == "en":
        return dict(flat_en)
    target = MT_TARGET.get(lang)
    out: dict[str, str] = {}
    pending_keys: list[str] = []
    pending_vals: list[str] = []

    for k, v in flat_en.items():
        if target is None:
            out[k] = v
            continue
        cache = _cache_path(lang, v)
        if cache.exists():
            cached = cache.read_text(encoding="utf-8")
            out[k] = _unmask_placeholders(cached, _PH.findall(v)) if _PH.search(v) else cached
        else:
            pending_keys.append(k)
            pending_vals.append(v)

    if not pending_vals:
        return out

    for i in range(0, len(pending_vals), batch_size):
        chunk_keys = pending_keys[i : i + batch_size]
        chunk_vals = pending_vals[i : i + batch_size]
        translated_vals = _translate_batch_marked(chunk_vals, target)  # type: ignore[arg-type]
        for k, v, tv in zip(chunk_keys, chunk_vals, translated_vals):
            _cache_path(lang, v).write_text(tv, encoding="utf-8")
            out[k] = tv
    return out


def translate_all_langs(flat_en: dict[str, str], langs: list[str] | None = None, workers: int = 4) -> dict[str, dict[str, str]]:
    langs = langs or non_english_codes()
    result: dict[str, dict[str, str]] = {}

    def one(lang: str) -> tuple[str, dict[str, str]]:
        return lang, translate_flat(flat_en, lang)

    with ThreadPoolExecutor(max_workers=workers) as ex:
        futs = [ex.submit(one, lang) for lang in langs]
        for fut in as_completed(futs):
            lang, pack = fut.result()
            result[lang] = pack
            print(f"  done {lang}", flush=True)
    return result
