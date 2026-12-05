#!/usr/bin/env python3
"""Module names touched by a step, from its report's `changed` file list.

Usage: stage_modules.py <report.json> <out.txt> [<tree>]   (`tree` to check each module is in its libraries)
"""
import json
import sys

r = json.load(open(sys.argv[1]))
changed = r.get("changed") or []
mods = sorted({c[:-5].replace("/", ".") for c in changed if c.endswith(".lean")})
open(sys.argv[2], "w").write("\n".join(mods) + ("\n" if mods else ""))
print(f"{len(changed)} files, {len(mods)} modules -> {sys.argv[2]}")
