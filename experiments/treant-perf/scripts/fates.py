#!/usr/bin/env python3
"""Summarise an instances step's report: rounds, traced modules, candidates by round and stage."""
import collections
import json
import sys

r = json.load(open(sys.argv[1]))
res = r.get("result") or {}
c = res.get("candidates") or []
print("summary:", r.get("summary"))
print("rounds:", res.get("rounds"), "traced:", len(res.get("traced") or []), "candidates:", len(c))
print("by round:", dict(collections.Counter(x["round"] for x in c)))
print("by stage:", dict(collections.Counter(x["stage"] for x in c)))
for x in c:
    if x["stage"] in ("accepted", "build"):
        print(f'  {x["round"]} {x["stage"]:9} {x["module"]}: {x["reason"][:110]}')
