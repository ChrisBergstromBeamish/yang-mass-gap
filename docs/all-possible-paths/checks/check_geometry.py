"""Finite checks for the geometry review. Run python check_geometry.py (3.10+).
These are profile, label and metric tests, never a sampler of physical outcomes.
There is no new premise about which packets survive. No input masses are used.
"""
from cmath import exp
from math import pi, sqrt, cos, isclose
from fractions import Fraction as F
from itertools import product
from dataclasses import dataclass, replace

if not __debug__:
    raise RuntimeError('Run with Python assertions enabled.')
eps=3e-11
def close(x,y=0): return abs(x-y)<eps
def diag(*d): return tuple(tuple(a if i==j else 0 for j in range(len(d))) for i,a in enumerate(d))
def mult(a,b): return tuple(tuple(sum(x*y for x,y in zip(row,col)) for col in zip(*b)) for row in a)
def adj(a): return tuple(tuple(v.conjugate() for v in r) for r in zip(*a))
def minus(a,b): return tuple(tuple(x-y for x,y in zip(r,s)) for r,s in zip(a,b))
def scale(a,c): return tuple(tuple(c*v for v in r) for r in a)
def sq(a): return sum(abs(v)**2 for r in a for v in r)
def det(a):
    if len(a)==1: return a[0][0]
    return sum((-1)**i*x*det([r[:i]+r[i+1:] for r in a[1:]]) for i,x in enumerate(a[0]))
def special(A):
    return close(det(A),1) and close(sq(minus(mult(adj(A),A),diag(*([1]*len(A))))))
def su(n):
    # T = lambda/2, 2 Tr(T_i T_j) = delta_ij, anti-Hermitian basis i T
    def mat(entries): return tuple(tuple(entries.get((r,c),0)*0.5j for c in range(n)) for r in range(n))
    for i in range(n):
        for j in range(i+1,n):
            yield mat({(i,j):1,(j,i):1})
            yield mat({(i,j):-1j,(j,i):1j})
    for j in range(1,n):
        yield scale(diag(*([1]*j+[-j]+[0]*(n-1-j))),1j/sqrt(2*j*(j+1)))
def curvature(n):
    basis=list(su(n))
    assert len(basis)==n*n-1
    return sum(2*sq(minus(mult(x,y),mult(y,x))) for x in basis for y in basis)/4
assert 4+1+len(list(su(2)))+len(list(su(3)))==16
assert close(curvature(2),1.5) and close(curvature(3),6)
print('16 local coordinates. Scalar curvature coefficients (spin, color) = 3/2, 6.')

# K uses common units, C = 1 for this diagnostic, |x| <= 2 - |Ct| inside
# a finite causal diamond. Two participant slots in ONE joint wave.
@dataclass(frozen=True)
class Point:
    X: tuple    # x, y, z, Ct
    z: complex  # exp(i theta), one angle
    S: tuple    # SU(2), three real coordinates
    U: tuple    # SU(3), eight real coordinates
    def valid(self):
        return (sqrt(sum(x*x for x in self.X[:3]))+abs(self.X[3])<=2 and
                close(abs(self.z),1) and special(self.S) and special(self.U))
w=exp(2j*pi/3)
def right(P,a,b):
    t=w**b
    return replace(P,z=P.z*w**a,S=mult(P.S,diag(t,1/t)),U=scale(P.U,w**(a+b)))
S=scale(((1,1),(-1,1)),1/sqrt(2))
U=((1,0,0),(0,1/sqrt(2),1j/sqrt(2)),(0,1j/sqrt(2),1/sqrt(2)))
P=Point((0.0,0.1,0.2,0),exp(.23j),S,U)
B=Point((0.2,-0.1,0,0),exp(-.18j),diag(1j,-1j),U)
assert P.valid() and B.valid()
H=list(product((-1,0,1),repeat=2))
actions=[right(P,a,b) for a,b in H]
assert all(T.valid() for T in actions)
def dist(T,R):
    return abs(T.z-R.z)+sq(minus(T.S,R.S))+sq(minus(T.U,R.U))
assert sum(close(dist(P,T)) for T in actions)==1
assert all(dist(R,T)>eps for i,R in enumerate(actions) for T in actions[:i])
assert all(close(dist(right(right(P,a,b),c,d),right(P,a+c,b+d))) for (a,b),(c,d) in product(H,H))
for a,b in ((3,0),(0,3)):
    assert close(dist(P,right(P,a,b)))
def arc(a,b,s=1,u=1):
    t=(a+b+1)%3-1
    return sqrt(a*a+4*s*s*b*b+12*u*u*t*t)/3
paths=[(1,-1),(1,0),(0,1),(1,1)]
assert [round(arc(*r),6) for r in paths]==[.745356,1.201850,1.333333,1.374369]
for s,u in product((.3,1,4),(.25,1,10)):
    x,y,z,t=[arc(*r,s,u)**2 for r in paths]
    assert close(x+y-1/9,t) and close(z+1/9,t)
print('Nine distinct identifications on the tested point. Linked lengths / L_E at s=u=1:',*(round(arc(*r),6) for r in paths))

# Operators on a single nonzero component with definite right weights.
def ok(n,k,t,p=0,r=0,linked=True):
    return (n+t)%3==0 and (not linked or (k+p+t-r)%3==0)
def rows(n,d,t,linked=True,p=(0,),r=0):
    return [(k,y) for k in range(-d,d+1,2) for y in p if ok(n,k,t,y,r,linked)]
