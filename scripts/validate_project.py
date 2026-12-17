#!/usr/bin/env python3
"""Validate STGR Browser's repository metadata using only the Python stdlib."""

from __future__ import annotations

import json
import re
import sys
from pathlib import Path

ROOT = Path(__file__).resolve().parents[1]


def fail(message: str) -> None:
    print(f"ERROR: {message}", file=sys.stderr)
    raise SystemExit(1)


def main() -> None:
    required = [
        "README.md",
        "branding/theme.json",
        "engine/servo.lock",
        "docs/architecture.md",
        "docs/building-windows.md",
        "docs/ci-cd.md",
        "docs/roadmap.md",
        "patches/servo/0001-stgr-native-egui-theme.patch",
        "scripts/apply-patches.ps1",
    ]
    missing = [path for path in required if not (ROOT / path).is_file()]
    if missing:
        fail("Missing required project files: " + ", ".join(missing))

    theme = json.loads((ROOT / "branding/theme.json").read_text(encoding="utf-8"))
    colors = theme.get("colors", {})
    required_colors = {
        "background": "#101012",
        "crimson": "#7A2028",
        "gold": "#A78332",
        "text": "#E8E1D6",
    }
    for token, expected in required_colors.items():
        actual = colors.get(token)
        if actual != expected:
            fail(f"Theme token {token!r}: expected {expected}, got {actual!r}")
    for token, value in colors.items():
        if not isinstance(value, str) or not re.fullmatch(r"#[0-9A-Fa-f]{6}", value):
            fail(f"Theme color {token!r} must be a six-digit hex color.")

    patch_text = (ROOT / "patches/servo/0001-stgr-native-egui-theme.patch").read_text(encoding="utf-8")
    expected_patch_markers = [
        "@@ -257,6 +257,31 @@",
        'INITIAL_WINDOW_TITLE: &str = "STGR Browser"',
        'ProductName = "STGR Browser"',
        "egui::Visuals::dark()",
    ]
    if any(marker not in patch_text for marker in expected_patch_markers):
        fail("STGR Servo patch is missing a required native-shell branding change.")

    lock = json.loads((ROOT / "engine/servo.lock").read_text(encoding="utf-8"))
    if lock.get("repository") != "https://github.com/servo/servo.git":
        fail("Unexpected Servo repository URL.")
    if not re.fullmatch(r"[0-9a-f]{40}", lock.get("commit", "")):
        fail("Servo lock must contain a full lowercase 40-character commit SHA.")

    print("STGR Browser repository metadata is valid.")
    print(f"Brand: {theme.get('name')} ({theme.get('mode')} mode)")
    print(f"Servo baseline: {lock['commit']}")


if __name__ == "__main__":
    main()
