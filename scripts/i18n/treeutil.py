#!/usr/bin/env python3
"""Flatten / unflatten nested message trees; ARB helpers."""
from __future__ import annotations

from typing import Any


# Use a separator that won't appear in i18n object keys (some keys contain ".").
SEP = "\x1e"


def flatten(tree: Any, prefix: str = "") -> dict[str, str]:
    out: dict[str, str] = {}
    if isinstance(tree, dict):
        for k, v in tree.items():
            key = f"{prefix}{SEP}{k}" if prefix else str(k)
            if isinstance(v, dict):
                out.update(flatten(v, key))
            elif isinstance(v, list):
                for i, item in enumerate(v):
                    ik = f"{key}{SEP}{i}"
                    if isinstance(item, dict):
                        out.update(flatten(item, ik))
                    elif isinstance(item, str):
                        out[ik] = item
            elif isinstance(v, str):
                out[key] = v
    return out


def unflatten(flat: dict[str, str]) -> dict[str, Any]:
    root: dict[str, Any] = {}
    for dotted, value in flat.items():
        parts = dotted.split(SEP)
        cur = root
        for p in parts[:-1]:
            nxt = cur.get(p)
            if not isinstance(nxt, dict):
                nxt = {}
                cur[p] = nxt
            cur = nxt
        cur[parts[-1]] = value
    return root


def arb_string_keys(arb: dict[str, Any]) -> dict[str, str]:
    return {
        k: v
        for k, v in arb.items()
        if not k.startswith("@") and isinstance(v, str)
    }


def merge_arb(en_arb: dict[str, Any], translated: dict[str, str]) -> dict[str, Any]:
    out = dict(en_arb)
    for k, v in translated.items():
        if k in out and isinstance(out[k], str):
            out[k] = v
    return out


def json_dumps_str(s: str) -> str:
    import json

    return json.dumps(s, ensure_ascii=False)


def emit_ts_object(obj: Any, indent: int = 2) -> str:
    """Emit a JS/TS object literal from a nested dict of strings."""

    def walk(node: Any, level: int) -> str:
        pad = " " * (indent * level)
        pad_in = " " * (indent * (level + 1))
        if isinstance(node, dict):
            if not node:
                return "{}"
            lines = ["{"]
            items = list(node.items())
            for i, (k, v) in enumerate(items):
                if isinstance(k, str) and k.isidentifier():
                    key = k
                elif isinstance(k, str) and k.isdigit():
                    key = k
                else:
                    key = json_dumps_str(str(k))
                comma = "," if i < len(items) - 1 else ""
                if isinstance(v, dict):
                    lines.append(f"{pad_in}{key}: {walk(v, level + 1)}{comma}")
                elif isinstance(v, list):
                    inner = ", ".join(
                        walk(x, level + 1) if isinstance(x, (dict, list)) else json_dumps_str(str(x))
                        for x in v
                    )
                    lines.append(f"{pad_in}{key}: [{inner}]{comma}")
                else:
                    lines.append(f"{pad_in}{key}: {json_dumps_str(str(v))}{comma}")
            lines.append(f"{pad}}}")
            return "\n".join(lines)
        return json_dumps_str(str(node))

    return walk(obj, 0)
