"""Reproduce the numerical checks in Spin and the Weak Interaction.
Use Python >= 3.10, no third-party modules. Run with assertions enabled.
All MeV inputs and inclusive rates are taken from the article's cited sources.
"""
import math as m
from random import Random
from itertools import product
if not __debug__: raise RuntimeError("Run without -O to check all identities.")
rng=Random(2381)
def mat(*rows): return tuple(tuple(row) for row in rows)
def tr(A): return sum(A[i][i] for i in range(len(A)))
def scale(k,A): return mat(*([k*x for x in row] for row in A))
def trans(A): return mat(*zip(*A))
def dag(A): return mat(*([x.conjugate() for x in row] for row in trans(A)))
def add(*As): return mat(*([sum(v) for v in zip(*row)] for row in zip(*As)))
def mul(A,*args):
    for B in args:
        A=mat(*([sum(x*y for x,y in zip(row,col)) for col in trans(B)] for row in A))
    return A
def dist(A,B):return max(abs(x) for row in add(A,scale(-1,B)) for x in row)
def norm(A):return tr(mul(dag(A),A)).real
def check(a,b,tol=3e-11): assert abs(a-b)<tol*max(1,abs(b)),(a,b)
def same(A,B): check(dist(A,B),0)
def rand():return complex(rng.uniform(-1,1),rng.uniform(-1,1))
def randmat(n=2):return mat(*([rand() for _ in range(n)] for _ in range(2)))
I=mat((1,0),(0,1))
X=mat((0,1),(1,0))
Y=mat((0,-1j),(1j,0))
Z=mat((1,0),(0,-1))
eps=scale(1j,Y)
basis=[I,scale(1j,X),eps,scale(1j,Z)]
def group():
    q=[rng.gauss(0,1) for _ in range(4)]
    r=m.hypot(*q)
    return add(*(scale(x/r,B) for x,B in zip(q,basis)))
def f(g,C):return m.sqrt(2)*tr(mul(dag(g),C))
# +/- quaternion axes integrate degree <= 2 exactly by the sphere's moments.
# The apparently quartic source norm reduces to degree 2 since g is unitary.
nodes=[scale(s,B) for s,B in product([1,-1],basis)]
for case in range(160):
    C,D=randmat(),randmat()
    h,r=randmat(1),randmat(1)
    S,W,g=group(),group(),group()
    same(mul(dag(g),g),I)
    check(f(mul(dag(S),g,W),C), f(g,mul(S,C,dag(W))))
    same(mul(trans(W),eps,W),eps)
    same(mul(S,C,eps,dag(W)),mul(S,C,trans(W),eps))
    check(sum(f(x,C).conjugate()*f(x,D) for x in nodes)/8,tr(mul(dag(C),D)))
    def source(x):return scale(f(x,C),mul(x,h))
    F=scale(1/8,add(*(source(x) for x in nodes)))
    same(scale(m.sqrt(2),F),mul(C,h))
    total=sum(norm(source(x)) for x in nodes)/8
    check(total,norm(C)*norm(h))
    # Independent shifted quadrature for constant projection and residual.
    shifted=[mul(S,x,W) for x in nodes]
    same(F,scale(1/8,add(*(source(x) for x in shifted))))
    residual=sum(norm(add(source(x),scale(-1,F))) for x in shifted)/8
    check(residual+norm(F),total)
    assert .5-1e-12 <= residual/total <= 1+1e-12
    check(total-norm(mul(C,h)),sum(abs(a*h[1][0].conjugate()-b*h[0][0].conjugate())**2 for a,b in C))
    t=rng.uniform(-2,2)
    boost=mat((m.exp(t/2),0),(0,m.exp(-t/2)))
    A=mul(S,boost)
    invdag=mul(S,mat((m.exp(-t/2),0),(0,m.exp(t/2))))
    same(mul(dag(mul(invdag,r)),mul(A,C,dag(W)),W,h),mul(dag(r),C,h))
for theta in range(91):
    c,s=m.cos(m.radians(theta)),m.sin(m.radians(theta))
    h=mat((c,),(s,)); C=mat((1,0),(0,0))
    F=scale(1/8,add(*(source(x) for x in nodes)))
    check(norm(F),c*c/2)
for angle in range(721):
    b=m.radians(angle)
    U=add(scale(m.cos(b/2),I),scale(-1j*m.sin(b/2),Y))
    chi=mat((1,),(0,))
    for sign in (1,-1):
        port=scale(.5,mul(add(I,scale(sign,U)),chi))
        check(norm(port),(1+sign*m.cos(b/2))/2)
print("160 matrix, overlap and boost cases, 91 alignments and 721 rotations passed.")
# Matrix element of the induced weak raising generator, via internal overlaps.
def E(i,a):return mat(*([int(k==i and j==a) for j in range(2)] for k in range(2)))
raising=E(0,1)
for i,j,a,b in product(range(2),repeat=4):
    initial=mul(E(j,a),trans(raising),eps)
    final=mul(E(i,b),eps)
    check(sum(f(x,final).conjugate()*f(x,initial) for x in nodes)/8,(i==j)*raising[b][a])
