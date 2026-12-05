"""ONE-OFF: hard-link each valid old forest entry (+ .iface) to its key under the new extractor (36374a1),
and write index.json naming the new keys. Old entries are kept."""
import json, os
C = '/data/liguchan/.cache/treant-flt-fork-e2e/'; S = '.5c1815dd4aa854d9.json'
st = json.load(open('migrate/index.stage1.json')); new = json.load(open('migrate/new_keys.json'))['keys']
files = {}; linked = exist = 0
for rel, old in st['files'].items():
    k = new[rel]
    for suf in (S, '.iface'):
        dst = C + k + suf
        if os.path.exists(dst):
            exist += 1
        else:
            os.link(C + old + suf, dst); linked += 1
    files[rel] = k
idx = {'version': st['version'], 'files': dict(sorted(files.items())), 'sets': st['sets']}
tmp = C + '.index.migrate.tmp'
json.dump(idx, open(tmp, 'w'), separators=(',', ':')); os.replace(tmp, C + 'index.json')
json.dump(idx, open('migrate/index.after.json', 'w'), separators=(',', ':'))
print('files', len(files), 'links made', linked, 'already present', exist)
