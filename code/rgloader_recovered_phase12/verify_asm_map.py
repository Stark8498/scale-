#!/usr/bin/env python3
import argparse, json, re, sys
from pathlib import Path
p=argparse.ArgumentParser()
p.add_argument('asm')
p.add_argument('--expectations', default=str(Path(__file__).with_name('asm_expectations.json')))
a=p.parse_args()
text=Path(a.asm).read_text(errors='replace')
exp=json.loads(Path(a.expectations).read_text())
rows=[]
missing=[]
for label in exp['required_labels']:
    # accept symbol definitions and references; definitions commonly occur as `.globl X` + `X:`
    defined=bool(re.search(r'(?m)^\s*'+re.escape(label)+r'\s*:', text))
    referenced=label in text
    rows.append((label,defined,referenced))
    if not referenced: missing.append(label)
print('label\tdefined\treferenced')
for r in rows: print(f'{r[0]}\t{int(r[1])}\t{int(r[2])}')
if missing:
    print('missing:', ', '.join(missing), file=sys.stderr)
    raise SystemExit(1)
print(f'asm consistency: OK ({len(rows)} symbols found)')
