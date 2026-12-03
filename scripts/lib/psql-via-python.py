#!/usr/bin/env python3
"""Minimal psql substitute using psycopg2 (file input or -c SQL)."""
from __future__ import annotations

import argparse
import os
import sys

try:
    import psycopg2
except ImportError:
    print("pip3 install psycopg2-binary", file=sys.stderr)
    raise SystemExit(1) from None


def parse_args(argv: list[str]) -> tuple[argparse.Namespace, list[str]]:
    p = argparse.ArgumentParser(add_help=False)
    p.add_argument("-h", "--host", default="localhost")
    p.add_argument("-p", "--port", type=int, default=5432)
    p.add_argument("-U", "--username", required=True)
    p.add_argument("-d", "--dbname", required=True)
    p.add_argument("-v", action="append", default=[])
    p.add_argument("-c", "--command", default="")
    p.add_argument("-f", "--file", default="")
    p.add_argument("extra", nargs="*")
    ns, rest = p.parse_known_args(argv)
    for item in rest:
        if item == "-f" and not ns.file:
            continue
    return ns, rest


def main() -> int:
    raw = sys.argv[1:]
    host, port, user, db = "localhost", 5432, "", ""
    on_error_stop = True
    command = ""
    sql_file = ""
    i = 0
    while i < len(raw):
        a = raw[i]
        if a in ("-h", "--host") and i + 1 < len(raw):
            host, i = raw[i + 1], i + 2
            continue
        if a in ("-p", "--port") and i + 1 < len(raw):
            port, i = int(raw[i + 1]), i + 2
            continue
        if a in ("-U", "--username") and i + 1 < len(raw):
            user, i = raw[i + 1], i + 2
            continue
        if a in ("-d", "--dbname") and i + 1 < len(raw):
            db, i = raw[i + 1], i + 2
            continue
        if a == "-v" and i + 1 < len(raw) and raw[i + 1].startswith("ON_ERROR_STOP"):
            on_error_stop = raw[i + 1].split("=", 1)[-1].strip() != "0"
            i += 2
            continue
        if a in ("-c", "--command") and i + 1 < len(raw):
            command, i = raw[i + 1], i + 2
            continue
        if a in ("-f", "--file") and i + 1 < len(raw):
            sql_file, i = raw[i + 1], i + 2
            continue
        if a == "<" and i + 1 < len(raw):
            sql_file, i = raw[i + 1], i + 2
            continue
        i += 1

    password = os.environ.get("PGPASSWORD", "")
    if not user:
        print("psql-via-python: missing -U", file=sys.stderr)
        return 1

    sql = command
    if sql_file == "-":
        sql = sys.stdin.read()
    elif sql_file:
        with open(sql_file, encoding="utf-8") as fh:
            sql = fh.read()
    if not sql.strip():
        print("psql-via-python: no SQL", file=sys.stderr)
        return 1

    conn = psycopg2.connect(
        host=host,
        port=port,
        user=user,
        password=password,
        dbname=db,
    )
    try:
        with conn:
            with conn.cursor() as cur:
                cur.execute(sql)
        conn.commit()
    except Exception as exc:
        conn.rollback()
        print(exc, file=sys.stderr)
        return 2 if on_error_stop else 0
    finally:
        conn.close()
    return 0


if __name__ == "__main__":
    raise SystemExit(main())