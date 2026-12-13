"""Independent small-matrix checks for the directional fit, using Python 3."""
from decimal import Decimal as D, getcontext
from math import pi, tan, sqrt
getcontext().prec=90
def tr(a): return [list(q) for q in zip(*a)]
def mul(a,b): return [[sum(i*j for i,j in zip(row,col)) for col in tr(b)] for row in a]
def add(a,b,sign=1): return [[x+sign*y for x,y in zip(u,v)] for u,v in zip(a,b)]
def diag(a): return [[D(x) if i==j else D(0) for j in range(3)] for i,x in enumerate(a)]
def sup(a): return max(sum(abs(x) for x in row) for row in a)
def equal(a,b): assert sup(add(a,b,-1))<D('1e-62')
def rot(c,s): return [[c,-s,D(0)],[s,c,D(0)],[D(0),D(0),D(1)]]
def conj(a,u): return mul(mul(tr(u),a),u)
def norm_rows(j2,p):
    return [k for k in range(-j2,j2+1,2) if (k+p-1)%3==0]
for j2,t,expected in [(0,0,[[],[],[],[0]]),(1,1,[[1],[1],[-1],[]]),
                      (3,2,[[1],[1],[-1],[-3,3]])]:
    assert [norm_rows(j2,p) for p in (0,0,2,-2)]==expected
    if j2: assert sqrt((j2/2+.5)*(j2/2+.5))==t
energies=[D(x) for x in ('510998.95069','105658375.5','1776930000')]
C=diag([x*x for x in energies])
V=rot(D('.6'),D('.8')) # a trial real mixing of the first two states
rho=D('1e-5')
for offsets in [('0','7.537e-5','.002511'),('.00240763','.002483','0')]:
    masses2=[D('.0001')+D(x) for x in offsets]
    N=mul(mul(V,diag(masses2)),tr(V))
    W=add(C,N,-1)
    # An exact two-level rotation evaluated to high precision.
    d=W[1][1]-W[0][0]
    tangent=-2*W[0][1]/(d+(d*d+4*W[0][1]**2).sqrt())
    c=1/(1+tangent**2).sqrt()
    U=rot(c,c*tangent)
    equal(mul(tr(U),U),diag([1,1,1]))
    Y=conj(W,U);X=conj(N,U)
    equal(Y,diag([Y[i][i] for i in range(3)]))
    assert min(Y[i][i] for i in range(3))>0 and min(masses2)>rho
    charged_basis=tr(U); neutral_basis=mul(tr(U),V)
    equal(conj(X,neutral_basis),diag(masses2))
    equal(conj(add(X,Y),charged_basis),C)
    equal(mul(tr(charged_basis),neutral_basis),V)
    L=diag([1,1,2])
    K32=add(diag([5*rho]*3),conj(add(X,diag([rho]*3),-1),L))
    # Row-sum check on these examples, not the general norm proof.
    assert sup(add(K32,X,-1))<4*max(masses2)
    assert max(Y[i][i] for i in range(3))/min(Y[i][i] for i in range(3))>12000000
assert 4/energies[0]<D('7.83e-6')
# Previous loop assignments pass the graph rule but fail individual slopes.
times=(.008511365535618007,.041942335395090668,3.091156944402989686)
for E in energies:
    angles=[float(E/energies[0])*u for u in times]
    assert abs(sum(tan(u) for u in angles))<1e-8
    assert min(abs(a/pi-round(a/pi)) for a in angles)>1e-3
    print('Cycles per circuit:',*[round(a/pi,6) for a in angles])
print('Passed both orderings with a trial mixing, spin rows, partner bounds and loop checks.')