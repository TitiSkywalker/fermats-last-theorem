#!/usr/bin/env python3
"""How much of the modules that import the three restored instances shortcuts (directly or not)
has the current gate build rebuilt. Usage: rebuild_progress.py <start ISO>"""
import datetime, os, sys
start = datetime.datetime.fromisoformat(sys.argv[1]).timestamp()
root = 'work'
seeds = ['Definitions.Def_ModularCurve_NodeLocalizedPlaces',
         'P2M.Sol.S_ModularCurve_qExpand_coeffEmb_mem_laurentBaseChange_xHFunctionField_of_mem_modularFunctionFieldFull',
         'Theorems.Thm_ModularCurve_FullLevel_map_jChartFin_mem_ssJSet_of_exists_two_minimalPrimes_span_le_chartAlgFin_laurentBaseChange_gamma0_mul']
def imports_of(p):
    out, inblock = [], False
    for line in open(p, errors='ignore'):
        s = line.strip()
        if inblock:
            inblock = '/-' not in s
            continue
        if not s or s.startswith('--'):
            continue
        if s.startswith('/-'):
            inblock = '-/' not in s[2:]
            continue
        if s.startswith('import '):
            out.append(s.split()[1])
            continue
        if not s.startswith(('module', 'prelude')):
            break
    return out
rev = {}
for d, dirs, files in os.walk(root):
    dirs[:] = [x for x in dirs if x not in ('.lake', '.git')]
    for f in files:
        if f.endswith('.lean'):
            rel = os.path.join(d, f)[len(root) + 1:-5].replace('/', '.')
            for i in imports_of(os.path.join(d, f)):
                rev.setdefault(i, []).append(rel)
seen, stack = set(seeds), list(seeds)
while stack:
    for x in rev.get(stack.pop(), []):
        if x not in seen:
            seen.add(x); stack.append(x)
done = old = 0
for m in seen:
    p = os.path.join('work/.lake/build/lib/lean', m.replace('.', '/') + '.olean')
    if os.path.exists(p):
        if os.path.getmtime(p) >= start: done += 1
        else: old += 1
print(f"closure {len(seen)}: rebuilt {done}, old {old}, remaining {len(seen) - done - old}")
