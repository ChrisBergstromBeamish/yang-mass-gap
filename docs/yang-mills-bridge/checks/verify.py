"""Bounded checks for the Yang–Mills bridge. Python 3, standard library only."""
from itertools import product
from math import sqrt, isclose, exp, pi
from cmath import exp as cexp
from fractions import Fraction as F

def rows():
    # Coefficients in units of 1/12, ordered as spin, electric, colour.
    for d in range(10):
        for k in range(-d, d+1, 2):
            for a,b in product(range(7), repeat=2):
                for n in range(-9,10):
                    if (k+a-b)%3 or (n+a-b)%3 or not (a+b+d or n):
                        continue
                    yield (3*d*(d+2),12*n*n,4*(a*a+a*b+b*b+3*a+3*b))

def arithmetic():
    r=list(rows())
    choices=set(r)
    base={(24,0,0),(0,108,0),(0,0,36),(9,12,16)}
    assert base.issubset(choices)
    for a,b,c in choices:
        assert any(a>=x and b>=y and c>=z for x,y,z in base)
    for s,e,g in product([1,2,5,13,101],repeat=3):
        v=lambda t:t[0]*s+t[1]*e+t[2]*g
        mixed=9*s+12*e+16*g
        assert min(map(v,choices))==min(24*s,108*e,36*g,mixed)
        assert min(v(t) for t in choices if t[2])==min(36*g,mixed)
        assert min(v(t) for t in choices if t[2] and not t[1])==36*g
    print('PASS  Return conditions: %d nonconstant rows, 125 squared-scale triples, all three minima.'%len(r))

def examples():
    z=cexp(2j*pi/3)
    A=(1,z,z*z)
    B=tuple(x.conjugate() for x in A)
    tr=lambda a,b:sum(x*y for x,y in zip(a,b))
    assert abs(sum(A)-sum(B))<1e-12 and abs(tr(A,A))<1e-12 and abs(tr(A,B)-3)<1e-12
    for b in (A,B):
        assert isclose(sum(abs(x-y)**2 for x,y in zip(A,b)),2*(3-tr(B,b).real),abs_tol=1e-12)
    print('PASS  Two loops: identical individual traces, joint traces 0 and 3. Route cost identity.')
    for n in (1,10,100,10000):
        k=1/n
        eps=k/(1+k)
        assert eps*eps/(1+eps*eps)<=k*k and sqrt(3+k*k)>=sqrt(3)
        assert (1-k)*k+k*sqrt(3+k*k)<=3*k
    print('PASS  Degenerate pair and soft mixed-packet examples at four scales.')

def comparison():
    # Symmetric positive definite example, Haar replaced by uniform probability on two points.
    # Exact principal eigenvector (2,1), eigenvalue 5 for counting measure.
    K=[[F(9,2),F(1)],[F(1),F(3)]]
    h=[2,1]
    p=[F(4,5),F(1,5)]
    P=[[K[i][j]*h[j]/(5*h[i]) for j in range(2)] for i in range(2)]
    theta=F(2,9)**2
    assert all(sum(row)==1 for row in P)
    ij=list(product(range(2),repeat=2))
    assert all(p[i]*P[i][j]==p[j]*P[j][i] and P[i][j]>=theta*p[j] for i,j in ij)
    for f in product(range(-4,5),repeat=2):
        var=sum(p[i]*p[j]*(f[i]-f[j])**2 for i,j in ij)/2
        q=sum(p[i]*P[i][j]*(f[i]-f[j])**2 for i,j in ij)/2
        assert var==sum(p[i]*f[i]**2 for i in range(2))-sum(p[i]*f[i] for i in range(2))**2
        assert q==sum(p[i]*f[i]*(f[i]-sum(P[i][j]*f[j] for j in range(2))) for i in range(2))
        assert q>=theta*var
    print('PASS  Vacuum transform, variance, one-step comparison: 81 exact two-state checks.')
    print('Scope: arithmetic and examples only. No continuum estimate is inferred.')

if __name__=='__main__':
    arithmetic()
    examples()
    comparison()
