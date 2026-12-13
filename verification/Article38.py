"""Independent numerical exercises for The Geometry of i. Python 3 standard library.
Run python geometry_checks.py without -O to keep assertions enabled.
All variables are in consistent units. Calculations test the stated models.
"""
from math import sin, cos, atan, pi, sqrt, isclose, hypot
from cmath import exp
def agree(x,y,eps=1e-10):
    assert abs(x-y)<eps*max(1,abs(x),abs(y)),(x,y)

# Article 2. Reconstruct a tuning fork trajectory from two initial readings.
omega=100*pi
def fork(t):
    return 3*cos(omega*t)+4*sin(omega*t)
for j,q in enumerate((3,4,-3,-4,3)):
    agree(fork(j*.005),q)
print("First maximum (ms)",1000*atan(4/3)/omega)
agree(fork(atan(4/3)/omega),5)

# Article 3. Evaluate the loop integral numerically around a sampled ellipse.
# The linear segment uses the mean of the two momenta times the displacement.
M=2; w=3; A=1.7; N=40000
def point(j):
    t=2*pi*j/N
    return A*cos(t),-M*w*A*sin(t)
q,p=point(0); I=0
for j in range(1,N+1):
    q1,p1=point(j)
    I+=(p+p1)*(q1-q)/2
    q,p=q1,p1
I/=2*pi
E=M*w*w*A*A/2
agree(I,E/w,1e-8)
print("Action from ellipse, E/omega",I,E/w)
shares=[1,1/2]
probs=[v/sum(shares) for v in shares]
bright=[abs((sqrt(probs[0])+sqrt(probs[1])*exp(1j*t))/sqrt(2))**2 for t in (0,pi)]
agree(sum(bright),1)
print("Counts over 300 trials, bright probabilities", [300*p for p in probs],bright)

# Article 4. Generate plane wave amplitudes directly, then integrate density.
eta=.20
R=(hypot(1,2*eta)-1)/(hypot(1,eta)-1)
agree(R,3.88979,2e-6)
for t in (0,.25,.5,1.0,1.5):
    norm=0
    for j in range(512):
        z=1/sqrt(2)+cos(4*pi*j/512)*exp(-2j*pi*R*t)
        norm+=abs(z)**2/512
    agree(norm,1)
print("Second beat / first beat", R)

# Articles 5 and 6. Check rotating components at every phase of each ellipse.
for M,w,A,B,E,L in [(1,1,3,-1,5,-3),(2,3,2,1,45,12)]:
    for j in range(513):
        t=2*pi*j/512
        x,y=A*cos(t),B*sin(t)
        u,v=-w*A*sin(t),w*B*cos(t)
        agree(M/2*(u*u+v*v+w*w*(x*x+y*y)),E)
        agree(M*(x*v-y*u),L)
        z1,z2=sqrt(M*w/2)*(x+1j*u/w),sqrt(M*w/2)*(y+1j*v/w)
        plus,minus=abs(z1-1j*z2)**2/2,abs(z1+1j*z2)**2/2
        agree(w*(plus+minus),E)
        agree(plus-minus,L)
        agree(E-w*L,M/2*((u+w*y)**2+(v-w*x)**2))
    print("Energy, signed rotation, branch energies",E,L,w*plus,w*minus)

# Article 7. Average over the hidden orientation of preselected perpendicular pairs.
def preselected(d):
    N=720
    a=2/3
    return sum((1-a*cos(2*pi*j/N))*(1+a*cos(2*pi*j/N-2*d)) for j in range(N))/N
for f,R in [(0,13/5),(.5,2),(1,11/7)]:
    def counts(d):
        return (1-f)*(1-(2/3)**2*cos(2*d))+f*preselected(d)
    ratio=counts(pi/2)/counts(0)
    agree(ratio,R)
    print("Preselected fraction and ideal ratio",f,ratio)
# Keep the two azimuths before averaging over a rigid rotation.
def marker(a,b,v):
    return 1-(2/3)**2*(cos(2*a)*cos(2*b)+v*sin(2*a)*sin(2*b))
for v in (0,.25,.5,1):
    for d in (0,.17,pi/4,pi/2):
        mean=sum(marker(pi*j/720+d,pi*j/720,v) for j in range(720))/720
        agree(mean,1-(2/3)**2*(1+v)/2*cos(2*d))
agree(marker(0,0,.5),5/9)
agree(marker(pi/4,pi/4,.5),7/9)
print("Parallel planes at 0 and 45 degrees",marker(0,0,.5),marker(pi/4,pi/4,.5))
for power,weight in [(2,5/3),(4,17/27)]:
    agree(3*sum(q**power for q in (-2/3,1/3)),weight)
# Article 8. A proposed kinetic correction, evaluated as a consistency check.
# Ratios remain close to one. Evaluate the tiny offsets before adding one.
from decimal import Decimal as D, getcontext
getcontext().prec=42
rho=D('1836.152673426')
ppt=D(10)**-12
# Published antiproton-first magnitude is above one. Invert for R.
ion=D("1.001089218757")/D("1.00108921875380")
assert round((1/ion-1)/ppt)==-3
delta=D(-3)*ppt
r=1+delta
K=(rho-1)/(rho+1)
dmodel=delta*(1-rho*r)/(1+rho*r*r)
lam=delta/(2+delta)
def reduced(u,v):
    return u*v/(u+v)
# Positive particles have inverse kinetic masses scaled by 1+lam.
rho0=rho*r  # Undo the shift in the measured matter mass ratio.
muh=reduced(rho0/(1+lam),1/(1-lam))
muanti=reduced(rho0/(1-lam),1/(1+lam))
assert abs(muanti/muh-1-dmodel)<D('1e-36')
nu=D('2466061103080300')
dlight=-D(900)/nu
slight=D(5400)/nu
residual=(dlight-dmodel)/ppt
spread=((slight/ppt)**2+(K*16)**2).sqrt()
print("Light residual and comparison scale in ppt",float(dlight/ppt),float(slight/ppt))
print("Two-clock residual and indicative scale in ppt",float(residual),float(spread))
assert abs(residual+D('3.36169'))<D('0.0001')
def third(d):
    return ((1+rho)/(1+d)-1/r)/rho
assert abs(third(dmodel)-r)<D('1e-36')
assert abs(third(delta/(1+rho*r))-1)<D('1e-36')
eps=(third(dlight)-1)/ppt
err=(((1+1/rho)*slight/ppt)**2+(16/rho)**2).sqrt()
assert abs(eps-D('0.36352'))<D('0.0001')
print("Indirect positron clock and scale in ppt",float(eps),float(err))
print("Checks passed.")
