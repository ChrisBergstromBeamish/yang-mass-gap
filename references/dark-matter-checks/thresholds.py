"""Finite spectral examples in the mass-gap article. Standard library, Python 3."""
from math import exp, log, sqrt, isclose
from fractions import Fraction as F

def near(x, y, tol=1e-10):
    assert isclose(x,y,rel_tol=tol,abs_tol=tol), (x,y)

def levels(g):
    d=sqrt(9+4*g*g)
    hi=(7+d)/2
    lo=(10-g*g)/hi
    w=(hi-5)/d
    return lo,hi,w

if not __debug__:
    raise RuntimeError('Run without -O')
for j in range(317):
    g=j/100
    lo,hi,w=levels(g)
    near(lo*hi,10-g*g)
    near(lo+hi,7)
    near(w*lo+(1-w)*hi,5)
    assert lo>0 and 0<=w<1
    assert lo>=2*(1-g/sqrt(10))-1e-12
    if w:
        t=log((1-w)/w)/(hi-lo)
        near(w*exp(-lo*t),(1-w)*exp(-hi*t))
    last=6
    for k in range(251):
        t=k/50
        low=w*exp(-lo*t)
        high=(1-w)*exp(-hi*t)
        slope=(lo*low+hi*high)/(low+high)
        assert lo-1e-12<=slope<=last+1e-12
        last=slope
        if not j:near(slope,5)
        z=(1-w)*exp(-(hi-lo)*t)
        near(slope,(w*lo+z*hi)/(w+z))
lo,hi,w=levels(2)
near(lo,1);near(hi,6);near(w,.2)
near(log((1-w)/w)/(hi-lo),log(4)/5)
last=1
for n in range(1,1001):
    lo,hi,_=levels(sqrt(10-1/n))
    assert 0<lo<last
    near(lo,float(F(1,n))/hi);last=lo
print('317 coupling settings, 79,567 slopes and 1,000 blocks checked.')
print('g = 2. Energies 1 and 6. Lower weight 1/5. Crossover',log(4)/5)
print('Bound',2*(1-2/sqrt(10)),' 1000th block lower energy',last)