# Square the first-order coupled equations for an example time-like momentum.
for mass in [.2,1.7,4.1]:
    momentum=[1.,2.,-3.]
    p=sum(a*a for a in momentum)
    sigmap=add(*(scale(t,A) for t,A in zip(momentum,(X,Y,Z))))
    energy=scale(m.sqrt(mass**2+p),I)
    same(mul(add(energy,sigmap),add(energy,scale(-1,sigmap))),scale(mass**2,I))
print("16 weak ladder matrix elements and three coupled-mode dispersion checks passed.")
# Neutral mass matrix divided by v^2/4. Couplings are test values.
for g1,g2 in [(.35,.65),(.2,.8),(.5,.5)]:
    N=mat((g2*g2,-g2*g1),(-g2*g1,g1*g1))
    photon=mat((g1,),(g2,)); neutral=mat((g2,),(-g1,))
    check(norm(mul(N,photon)),0)
    same(mul(N,neutral),scale(g1*g1+g2*g2,neutral))
# Explicit 4x4 chiral Dirac matrices, metric (+---).
def block(a,b,c,d):
    return mat(*(x+y for x,y in zip(a,b)),*(x+y for x,y in zip(c,d)))
O=scale(0,I); one=block(I,O,O,I)
gamma=[block(O,I,I,O)]+[block(O,P,scale(-1,P),O) for P in (X,Y,Z)]
g5=scale(1j,mul(*gamma))
minus=add(one,scale(-1,g5));plus=add(one,g5)
def slash(p):return add(scale(p[0],gamma[0]),*(scale(-p[i],gamma[i]) for i in (1,2,3)))
mn,mp,me,mm,M=939.56542052,938.27208816,.510998950,105.6583755,139.57039
Q=mn-mp-me
T=((mn-me)**2-mp**2)/(2*mn)
check(T,Q-Q*(Q+2*me)/(2*mn))
print(f"Neutron release {Q:.9f} MeV, electron endpoint {T:.9f} MeV, recoil {(Q-T)*1e6:.3f} eV")
# Check neutron coefficients directly from the hadronic and lepton traces.
def beta(lam,P,cosine):
    E=1.;p=m.sqrt(E*E-me*me);nu=mn-mp-E
    k=(E,0,0,p)
    q=(nu,nu*m.sqrt(1-cosine**2),0,nu*cosine)
    rho=scale(.5,add(I,scale(P,Z)))
    H=[I]+[scale(-lam,U) for U in (X,Y,Z)]
    total=0j
    for i,j in product(range(4),repeat=2):
        lepton=tr(mul(add(slash(k),scale(me,one)),gamma[i],minus,slash(q),gamma[j],minus))
        total+=lepton*tr(mul(H[i],rho,dag(H[j])))
    return total/(8*E*nu*(1+3*lam*lam))
for l in [0,1,-1,1.3,-1.2754]:
    a=(1-l*l)/(1+3*l*l);A=-2*l*(1+l)/(1+3*l*l)
    vel=m.sqrt(1-me*me)
    check(beta(l,0,1),1+a*vel)
    check(beta(l,1,0),1+A*vel)
    check((2*A+1-a)**2,(1-a)*(1+3*a))
print(f"Neutron correlations for lambda={l} give a={a:.8f}, A={A:.8f}.")
# Pion widths. Remove common G_F^2 f_pi^2 |V_ud|^2.
def width(mass):
    p=(M*M-mass*mass)/(2*M);k=(M-p,0,0,p);q=(p,0,0,-p)
    lep=add(slash(k),scale(mass,one))
    trace=tr(mul(lep,minus,slash(q),plus))
    check(trace,4*(M*M-mass*mass))
    spin=tr(mul(lep,scale(M,gamma[0]),minus,slash(q),scale(M,gamma[0]),minus))/2
    check(spin,mass*mass*trace/2,2e-10)
    value=spin.real*p/(8*m.pi*M*M)
    check(value,M*mass**2*(1-(mass/M)**2)**2/(8*m.pi),2e-10)
    return value
R=(me/mm*(M*M-me*me)/(M*M-mm*mm))**2
check(width(me)/width(mm)/R,1,2e-10)
experiment,reference=1.2344,1.2352
k=m.sqrt(experiment/reference)
unc=k/2*m.hypot(.0023/experiment,.0019/experiment,.0001/reference)
print(f"Pion R_tree = {R:.11e}, compared with inclusive R_ref = {reference}e-4 (external).")
print(f"Effective relative amplitude k = {k:.8f} +/- {unc:.8f}.")
print("All numerical checks passed. No radiative corrections are computed here.")
