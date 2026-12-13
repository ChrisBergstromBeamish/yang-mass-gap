"""Run every chapter check from this folder or another working directory.
Requires Python 3.10+ and Lean with the pinned toolchain already installed.
Only Python's standard library and Lean Std are used. No input downloads.
"""
from pathlib import Path
import subprocess
import hashlib
import sys,os,re,shutil
ROOT=Path(__file__).resolve().parent
PIN='leanprover/lean4:v4.37.0-rc1'
SCRIPTS=['dark.py','geometry.py','mixing.py','gauge.py','homogeneous.py','transfer.py','conditional.py']
PROOFS=['Gap.lean','Overlap.lean','Transfer.lean']

def run(cmd,expected=0):
    print('\n'+' '.join(['python' if c==sys.executable else c for c in cmd]),flush=True)
    v=subprocess.run(cmd, cwd=ROOT,encoding='utf-8',capture_output=True,
                     env={**os.environ,'PYTHONUTF8':'1','PYTHONDONTWRITEBYTECODE':'1'})
    out=v.stdout+v.stderr
    print(out.strip())
    if v.returncode: raise RuntimeError('Command failed')
    if expected:
        if re.search(r'\bsorryAx\b|warning:|error:',out):raise RuntimeError('Unexpected diagnostic')
        reports=re.findall(r"depends on axioms: \[([^]]*)\]",out)
        if len(reports)!=expected:raise RuntimeError('Unexpected theorem count')
        for row in reports:
            if set(row.split(', '))-{'propext','Classical.choice','Quot.sound'}:
                raise RuntimeError('Unexpected axiom report in '+cmd[-1])
    return out

if __name__=='__main__':
    if hasattr(sys.stdout,'reconfigure'):sys.stdout.reconfigure(encoding='utf-8')
    if not __debug__:raise SystemExit('Run with assertions enabled.')
    if any(arg!='--python-only' for arg in sys.argv[1:]):raise SystemExit('Optional flag: --python-only')
    print('Python',sys.version.split()[0])
    for name in SCRIPTS+PROOFS:
        print(hashlib.sha256((ROOT/name).read_bytes()).hexdigest(),name)
    for name in SCRIPTS:
        run([sys.executable,'-B','-X','utf8',name])
    if '--python-only' in sys.argv:
        print('PASS. Seven Python checks only. No Lean invocation.')
    else:
        if not shutil.which('lean'):raise SystemExit('Lean not found. Use --python-only for the numerical checks.')
        version=run(['lean','+'+PIN,'--version'])
        if '4.37.0-rc1' not in version:raise RuntimeError('Unexpected Lean toolchain')
        for name,n in zip(PROOFS,(20,6,3)):
            src=(ROOT/name).read_text('utf-8')
            if len(re.findall(r'(?m)^#print axioms ',src))!=n:raise RuntimeError('Theorem list changed')
            run(['lean','+'+PIN,'-j1',name],n)
        print('PASS. Seven Python scripts and 29 Lean axiom reports across three files.')
        print('This checks finite examples, symbolic identities and conditional implications. The analytic arguments are in the articles.')

