"""Check the supplement. Run from a matching Lean/Mathlib environment for all tests."""
from pathlib import Path
import re,sys,os,subprocess,hashlib
ROOT=Path(__file__).resolve().parent
def run(cmd):
    print(">",' '.join("python" if v==sys.executable else v for v in cmd))
    v=subprocess.run(cmd,cwd=ROOT,encoding='utf8',capture_output=True,env={**os.environ,"PYTHONUTF8":"1"})
    log=v.stdout+v.stderr
    print(log.strip())
    if v.returncode:raise SystemExit(v.returncode)
    return log

if __name__=="__main__":
    if hasattr(sys.stdout,'reconfigure'):sys.stdout.reconfigure(encoding='utf8')
    if not __debug__:raise RuntimeError("Run without -O")
    if set(sys.argv[1:])-{'--python-only'}:raise SystemExit('Optional switch --python-only')
    print("Selected checks for 7.8. Python",sys.version.split()[0])
    py=['bridge.py','waves.py','granularity.py','spectral.py']
    formal={'Whole.lean':5,'Granular.lean':13}
    for name in py+list(formal):print(hashlib.sha256((ROOT/name).read_bytes()).hexdigest(), name)
    for p in py:run([sys.executable,'-B','-X','utf8',p])
    if '--python-only' not in sys.argv:
        lean=['lean','+leanprover/lean4:v4.37.0-rc1']
        run(lean+['--version'])
        for p,n in formal.items():
            t=run(lean+['-j2',p])
            reports=re.findall(r"depends on axioms:\s*\[([^]]*)\]",t)
            assert len(reports)==n and not re.search(r'sorryAx|warning:|error:',t)
            for r in reports:assert set(z.strip() for z in r.split(','))<={'propext','Quot.sound','Classical.choice'}
        print("PASS. 18 Lean statements. Analytic and physical claims are not certified as a whole.")
    print("PASS. Four Python sample suites. No computation tests the continuum conjecture.")