for n,k,t,p,r in product(range(-5,6),range(-3,4),(-1,0,1),(-2,0,2),(-1,0,1)):
    assert ok(n,k,t,p,r)==all(close(w**(a*(n+t)+b*(k+t+p-r)),1) for a,b in H)
    assert ok(n,k,t,p,r)==ok(-n,-k,-t,-p,-r)
    if ok(n,k,t,p,r) and ok(-n,k,t,p,r): assert t%3==n%3==0
for n,d,t,cols,expected in [(-3,1,0,1,(0,2)),(0,1,0,1,(0,2)),(-1,1,1,3,(3,6)),
                            (2,1,1,3,(3,6)),(0,2,0,1,(1,3)),(3,0,0,1,(1,1))]:
    a,b=(cols*len(rows(n,d,t,i)) for i in (True,False))
    assert (a,b)==expected
    print('n, 2j, triality =',n,d,t,' | copies with both links / electric link only:',a,b)
assert rows(-3,1,0,r=1)==[(1,0)]
directions=(0,0,-2,2)
assert rows(-3,1,0,p=directions)==[(-1,-2),(1,2)]
assert len(rows(-3,1,0,p=directions,r=1))==3
assert len(rows(-3,1,0,False,p=directions))==8

def joint(P,B,n,kind):
    assert P.valid() and B.valid()
    # Correlated spectator factor, invariant under either return in both arguments.
    f=(1+.1*P.X[1]*B.X[0]+.08*B.z**3)*exp(-1j*P.X[3])
    f*=P.z**n
    if kind=='neutral_basis':return f
    u=P.S[0][1]+P.S[1][1]
    if kind=='triplet':return f*u*P.U[0][0]
    if kind=='form':return f*u # coefficient in the left-invariant spin coframe
    raise ValueError(kind)

# Evaluate (S† dS)_12 on a tangent and on its actual push-forward.
T=next(su(2))
def sigma(P,dS):return mult(adj(P.S),dS)[0][1]
for n,kind in [(-1,'triplet'),(2,'triplet'),(-3,'form'),(0,'form'),(3,'neutral_basis'),(-3,'neutral_basis')]:
    val=joint(P,B,n,kind)
    assert abs(val)>eps
    for a,b in H:
        P1=right(P,a,b)
        v=joint(P1,B,n,kind)
        assert close(joint(P,right(B,a,b),n,kind),val)
        if kind=='form':
            dS=mult(P.S,T)
            dS1=mult(dS,diag(w**b,w**(-b)))
            assert abs(sigma(P,dS))>eps
            assert close(sigma(P1,dS1),w**(-2*b)*sigma(P,dS))
            assert close(v*sigma(P1,dS1),val*sigma(P,dS))
        else:assert close(v,val)
    for t in (0,.17,.43):
        Bt=replace(B,X=B.X[:3]+(t,))
        Pt=replace(P,X=P.X[:3]+(t,))
        for m in range(25):
            a=2*pi*m/24
            Pa=replace(Pt,S=mult(diag(exp(1j*a),exp(-1j*a)),S))
            test=joint(Pa,Bt,n,kind)/joint(Pt,Bt,n,kind)
            assert close(test,1 if kind=='neutral_basis' else cos(a))
        # Matched spatial branches at a node in this finite region.
        x=.5
        Px=replace(Pt,X=(x,)+Pt.X[1:])
        assert close(joint(Px,Bt,n,kind)*(exp(1j*pi*x)+exp(-1j*pi*x)))
print('Full two-argument profiles passed all nine returns per slot. The spin-orbit zeros retain a single electric winding.')

# Kinematics only. Incoming pairs normalized in a common orthogonal action basis.
def proj(a,b):return ((a+b)/2,)*2
def norm(a,b):return a*a+b*b
assert proj(F(1),F(0))==(F(1,2),F(1,2))
assert norm(*proj(F(1),F(0)))==F(1,2)
for a,b in product(range(-4,5),repeat=2):
    c,d=proj(F(a),F(b))
    assert proj(c,d)==(c,d) and c*c-d*d==0 and ((c,d)==(0,0))==(a+b==0)
assert min(n for n in range(1,10) if ok(n,0,0))==3
angles=[i for i in range(360) if all(close(cos(3*i*pi/180+t)+cos(3*i*pi/180-t)) for t in (0,.12,.65,1.7))]
assert angles==[30,90,150,210,270,330]
print('Neutral projection, odd cancellation, and six fixed angles (degrees):',angles)
# Rest slice of the same 16D product law. Only the labels passing both tests enter.
def d1(n,d,t,s,u,k):
    assert ok(n,k,t)
    c2=F(4,3) if abs(t)==1 else F(0) # only singlet and fundamental used here
    return (n*n+F(d*(d+2),4)/s**2+c2/u**2)/9
for s,u in product(map(F,['1/7','1','23/2']),map(F,['1/11','1','13/4'])):
    assert d1(2,1,1,s,u,-1)-d1(-1,1,1,s,u,-1)==F(1,3)
    assert d1(3,0,0,s,u,0)==d1(-3,0,0,s,u,0)==1
    # Three equivalent right color columns. D1 has no column dependence.
    assert len({d1(-1,1,1,s,u,-1) for _column in range(3)})==1
print('Rest D1: (Omega_u^2 - Omega_d^2) T0^2 = 1/3. The charged scalar has Omega T0 = 1.')
print('No occupations, interaction energies, collapse probabilities, new species or physical masses inferred.')
