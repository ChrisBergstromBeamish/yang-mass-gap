"""Run under Python 3.10+ without -O. Checks the conditional charge count,
colour Casimirs, the Higgs norm identity and the inclusive beta weight."""
from math import pi, sqrt, sin, cos, radians, isclose
from cmath import exp

# From |3 + 18a| <= 11 there are finitely many integers to check.
lower, upper = -(14//18), (11-3)//18
assert (lower, upper) == (0, 0)
solutions = [(a,b,r) for a in range(lower,upper+1) for b in (0,1)
             for r in range(1,12) if r*(1-2*b) == 3+18*a]
assert solutions == [(0,0,3)]
assert 15*(1-2) == 3-18
print('Allowed quark shift, lepton shift, active count:',solutions)

def dagger(a):
    return [[z.conjugate() for z in col] for col in zip(*a)]

def mul(a,b):
    return [[sum(x*y for x,y in zip(row,col)) for col in zip(*b)] for row in a]

def check(a,b):
    assert len(a)==len(b) and all(len(x)==len(y) for x,y in zip(a,b))
    assert max(abs(x-y) for u,v in zip(a,b) for x,y in zip(u,v)) < 1e-12

def comm(a,b):
    return [[x-y for x,y in zip(u,v)] for u,v in zip(mul(a,b),mul(b,a))]

def linear(a,s=1):
    return [[x*s for x in row] for row in a]

def diag(*w):
    return [[x*(i==j) for j in range(len(w))] for i,x in enumerate(w)]

def total(mats):
    return [[sum(items) for items in zip(*rows)] for rows in zip(*mats)]

# SU(3) using trace t_i t_j = delta_ij / 2.
gen = [diag(.5,-.5,0),linear(diag(1,1,-2),1/(2*sqrt(3)))]
for i,j in [(0,1),(0,2),(1,2)]:
    for c in [.5,-.5j]:
        a = diag(0,0,0)
        a[i][j],a[j][i] = c,c.conjugate()
        gen.append(a)
I=diag(1,1,1)
check(total([mul(g,g) for g in gen]),linear(I,4/3))
for x in gen:
    check(total([comm(g,comm(g,x)) for g in gen]),linear(x,3))
for diff in [0,3]:
    p=1-diff/3
    assert p*p==p
assert sum(1-d/3 for d in [0]*3+[3]*8)==3
print('Quadratic colour responses: triplet 4/3, adjoint 3, retained lepton dimension 3.')

def mixing(a,b,c,d):
    def rot(i,j,t,phase=0):
        m=diag(1,1,1)
        m[i][i]=m[j][j]=cos(t)
        m[i][j]=sin(t)*exp(-1j*phase)
        m[j][i]=-m[i][j].conjugate()
        return m
    return mul(rot(1,2,b),mul(rot(0,2,c,d),rot(0,1,a)))

from math import asin
v=mixing(.22704,.04275,.00377,1.139)
u=mixing(*[asin(sqrt(t)) for t in (.3088,.470,.02248)],radians(212))
for T in (v,dagger(u)):
    check(mul(T,dagger(T)),I)
    for neutral,charged in [(2-1j,0),(0,3j),(2+1j,3-4j)]:
        a,b=linear(I,neutral.conjugate()),linear(T,charged)
        c,d=linear(dagger(T),-charged.conjugate()),linear(I,neutral)
        h=[s+t for s,t in zip(a+c,b+d)]
        check(mul(dagger(h),h),linear(diag(*([1]*6)),abs(neutral)**2+abs(charged)**2))
w=sum(abs(v[0][0]*x)**2 for x in u[0])
assert isclose(w,abs(v[0][0])**2,rel_tol=1e-14)
nu=[sqrt(.010**2+d)*1000 for d in (0,7.537e-5,.002511)]
assert [round(x,2) for x in nu] == [10,13.24,51.10]
print('Higgs norm checks passed. Inclusive mixing weight:',w)
print('Illustrative neutrino rest energies, meV:',nu)
