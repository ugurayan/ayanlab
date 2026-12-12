#!/usr/bin/env python3
"""Minimal JS/TS object-literal parser/emitter for i18n packs (strings + nested objects)."""
from __future__ import annotations

from typing import Any


class ParseError(Exception):
    pass


class Parser:
    def __init__(self, src: str):
        self.src = src
        self.i = 0
        self.n = len(src)

    def peek(self) -> str:
        return self.src[self.i] if self.i < self.n else ""

    def skip_ws(self) -> None:
        while self.i < self.n:
            c = self.src[self.i]
            if c in " \t\r\n":
                self.i += 1
                continue
            if c == "/" and self.i + 1 < self.n and self.src[self.i + 1] == "/":
                while self.i < self.n and self.src[self.i] not in "\n":
                    self.i += 1
                continue
            if c == "/" and self.i + 1 < self.n and self.src[self.i + 1] == "*":
                self.i += 2
                while self.i + 1 < self.n and not (self.src[self.i] == "*" and self.src[self.i + 1] == "/"):
                    self.i += 1
                self.i += 2
                continue
            break

    def expect(self, ch: str) -> None:
        self.skip_ws()
        if self.peek() != ch:
            raise ParseError(f"expected {ch!r} at {self.i}, got {self.peek()!r}")
        self.i += 1

    def parse_string(self) -> str:
        self.skip_ws()
        quote = self.peek()
        if quote not in "\"'":
            raise ParseError(f"expected string at {self.i}")
        self.i += 1
        out = []
        while self.i < self.n:
            c = self.src[self.i]
            if c == "\\":
                self.i += 1
                if self.i >= self.n:
                    break
                esc = self.src[self.i]
                mapping = {"n": "\n", "t": "\t", "r": "\r", '"': '"', "'": "'", "\\": "\\"}
                out.append(mapping.get(esc, esc))
                self.i += 1
                continue
            if c == quote:
                self.i += 1
                return "".join(out)
            out.append(c)
            self.i += 1
        raise ParseError("unterminated string")

    def parse_ident(self) -> str:
        self.skip_ws()
        if not (self.peek().isalpha() or self.peek() in "_$"):
            raise ParseError(f"expected ident at {self.i}")
        start = self.i
        self.i += 1
        while self.i < self.n and (self.src[self.i].isalnum() or self.src[self.i] in "_$"):
            self.i += 1
        return self.src[start : self.i]

    def parse_number(self) -> str:
        self.skip_ws()
        start = self.i
        if self.peek() == "-":
            self.i += 1
        if not self.peek().isdigit():
            raise ParseError(f"expected number at {self.i}")
        while self.peek().isdigit():
            self.i += 1
        return self.src[start : self.i]

    def parse_value(self) -> Any:
        self.skip_ws()
        c = self.peek()
        if c in "\"'":
            return self.parse_string()
        if c == "{":
            return self.parse_object()
        if c == "[":
            return self.parse_array()
        if c.isdigit() or c == "-":
            # numeric values are rare in i18n; keep as string for stability
            return self.parse_number()
        ident = self.parse_ident()
        if ident in ("true", "false", "null"):
            return {"true": True, "false": False, "null": None}[ident]
        raise ParseError(f"unexpected value {ident!r} at {self.i}")

    def parse_array(self) -> list[Any]:
        self.expect("[")
        arr: list[Any] = []
        self.skip_ws()
        if self.peek() == "]":
            self.i += 1
            return arr
        while True:
            arr.append(self.parse_value())
            self.skip_ws()
            if self.peek() == ",":
                self.i += 1
                self.skip_ws()
                if self.peek() == "]":
                    self.i += 1
                    break
                continue
            if self.peek() == "]":
                self.i += 1
                break
            raise ParseError(f"expected , or ] at {self.i}")
        return arr

    def parse_object(self) -> dict[str, Any]:
        self.expect("{")
        obj: dict[str, Any] = {}
        self.skip_ws()
        if self.peek() == "}":
            self.i += 1
            return obj
        while True:
            self.skip_ws()
            if self.peek() in "\"'":
                key = self.parse_string()
            elif self.peek().isdigit():
                key = self.parse_number()
            else:
                key = self.parse_ident()
            self.skip_ws()
            self.expect(":")
            value = self.parse_value()
            obj[key] = value
            self.skip_ws()
            if self.peek() == ",":
                self.i += 1
                self.skip_ws()
                if self.peek() == "}":
                    self.i += 1
                    break
                continue
            if self.peek() == "}":
                self.i += 1
                break
            raise ParseError(f"expected , or }} at {self.i}")
        return obj


def parse_object_literal(src: str) -> dict[str, Any]:
    return Parser(src.strip()).parse_object()


def extract_export_const_object(ts_src: str, export_name: str) -> dict[str, Any] | None:
    """Extract `export const NAME = { ... }` object (top-level)."""
    needle = f"export const {export_name}"
    idx = ts_src.find(needle)
    if idx < 0:
        needle = f"const {export_name}"
        idx = ts_src.find(needle)
    if idx < 0:
        return None
    eq = ts_src.find("=", idx)
    if eq < 0:
        return None
    brace = ts_src.find("{", eq)
    if brace < 0:
        return None
    # find matching close brace
    depth = 0
    i = brace
    in_str = None
    escape = False
    while i < len(ts_src):
        c = ts_src[i]
        if in_str:
            if escape:
                escape = False
            elif c == "\\":
                escape = True
            elif c == in_str:
                in_str = None
            i += 1
            continue
        if c in "\"'":
            in_str = c
            i += 1
            continue
        if c == "{":
            depth += 1
        elif c == "}":
            depth -= 1
            if depth == 0:
                return parse_object_literal(ts_src[brace : i + 1])
        i += 1
    return None


def replace_export_const_object(ts_src: str, export_name: str, new_obj_src: str) -> str:
    needle = f"export const {export_name}"
    idx = ts_src.find(needle)
    prefix = "export const "
    if idx < 0:
        needle = f"const {export_name}"
        idx = ts_src.find(needle)
        prefix = "const "
        if idx < 0:
            raise ParseError(f"export {export_name} not found")
    eq = ts_src.find("=", idx)
    brace = ts_src.find("{", eq)
    depth = 0
    i = brace
    in_str = None
    escape = False
    while i < len(ts_src):
        c = ts_src[i]
        if in_str:
            if escape:
                escape = False
            elif c == "\\":
                escape = True
            elif c == in_str:
                in_str = None
            i += 1
            continue
        if c in "\"'":
            in_str = c
            i += 1
            continue
        if c == "{":
            depth += 1
        elif c == "}":
            depth -= 1
            if depth == 0:
                end = i + 1
                # consume trailing ` as const` if present
                rest = ts_src[end:]
                import re

                m = re.match(r"\s*as\s+const", rest)
                if m:
                    end += m.end()
                return ts_src[:brace] + new_obj_src + ts_src[end:]
        i += 1
    raise ParseError("unbalanced braces")
