#!/usr/bin/env python3
import argparse, json, subprocess, tempfile
from pathlib import Path
p=argparse.ArgumentParser(description='Validate already-decoded RGLoader AST fixtures')
p.add_argument('inputs', nargs='+')
p.add_argument('--decompiler', default='./ruby_decompile')
p.add_argument('--ruby', default='ruby')
p.add_argument('--report', default='corpus_report.json')
a=p.parse_args()
files=[]
for x in a.inputs:
    q=Path(x)
    files.extend(sorted(q.glob('*.bin')) if q.is_dir() else [q])
rows=[]
for f in files:
    r=subprocess.run([a.decompiler, str(f)], capture_output=True, text=True)
    row={'file':str(f),'decode_exit':r.returncode,'decode_stderr':r.stderr.strip(),'ruby_syntax_exit':None}
    if r.returncode==0:
        with tempfile.NamedTemporaryFile('w',suffix='.rb',delete=False) as tf:
            tf.write(r.stdout); tmp=tf.name
        s=subprocess.run([a.ruby,'-c',tmp],capture_output=True,text=True)
        row['ruby_syntax_exit']=s.returncode
        row['ruby_syntax']= (s.stdout+s.stderr).strip()
        row['source_preview']=r.stdout[:240]
    rows.append(row)
summary={'total':len(rows),'decode_ok':sum(x['decode_exit']==0 for x in rows),'syntax_ok':sum(x.get('ruby_syntax_exit')==0 for x in rows)}
Path(a.report).write_text(json.dumps({'summary':summary,'fixtures':rows},indent=2))
print(json.dumps(summary))
raise SystemExit(0 if summary['total'] and summary['decode_ok']==summary['total'] and summary['syntax_ok']==summary['total'] else 1)
