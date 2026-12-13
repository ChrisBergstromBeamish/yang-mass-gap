"""Numerical and finite checks for Charge and Light. Python 3.10+, standard library only.
Run python reproduce.py. No downloads. Do not use -O (assertions are the tests).
"""
from math import pi, sqrt, exp, isclose, cos, sin, fsum
from cmath import exp as cexp

def close(x,y,rel=2e-11,ab=1e-12):
    assert isclose(x,y,rel_tol=rel,abs_tol=ab), (x,y)

def integrate(f,lo,hi,N=12000):
    assert N%2==0
    dx=(hi-lo)/N
    return dx/3*fsum((1 if i in (0,N) else 4 if i%2 else 2)*f(lo+i*dx) for i in range(N+1))

# Fourier selection and the two current assignments. The grid size exceeds
# every nonzero frequency difference tested, so no alias mimics equality.
for n in range(-9,10):
    for m in range(-9,10):
        for k in range(-3,4):
            C=sum(cexp(2j*pi*(n-m+k)*i/64) for i in range(64))/64
            assert abs(C-int(m==n+k))<2e-13
    w=sqrt(9+16*n*n)
    for i in range(24):
        t=i*pi/12/w
        Y=cexp(1j*n*.61)
        C=Y*cos(w*t)
        dC=-w*Y*sin(w*t)
        Z=C+1j*dC/w
        dZ=dC-1j*w*C
        def current(x,dx):
            return (1j*(x.conjugate()*dx-dx.conjugate()*x)).real
        close(current(C,dC),0)
        close(current(Z,dZ),2*w)
        close(abs(Z),1)
print('Circle selection and scalar current checks passed.')

# Directly compare the parent quadratic matter action at an external point
# with the diagonal mode action. Include both time and space derivatives.
coeff={-3:.3+.1j,-1:-.4j,0:.2,2:.6-.2j}
M0,nu=1.7,.8
conn=(.6,-.2,.03,.11)
eta=(1,-1,-1,-1)
def norm(z):
    return abs(z)**2
def deriv(n,k):
    return (.1*(n+k)-.2j*(k+1))*coeff[n]
def density(theta):
    Y={n:cexp(1j*n*theta) for n in coeff}
    phi=sum(coeff[n]*Y[n] for n in coeff)
    internal=sum(1j*n*coeff[n]*Y[n] for n in coeff)
    H=[sum(deriv(n,k)*Y[n] for n in coeff)+conn[k]*internal for k in range(4)]
    return sum(eta[k]*norm(H[k]) for k in range(4))-M0**2*norm(phi)-nu**2*norm(internal)
parent=fsum(density(2*pi*j/128) for j in range(128))/128
modes=0.
for n,u in coeff.items():
    D=[deriv(n,k)+1j*n*conn[k]*u for k in range(4)]
    modes+=sum(eta[k]*norm(D[k]) for k in range(4))-(M0**2+nu**2*n**2)*norm(u)
close(parent,modes)
print('Parent action and four-mode reduction agree.')

# A cubic check independent of the linear Lean proof
def anomalies(q,l,u,d,r,s=0):
    return (3*q+l, 2*q-u-d, 6*q-3*u-3*d+2*l-r-s,
            6*q**3-3*u**3-3*d**3+2*l**3-r**3-s**3)
assert anomalies(1,-3,4,-2,-6)==(0,0,0,0)
for q in range(-15,16,2):
    assert anomalies(q,-3*q,q+3,q-3,-3*q-3,-3*q+3)==(0,0,0,0)
for t,y,n in [(1,-3,0),(-1,-3,-3),(0,-6,-3),(1,1,2),(-1,1,-1),(0,4,2),(0,-2,-1)]:
    assert 2*n==3*t+y
print('Hypercharge examples and anomaly sums passed.')

# SI, CODATA 2022. Independent dimensional and dimensionless routes
alpha=7.2973525643e-3
me=9.1093837139e-31
mu=me/(1+1/1836.152673426)
h=6.62607015e-34
e=1.602176634e-19
c=299792458
hb=h/(2*pi)
eps=e**2/(4*pi*alpha*hb*c)
a=hb/(mu*c*alpha)
w=3*mu*c**2*alpha**2/(8*hb)
# x is r/a. The dimensionless radial functions carry the removed a^(3/2).
def R10(x): return 2*exp(-x)
def R21(x): return x*exp(-x/2)/(2*sqrt(6))
for f in (R10,R21):
    close(integrate(lambda x:x*x*f(x)**2,0,60),1,rel=2e-9)
dipole=integrate(lambda x:x**3*R10(x)*R21(x),0,60)/sqrt(3)
close(dipole,256/(243*sqrt(2)),rel=3e-10)
A=w**3*(e*a*dipole)**2/(3*pi*eps*hb*c**3)
close(A,(2/3)**8*alpha**5*mu*c**2/hb,rel=8e-10)
close(A/w,(2**11/3**9)*alpha**3,rel=8e-10,ab=1e-20)
close(2*pi*c*1e9/w,121.56844562,rel=1e-9)
close(1e9/A,1.59619389,rel=1e-8)
print(f'lambda = {2*pi*c*1e9/w:.8f} nm, gap = {hb*w/e:.8f} eV')
print(f'A = {A:.4f} s^-1, A/omega = {A/w:.10g}, lifetime = {1e9/A:.8f} ns')
print('Historical beam-foil measurement (ns): 1.600 +/- 0.004')
print(f'Difference in ns (model minus measurement): {1e9/A-1.600:+.6f}')
# Energy-momentum conservation, emitter and receiver at rest
for U,L in [(2.,1.),(10.,3.),(4.1,4.)]:
    Em=(U*U-L*L)/(2*U)
    Ea=(U*U-L*L)/(2*L)
    close(Em+sqrt(L*L+Em*Em),U)
    close(L+Ea,sqrt(U*U+Ea*Ea))
    close(Ea/Em,U/L)
close(sqrt(4*5**2-3*3**2),sqrt(73))
print('Recoil and common-family example passed. These checks do not test the physical premises.')
