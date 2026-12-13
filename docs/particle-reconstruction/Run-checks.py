"""Run offline from any directory after extracting the complete folder."""
import os, sys, subprocess
from pathlib import Path
if __name__ == '__main__':
    checks=sorted((Path(__file__).resolve().parent/'Checks').glob('*.py'))
    if len(checks)!=20: raise RuntimeError('The full folder should contain 20 checks.')
    for path in checks:
        print('Running',path.name,flush=True)
        subprocess.run([sys.executable,'-X','utf8',str(path)],cwd=path.parent,check=True,env={**os.environ,'PYTHONIOENCODING':'utf-8','PYTHONOPTIMIZE':'0','PYTHONDONTWRITEBYTECODE':'1'})
    print('Passed',len(checks),'check scripts.')
