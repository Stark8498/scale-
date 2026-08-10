#!/usr/bin/env python3
import argparse, os, random, subprocess, tempfile, json
p=argparse.ArgumentParser(); p.add_argument('--harness',required=True); p.add_argument('--cases',type=int,default=200); p.add_argument('--report',default='FUZZ_RESULTS_PHASE15.json'); a=p.parse_args()
r=random.Random(0x52474C44); rows=[]
with tempfile.TemporaryDirectory() as td:
  for i in range(a.cases):
    n=r.randrange(0,4096)
    data=bytes(r.randrange(256) for _ in range(n))
    fp=os.path.join(td,f'{i}.bin'); open(fp,'wb').write(data)
    try:
      q=subprocess.run([a.harness,fp],stdout=subprocess.PIPE,stderr=subprocess.PIPE,timeout=2)
      ok=q.returncode>=0 and q.returncode in (0,2)
      rows.append({'case':i,'bytes':n,'exit':q.returncode,'ok':ok})
    except subprocess.TimeoutExpired:
      rows.append({'case':i,'bytes':n,'exit':'timeout','ok':False})
summary={'cases':len(rows),'ok':sum(x['ok'] for x in rows),'failed':sum(not x['ok'] for x in rows)}
open(a.report,'w').write(json.dumps({'summary':summary,'cases':rows},indent=2))
print(json.dumps(summary)); raise SystemExit(0 if summary['failed']==0 else 1)
