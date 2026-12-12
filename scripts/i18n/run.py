#!/usr/bin/env python3
"""AyanLab i18n pipeline CLI.

Usage:
  python3 scripts/i18n/run.py platform
  python3 scripts/i18n/run.py hrm-ui
  python3 scripts/i18n/run.py pms-ui
  python3 scripts/i18n/run.py mobile
  python3 scripts/i18n/run.py stubs
  python3 scripts/i18n/run.py all
  python3 scripts/i18n/run.py audit
"""
from __future__ import annotations

import sys
from pathlib import Path

sys.path.insert(0, str(Path(__file__).resolve().parent))

from adapters import (  # noqa: E402
    bootstrap_stub_ui,
    expand_all_hrm_ui,
    fill_all_mobile_arbs,
    fill_platform_columns,
    fill_platform_messages,
    fill_pms_ui,
)
from audit import run_audit  # noqa: E402


def main(argv: list[str]) -> int:
    cmd = (argv[1] if len(argv) > 1 else "all").strip()
    if cmd == "platform":
        fill_platform_messages()
        fill_platform_columns()
    elif cmd == "hrm-ui":
        expand_all_hrm_ui()
    elif cmd == "pms-ui":
        fill_pms_ui()
    elif cmd == "mobile":
        fill_all_mobile_arbs()
    elif cmd == "stubs":
        bootstrap_stub_ui("vault", "AyanLab Vault")
        bootstrap_stub_ui("crm", "AyanLab CRM")
        bootstrap_stub_ui("comm", "AyanLab Comm")
        bootstrap_stub_ui("booking", "AyanLab Booking")
    elif cmd == "audit":
        return run_audit()
    elif cmd == "all":
        fill_platform_messages()
        fill_platform_columns()
        expand_all_hrm_ui()
        fill_pms_ui()
        fill_all_mobile_arbs()
        bootstrap_stub_ui("vault", "AyanLab Vault")
        bootstrap_stub_ui("crm", "AyanLab CRM")
        bootstrap_stub_ui("comm", "AyanLab Comm")
        bootstrap_stub_ui("booking", "AyanLab Booking")
        return run_audit()
    else:
        print(__doc__)
        return 2
    return 0


if __name__ == "__main__":
    raise SystemExit(main(sys.argv))
