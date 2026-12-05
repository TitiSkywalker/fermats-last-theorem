#!/usr/bin/env python3
"""Fill the whole-run README's placeholders from the measurement outputs.

Usage: fill_readme.py <readme> <det/final.out> <final build disk in GB> <jobs> <disk pct>
Reads det/final.out (`scripts.det_cost compare det/base det/final`) and substitutes.
"""
import re
import sys

readme, compare, disk, jobs, diskpct = sys.argv[1:6]
text = open(compare).read()

def line(prefix):
    for l in text.splitlines():
        if prefix in l:
            return l
    raise SystemExit(f"no line with {prefix!r}")

fin = line("det/final:")
base = line("det/base:")
# e.g. local/...: modules=55776 total=2.9e+15 (-4.5%) imports=5.8e+14 (-6.2%) elab=2.3e+15 (-4.1%)
total = re.search(r"total=([\d.e+]+) \(([-+][\d.]+)%\)", fin)
imps = re.search(r"imports=([\d.e+]+) \(([-+][\d.]+)%\)", fin)
elab = re.search(r"elab=([\d.e+]+) \(([-+][\d.]+)%\)", fin)
rss_lines = [l for l in text.splitlines() if "sum=" in l]
frss = re.search(r"p99=([\d.]+) GiB", rss_lines[1]) if len(rss_lines) > 1 else None
fmax = re.search(r"max=([\d.]+) GiB", rss_lines[1]) if len(rss_lines) > 1 else None
fsum = re.search(r"sum=([\d.]+) TiB \(([-+][\d.]+)%\)", rss_lines[1]) if len(rss_lines) > 1 else None

def si(v):
    x = float(v)
    for unit, scale in (("P", 1e15), ("T", 1e12), ("G", 1e9)):
        if abs(x) >= scale:
            return f"{x / scale:.2f}{unit}"
    return f"{x:.0f}"

subs = {
    "{{PCT}}": total.group(2) + "%",
    "{{FINAL_T}}": si(total.group(1)),
    "{{IMPORT_PCT}}": imps.group(2) + "%",
    "{{ELAB_PCT}}": elab.group(2) + "%",
    "{{FINAL_RSS}}": f"{frss.group(1)} / {fmax.group(1)} GiB",
    "{{FINAL_AGGR}}": f"{fsum.group(1)} TiB",
    "{{RSSPCT}}": fsum.group(2) + "%",
    "{{FINAL_DISK}}": f"{disk} GB ({diskpct})",
    "{{DISKPCT}}": diskpct,
    "{{JOBS}}": jobs,
    "{{FAILED}}": "No module fails under synchronous elaboration, in either tree.",
}
out = text
for k, v in subs.items():
    out = out.replace(k, v)
open(readme, "w").write(out)
left = re.findall(r"\{\{[A-Z_]+\}\}", out)
print("filled; left:", left)
