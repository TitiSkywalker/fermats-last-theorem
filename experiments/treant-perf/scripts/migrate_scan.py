"""ONE-OFF: map every forest-set entry of the FLT extract cache to its file; keep it only if its
stored source equals the work dir's current text and its .iface exists. Writes migrate/entries.json {rel: old_key}."""
import json, os, sys
from concurrent.futures import ProcessPoolExecutor
C = '/data/liguchan/.cache/treant-flt-fork-e2e/'; W = '/data/liguchan/Lean/Treant/local/flt-fork-e2e/work/'
SET = '5c1815dd4aa854d9'
def one(name):
    key = name.split('.')[0]
    try:
        t = json.load(open(C + name))
    except Exception as e:
        return key, None, 'unreadable'
    fn = t.get('fileName', '')
    if not fn.startswith('\x00root/'):
        return key, None, 'path:' + fn[:40]
    rel = fn[6:]
    try:
        cur = open(W + rel, encoding='utf-8', newline='').read()
    except Exception:
        return key, rel, 'nofile'
    if t.get('source') != cur:
        return key, rel, 'source-differs'
    if not os.path.exists(C + key + '.iface'):
        return key, rel, 'noiface'
    return key, rel, 'ok'
if __name__ == '__main__':
    names = [n for n in os.listdir(C) if n.endswith('.' + SET + '.json')]
    with ProcessPoolExecutor(128) as ex:
        res = list(ex.map(one, names, chunksize=64))
    from collections import Counter
    print(Counter(r[2].split(':')[0] for r in res))
    ok = {}
    for key, rel, st in res:
        if st == 'ok':
            ok.setdefault(rel, []).append(key)
    print('files with a valid entry', len(ok), 'files with >1 entries', sum(1 for v in ok.values() if len(v) > 1))
    json.dump({r: sorted(v) for r, v in ok.items()}, open('migrate/entries.json', 'w'))
