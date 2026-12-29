#!/usr/bin/env python3
# Key sheet for Ctrl b ?. Reads "// GROUP: label" at the end of bind lines.
import re
import shutil
import sys
import termios
import tty
from pathlib import Path

CONFIG = Path(__file__).resolve().parents[1] / "config.kdl"
BIND = re.compile(r'^\s*bind "((?:\\.|[^"\\])+)" \{.*// ([A-Z]+): (.+)$')
GAP = 3

groups = {}
for line in CONFIG.read_text().splitlines():
    if match := BIND.match(line):
        key, group, label = match.groups()
        groups.setdefault(group, {}).setdefault(label, []).append(key.replace("\\", ""))

columns = []
for group, labels in groups.items():
    rows = []
    for label, keys in labels.items():
        # Keys that share a label share a row. Digits become a range.
        text = f"{keys[0]}-{keys[-1]}" if len(keys) > 2 and "".join(keys).isdigit() else " ".join(keys)
        rows.append((text, label))
    key_width = max(len(key) for key, _ in rows)
    width = max(len(group), key_width + 2 + max(len(label) for _, label in rows))
    cells = [(f"\033[1;34m{group}\033[0m", len(group))]
    for key, label in rows:
        cells.append((f"\033[1;33m{key:<{key_width}}\033[0m  {label}", key_width + 2 + len(label)))
    columns.append((width, cells))

# Put columns side by side until the popup is full, then start a new band.
bands, used = [[]], 1
for column in columns:
    if bands[-1] and used + column[0] > shutil.get_terminal_size().columns:
        bands.append([])
        used = 1
    bands[-1].append(column)
    used += column[0] + GAP

lines = []
for band in bands:
    for row in range(max(len(cells) for _, cells in band)):
        line = " "
        for width, cells in band:
            text, length = cells[row] if row < len(cells) else ("", 0)
            line += text + " " * (width - length + GAP)
        lines.append(line.rstrip())
    lines.append("")
print("\n".join(lines) + "\033[2m Press any key to close.\033[0m\033[?25l", end="", flush=True)

fd = sys.stdin.fileno()
saved = termios.tcgetattr(fd)
try:
    tty.setraw(fd)
    sys.stdin.buffer.raw.read(16)
finally:
    termios.tcsetattr(fd, termios.TCSANOW, saved)
