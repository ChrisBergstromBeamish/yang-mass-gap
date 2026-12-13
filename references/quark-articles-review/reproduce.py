"""Reproduce selected finite calculations in articles 2.5 and 2.6. Python 3.10+."""
from math import pi,sin,cos,sinh,sqrt,cosh
from cmath import exp
from itertools import product, permutations
from random import Random
if not __debug__: raise RuntimeError("Run with assertions enabled.")
def close(x,y,tol=1e-10):
    assert abs(x-y)<tol*max(1,abs(y)), (x,y)
def M(n,f):return [[f(i,j) for j in range(n)] for i in range(n)]
def I(n):return M(n,lambda i,j:int(i==j))
def E(n,a,b):return M(n,lambda i,j:int(i==a and j==b))
def scale(t,A):return M(len(A),lambda i,j:t*A[i][j])
def add(*L):return M(len(L[0]),lambda i,j:sum(X[i][j] for X in L))
def dagger(A):return M(len(A),lambda i,j:A[j][i].conjugate())
def trace(A):return sum(A[i][i] for i in range(len(A)))
def mul(A,B):
    return M(len(A),lambda i,j:sum(A[i][k]*B[k][j] for k in range(len(A))))
def kron(A,B):
    n=len(B)
    return M(len(A)*n,lambda i,j:A[i//n][j//n]*B[i%n][j%n])
def same(A,B):
    for i,j in product(range(len(A)),repeat=2):close(A[i][j],B[i][j])
def comm(A,B):return add(mul(A,B),scale(-1,mul(B,A)))
def cross(i,j,k):return (j-i)*(k-i)*(k-j)/2
s=[[[0,1],[1,0]],[[0,-1j],[1j,0]],[[1,0],[0,-1]]]
for i,j in product(range(3),repeat=2):
    same(mul(s[i],s[j]),add(scale(int(i==j),I(2)),*(scale(1j*cross(i,j,k),s[k]) for k in range(3))))
same(add(*(mul(a,a) for a in s)),scale(3,I(2)))
alpha=[kron(a,s[0]) for a in s]
beta=kron(I(2),s[2])
for px,py,pz,m in ((1,3,-2,1),(.1,-.2,.9,2),(0,0,0,.4)):
    p=[px,py,pz]
    H=add(scale(m,beta),*(scale(a,b) for a,b in zip(p,alpha)))
    same(mul(H,H),scale(sum(a*a for a in p)+m*m,I(4)))
print("Spin products, total spin square and free Dirac dispersion passed.")
T=[]
for i,j in [(0,1),(0,2),(1,2)]:
    A=E(3,i,j);B=E(3,j,i)
    T.extend([scale(.5,add(A,B)),scale(-.5j,add(A,scale(-1,B)))])
T.insert(2,scale(.5,add(E(3,0,0),scale(-1,E(3,1,1)))))
T.append(scale(1/sqrt(12),add(I(3),scale(-3,E(3,2,2)))))
for i,j in product(range(8),repeat=2):
    close(trace(mul(T[i],T[j])),.5*(i==j))
    C=comm(T[i],T[j])
    f=[-2j*trace(mul(C,A)) for A in T]
    for x in f:close(x.imag,0)
    same(C,add(*(scale(1j*b,A) for b,A in zip(f,T))))
same(add(*(mul(a,a) for a in T)),scale(4/3,I(3)))
# Constant noncommuting spatial colour potentials check the sign and
# tensor order in the combined Pauli identity. hbar=c=1.
P=[add(T[j],scale(.37*(j+1),I(3))) for j in range(3)]
B=[scale(-1j,comm(P[(j+1)%3],P[(j+2)%3])) for j in range(3)]
D=add(*(kron(s[j],P[j]) for j in range(3)))
same(mul(D,D),add(kron(I(2),add(*(mul(v,v) for v in P))),
                  *(scale(-1,kron(s[j],B[j])) for j in range(3))))
print('Noncommuting momentum test of the spin-colour Pauli identity passed.')
indices=list(product(range(3),repeat=3))
def sign(t):return cross(*t)
for A in T:
    same(comm(A,scale(1/sqrt(3),I(3))),scale(0,I(3)))
    for idx in indices:
        total=sum(A[idx[k]][j]*sign(idx[:k]+(j,)+idx[k+1:])
                  for k in range(3) for j in range(3))
        close(total,0)
print("64 colour commutators, Casimir and both singlet tests passed.")
# A single magnetic insertion on the quark of a normalised q qbar colour
# singlet. The spin is initially up. The antiquark is a spectator.
def norm2(A):return trace(mul(dagger(A),A)).real
singlet=scale(1/sqrt(3),I(3))
for i,A in enumerate(T):
    for b,c in [(2/3,1),(-1/3,1),(0,1),(2,0),(3,-2)]:
        K=kron(s[0],add(scale(b,I(3)),scale(c,A)))
        # The vector index runs over spin x quark colour x antiquark colour.
        state=[singlet[a][d] if z==0 else 0 for z,a,d in product(range(2),range(3),range(3))]
        output=[sum(x*y for x,y in zip(row,state)) for row in kron(K,I(3))]
        close(sum(abs(x)**2 for x in output[:9]),0)
        flip=M(3,lambda a,d:output[9+3*a+d])
        amp=trace(mul(dagger(singlet),flip))
        residual=add(flip,scale(-amp,singlet))
        close(amp,b)
        close(norm2(residual),c*c/6)
        close(norm2(flip),b*b+c*c/6)
        if i==2 and c==1 and b!=0:
            close(norm2(flip),11/18 if b>0 else 5/18)
print("40 magnetic insertions passed. At c=1 the discarded squared norm is 1/6.")
# Check the inverse of the joint mode expansion on one non-factorised array.
# The eight signed quaternion axes exactly integrate spin second moments.
rng=Random(512)
L=[M(2,lambda i,j:complex(rng.random(),rng.random())) for a in range(3)]
eps=scale(1j,s[1])
nodes=[scale(a,u) for a in (-1,1) for u in [I(2)]+[scale(1j,b) for b in s]]
zeta=exp(2j*pi/3)
g=M(3,lambda i,j:zeta**(i*j)/sqrt(3))
# det of this Fourier matrix is -i. Correct it by a phase on its first row.
g[0]=[1j*z for z in g[0]]
close(sum(sign(t)*g[0][t[0]]*g[1][t[1]]*g[2][t[2]] for t in indices),1)
def f(u,C):return sqrt(2)*trace(mul(dagger(u),mul(C,eps)))
out=[scale(0,I(2)) for _ in L];norm=0
for u in nodes:
    phase=exp(.729j)
    v=[phase*sum(f(u,L[a])*g[i][a] for a in range(3)) for i in range(3)]
    norm+=sum(abs(z)**2 for z in v)/8
    for b in range(3):
        fb=sum(g[i][b].conjugate()*v[i] for i in range(3))/phase
        out[b]=add(out[b],scale(sqrt(2)*fb/8,mul(u,dagger(eps))))
for b in range(3):same(out[b],L[b])
close(norm,sum(trace(mul(dagger(C),C)) for C in L))
print("Joint map at fixed winding and one colour frame recovered 12 complex coefficients.")
for j in range(-30,31):
    y=1+2*j
    up,down=(y+3)//2,(y-3)//2
    assert up-down==3 and (3*y-3==0)==(j==0)
    if j==0:assert (up,down,2*up+down,up+2*down)==(2,-1,3,0)
for n in range(3,104,2):
    u,d=(n+1)/(2*n),(1-n)/(2*n)
    close((n+1)*u/2+(n-1)*d/2,1)
    close((n-1)*u/2+(n+1)*d/2,0)
C=lambda j,k: 2 if j==k else -1
assert sum(C(j,k)**2 for j,k in product(range(3),repeat=2))==18
for j in range(3):assert sum(C(j,k) for k in range(3))==0
for p in permutations(range(3)):
    for j,k in product(range(3),repeat=2):assert C(p[j],p[k])==C(j,k)
print("Charge selection, odd-colour comparison and spin-flavour tests passed.")
# Independent boundary matching via the transfer matrix in (psi,L psi').
def probability(u,t):
    w=u*u-t*t
    if abs(w)<1e-12:c,b=1,1
    elif w>0:c,b=cos(sqrt(w)),sin(sqrt(w))/sqrt(w)
    else:c,b=cosh(sqrt(-w)),sinh(sqrt(-w))/sqrt(-w)
    # Solve A(1+r, i u(1-r)) = (z, i u z) for the reflection r.
    plus=c+1j*u*b;minus=c-1j*u*b
    r=(w*b-1j*u*c+1j*u*plus)/(-w*b-1j*u*c-1j*u*minus)
    z=plus+r*minus
    close(abs(r)**2+abs(z)**2,1)
    close(abs(z)**2,1/(1+t**4*b*b/(4*u*u)))
    return abs(z)**2
for n in range(1,101):
    for t in [0,pi/4,pi/2,pi]:probability(n*pi/100,t)
close(probability(pi/2,pi/2),1/(1+pi*pi/16))
print("400 scattering checks passed. Threshold transmission = %.9f"%probability(pi/2,pi/2))

# Compare two independent sets of premises using the same charge offset k.
# Triplet orientation. Work with the left rates for the colour–electric circuit.
def returns(spin_row,n):
    return (spin_row+1)%3==0 and (n+1)%3==0
def cost(d,u):
    assert u-d==3 and (d+1)%3==0
    return sum(((n+h)//3)**2 for n in (d,u) for h in (1,1,-2))
for k in range(-30,31):
    q=1+2*k
    u,d=(q+3)//2,(q-3)//2
    weak=3*q-3
    cubic=6*q**3-3*(q+3)**3-3*(q-3)**3+2*(-3)**3-(-6)**3
    assert weak==6*k and cubic==-54*weak
    assert (2*u+d,u+2*d)==(3*(1+k),3*k)
    for spin_row in (-1,1):
        ok=returns(spin_row,d) and returns(spin_row,u)
        assert ok==(spin_row==-1 and k%3==0)
    if k%3==0:
        r=k//3
        H=cost(d,u)
        assert H==6*r*r+2*r+3 and H>=3
        assert (H==3)==(weak==0)
assert [cost(-1+k,2+k) for k in (-3,0,3)]==[7,3,11]
print("61 charge offsets passed. Triplet pair costs at k=-3,0,3 are 7,3,11.")

# Compare an unrestricted shift with a weak ladder on a selected pair.
# Check the two internal return phases on all 12 scalar basis functions of
# one fixed copy (2 spins x 3 colours x 2 charges), at one generic point in G.
# The common right spin row is -1 and the physical components transform on the left.
v=scale(1/sqrt(2),add(I(2),scale(1j,s[0])))
h1=add(scale(zeta,E(2,0,0)),scale(zeta**-1,E(2,1,1)))
centre=scale(zeta,I(3))
def scalar(S,U,angle,n,spin,colour):
    return sqrt(6)*exp(-1j*n*angle)*dagger(S)[1][spin]*dagger(U)[0][colour]
for n in (-1,2):
    for spin,colour in product(range(2),range(3)):
        f0=scalar(v,g,.729,n,spin,colour)
        assert abs(f0)>0
        close(scalar(mul(v,h1),mul(g,centre),.729,n,spin,colour),f0)
        close(scalar(v,mul(g,centre),.729+2*pi/3,n,spin,colour),f0)
        close(scalar(v,g,.729,n+3,spin,colour),exp(-3j*.729)*f0)
ladder=E(2,0,1)
weight=add(scale(2,E(2,0,0)),scale(-1,E(2,1,1)))
same(mul(ladder,ladder),scale(0,I(2)))
same(comm(weight,ladder),scale(3,ladder))
same(comm(ladder,dagger(ladder)),s[2])
assert returns(-1,-1+2*3)
print("Selected weak ladder stops at n=2. The unrestricted second shift closes at n=5.")
