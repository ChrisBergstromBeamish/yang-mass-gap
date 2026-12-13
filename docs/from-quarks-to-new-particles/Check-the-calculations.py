"""Numerical cross-checks for Section 5, using Python 3.10+ without dependencies."""
from math import sqrt,exp,pi,isclose,cos,sin
from itertools import product,permutations
from collections import Counter
import sys
if not __debug__:raise RuntimeError('Please run with assertions enabled.')
def near(a,b,tol=1e-8):
    assert isclose(a,b,rel_tol=tol,abs_tol=tol),(a,b)
def dot(a,b):return sum(x*y for x,y in zip(a,b))
# 5.1. Colour singlets by iterated SU(3) tensoring. Dynkin labels (p,q).
def multiplicities(factors):
    c=Counter({(0,0):1})
    for rep in factors:
        nxt=Counter()
        for (p,q),mult in c.items():
            for (a,b) in ([(p+1,q),(p-1,q+1),(p,q-1)] if rep=='q'
                          else [(p,q+1),(p+1,q-1),(p-1,q)]):
                if min(a,b)>=0:nxt[a,b]+=mult
        c=nxt
    assert sum((a+1)*(b+1)*(a+b+2)//2*n for (a,b),n in c.items())==3**len(factors)
    return c
for f,m in [('qq',0),('qa',1),('qqq',1),('qqaa',2),('qqqqa',3)]:
    assert multiplicities(f)[0,0]==m
sym=[1/sqrt(3)]*3
mixed=[x/sqrt(6) for x in (2,-1,-1)]
near(dot(sym,sym),1);near(dot(mixed,mixed),1);near(dot(sym,mixed),0)
near(sum(mixed),0)
assert len(set(permutations(sym)))==1 and len(set(permutations(mixed)))==3
print('5.1   Colour multiplicities, spin normalization and exchange passed.')
# 5.2. Transpositions implement 2 s_i dot s_j + 1/2 for spin half.
def spin(v,i,j):
    w=v[:];w[i],w[j]=w[j],w[i]
    return dot(v,w)/2-.25
for v,S in [(sym,1.5),(mixed,.5)]:
    near(sum(spin(v,i,j) for i,j in [(0,1),(1,2),(0,2)]),(S*(S+1)-3*.75)/2)
near(spin(mixed,1,2),.25)
# Components ordered as up-up-down, up-down-up, down-up-up.
def amp(x,n):
    return 2*pi**(-.25)*exp(-x*x/2)*[1,sqrt(1.5)*(1-2*x*x/3),sqrt(2/3)*x][n]
for n in range(3):
    near(sum((amp(i/1000,n)*i/1000)**2/1000 for i in range(9501)),1)
near(amp(sqrt(1.5),1),0);near(amp(0,2),0)
near(3096.900-2984.09,112.810)
print('5.2   Spin correlations and all three radial profiles passed.')

# 5.3. The event is synthetic. Four-vectors are in MeV with c=1.
def invariant(*vectors):
    E,x,y,z=map(sum,zip(*vectors))
    return sqrt(E*E-x*x-y*y-z*z)
J,X=3096.900,3510.67
mu=105.6583755
k=(X*X-J*J)/(2*X)
p=sqrt(J*J/4-mu*mu)
particles=[((X-k)/2,sign*p,k/2,0) for sign in [-1,1]]
photon=(k,0,-k,0)
near(invariant(*particles),J);near(invariant(*particles,photon),X)
for m in particles:near(invariant(m),mu)
near(X-J-k,24.384,.00005)
for phi,centre in [(-pi/2,2.7225),(pi/2,.1225)]:
    b=.65*complex(cos(phi),sin(phi))
    near(abs(b+1/(1j))**2,centre)
print('5.3   Dimuon and parent masses, photon recoil and interference passed.')


# 5.4. Remove the centre of mass. Compare the Jacobi variance with the closed form.
def contact(a,b,K=1):
    mu_x=a/2
    mu_y=2*a*b/(2*a+b)
    wx=sqrt(3*K/a)
    wy=sqrt(2*K/mu_y)
    v=1/(8*mu_x*wx)+1/(2*mu_y*wy)
    near(v,(1/sqrt(3*a)+sqrt((2*a+b)/(a*b)))/(4*sqrt(K)))
    return (2*pi*v)**-1.5
def R(t):return ((t/sqrt(3)+sqrt(t*t+2))/(1/sqrt(3)+sqrt(2*t*t+1)))**1.5
limit=((1+1/sqrt(3))/sqrt(2))**1.5
last=0
for i in range(901):
    r=10**(i/180)
    ratio=R(sqrt(r))
    for K in [.03,1,17]:near(contact(r,1,K)/contact(1,r,K),ratio)
    assert last<=ratio<limit
    last=ratio
observed=(1531.80-1314.86)/(1382.83-1189.37)
lo,hi=1,1000
for _ in range(80):
    r=(lo+hi)/2
    if R(sqrt(r))<observed:lo=r
    else:hi=r
near(r,124.524115586)
# Triply light isospin limit. A universal additive constant cancels.
N,D=938.27208943,1232.
avg=(N+D)/2
delta=(1189.37+2*1382.83)/3-D/3-2*avg/3
d=(1-sqrt((1+2/r)/3))/2
a_max=delta/(r-1-3*d)
assert a_max<1.6 and 3*a_max<5
print(f'5.4   Contact ratio {observed:.6f}, fitted mass ratio {r:.3f}, RMS speed requires a < {a_max:.4f} MeV.')
print(f'      Common-offset cancellation leaves {delta:.3f} MeV. The slow-motion, small-splitting assumptions conflict.')


# Direct off-diagonal integral with a Gaussian range. For X a 3-vector
# in oscillator units, the first radial excitation contributes (3-X²-Y²)/sqrt(3).
def radial_mean(lam):
    u=[i/400 for i in range(2401)]
    w=[q*q*exp(-q*q*(1+lam)) for q in u]
    return sum(q*q*w0 for q,w0 in zip(u,w))/sum(w)
near(radial_mean(0),1.5)
for f in [.05,.2,.45]:
    near((3-radial_mean(1/f)-radial_mean(0))/sqrt(3),sqrt(3)/2/(1+f))
mix=abs(D-N)*sqrt(3)/4
assert mix>127 and 2*a_max<3
print(f'      Point contact ground-to-radial amplitude {mix:.2f} MeV, unperturbed spacing below {2*a_max:.3f} MeV.')


# Smearing bound on the matrix element. Approximate uncertainties independent.
frac=(observed**(2/3)-1)/(limit**(2/3)-1)
assert frac*mix>87
near((2518.41-2453.97+70.7)/2,67.57)
near(2645.17-2578.3,66.87)
# 5.5. Matched isospin sample; ccu baseline is specific to this analysis.
for bias,target in [(-1.30,-3.07),(0,-1.77),(1.90,.13)]:
    near(3619.97+bias-3621.74,target)
print('5.5   Lifetime-dependent isospin comparison passed.')


# Charm-meson input splittings and the two spin-weighted averages.
du,ds=1864.84,1968.35
hu,hs=142.014,143.8
ccu,ccs=3621.55,3725.9
spin_average=ds-du+.75*(hs-hu)
def light_shift(shift):
    return spin_average-(2/3)*((.75*hs+shift)-(.75*hu+shift))
for shift in (0.,-20.,20.):
    near(light_shift(shift),103.9565)
near(ccs-ccu-light_shift(0),.3935)
near(sqrt(.04**2+.07**2+(.03**2+.4**2)/16),.129,.001)
print('      Ground-state shift %.4f MeV. A common spin-gap change cancels.'%light_shift(0))


# 5.6. Two singlet contractions exactly as vectors in the 3^4 colour basis.
A,B=[],[]
for i,j,k,l in product(range(3),repeat=4):
    A.append(int(i==k and j==l)/3)
    B.append(int(i==l and j==k)/3)
near(dot(A,A),1);near(dot(B,B),1);near(dot(A,B),1/3)
O=[(3*b-a)/sqrt(8) for a,b in zip(A,B)]
near(dot(A,O),0);near(dot(O,O),1)
for deg,phase in product(range(0,91,3),[0,30,90,150,180]):
    t=deg*pi/180
    h=complex(cos(phase*pi/180),sin(phase*pi/180))
    wave=[a*cos(t)+h*o*sin(t) for a,o in zip(A,O)]
    near(sum(abs(x)**2 for x in wave),1)
    near(abs(dot(A,wave))**2,cos(t)**2)
    near(abs(dot(B,wave))**2,abs(cos(t)+sqrt(8)*h*sin(t))**2/9)
print('5.6   Colour contractions, recoupling, normalization and phases passed.')


# Five slots, four quarks and one anti-colour. Check alternating relation on all 243 entries.
def epsilon(col):
    if len(set(col))<3:return 0
    return (-1)**sum(a>b for i,a in enumerate(col) for b in col[i+1:])
for w in product(range(3),repeat=5):
    a=list(w[:4])
    assert sum((-1)**k*(a[k]==w[4])*epsilon(a[:k]+a[k+1:]) for k in range(4))==0
near(145.4257-139.57039-.359,5.49631)
near(4311.9-2452.65-1864.84,-5.59)
near(197.33/sqrt(2*967*.359),7.49,.001)
print('      All five-constituent colour identities and threshold checks passed.')


# 5.7. The angular separation has no mass units. A separate hypothesis adds a pair.
def produced(E,M):
    if E<=2*M:return 0
    beta=sqrt(1-4*M*M/(E*E))
    return 3*((1/3)**2+(2/3)**2)*beta*(1+2*M*M/(E*E))
near(produced(20,10),0);near(produced(25,10),1.32);near(produced(1e6,10),5/3)
near(produced(25,10)*.2,.264);near(produced(25,10)*.8,1.056)
print('5.7   Dirac photon-only benchmark in the extended theory passed.')


# 5.8. Conditional search targets. Vary common and differential shifts separately.
def recoil(M,D):
    return D*(2*M+D)/(2*(M+D))
for h,eps in product([-35,0,20],[-7,0,7]):
    d1,d2=.75*hu+h-eps/2,.75*hs+h+eps/2
    near(d2-d1,1.3395+eps)
    near(spin_average-2*(d2-d1)/3,103.9565-2*eps/3)
    for mass,gap in [(ccu,d1),(ccs,d2)]:
        k=recoil(mass,gap)
        near(k+sqrt(mass*mass+k*k),mass+gap)
        assert k<gap<134.977
near(ccu+.75*hu,3728.0605);near(ccs+.75*hs,3833.75)
near(recoil(ccu,.75*hu),104.989,.00001)
near(recoil(ccs,.75*hs),106.333,.00001)
print('5.8   Conditional masses and photon recoil in both channels passed.')
print('All checks passed. These are mathematical checks, not experimental validation.')

