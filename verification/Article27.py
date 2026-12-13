"""Photon calculations. Run with Python 3. Uses only the standard library."""
from math import pi, log, exp, expm1, sqrt, isclose
h,c,k,e = 6.62607015e-34,299792458.,1.380649e-23,1.602176634e-19
hbar=h/(2*pi)
alpha=7.2973525643e-3
me,mp=9.1093837139e-31,1.67262192595e-27
mu=me*mp/(me+mp)
a=hbar/(mu*alpha*c)
E=3*mu*alpha**2*c*c/8
lam=h*c/E
eps=e**2/(4*pi*alpha*hbar*c)
dip=e*256*a/(243*sqrt(2))
A=(E/hbar)**3*dip**2/(3*pi*eps*hbar*c**3)
assert isclose(A,(2/3)**8*alpha**5*mu*c*c/hbar,rel_tol=1e-12)
assert abs(lam*1e9-121.5684)<0.00005 and abs(A/1e8-6.2649)<0.00005
print('Hydrogen, eV, nm, /s, ns',E/e,lam*1e9,A,1e9/A)

def midpoint(f,a,b,n=40000):
    dx=(b-a)/n
    return dx*sum(f(a+(i+.5)*dx) for i in range(n))

# Independently integrate the receiver kernel, measuring time in lifetimes.
for r,eta in [(13.3/26.2,.033),(1.,1.),(1.9,.42)]:
    t=2*r*log(r)/(r-1) if r!=1 else 2.
    rise=eta*4*r/(1+r)**2
    fall=eta*4*r*exp(-t)
    up=eta/r*midpoint(lambda u:exp(u/2+u/(2*r)),-45,0)**2
    down=eta/r*midpoint(lambda u:exp((u-t)/2-u/(2*r)),0,t)**2
    assert isclose(up,rise,rel_tol=4e-7) and isclose(down,fall,rel_tol=1e-8)
    assert 0<=fall<=rise<=eta
    print('Pulse ratio, peak percentages, relative gain (%)',r,100*rise,100*fall,100*(rise/fall-1))
    if eta==.033:
        assert abs(rise*100-2.948)<.0005 and abs(fall*100-1.656)<.0005
# x = hc/(wavelength kT). Find the nonzero root for the wavelength peak.
x=5.
for _ in range(12):x=5*(1-exp(-x))
wien=h*c/(k*x)
sigma=2*pi**5*k**4/(15*h**3*c**2)
assert isclose(wien,2.897771955e-3,rel_tol=1e-9)
assert isclose(sigma,5.670374419e-8,rel_tol=1e-9)
assert isclose(midpoint(lambda u:u**3/expm1(u),0,60),pi**4/15,rel_tol=1e-10)
for T in [3000,6000]:
    print('Thermal, K, nm, MW/m^2',T,wien/T*1e9,sigma*T**4*1e-6)
# Additional release delay with exponential density, measured in lifetimes.
assert isclose(midpoint(lambda u:10*exp(-11*u),0,5),1/1.1,rel_tol=1e-7)
# Conditional photon energies and recoil, all rest energies in MeV.
for L0, gap, target in [(3621.55,106.5105,104.9890),(3725.90,107.8500,106.3330)]:
    U0 = L0 + gap
    photon = (U0**2 - L0**2)/(2*U0)
    assert isclose(photon+sqrt(L0**2+photon**2), U0)
    assert abs(photon-target) < 0.00005
    print('Photon and recoil (MeV)', photon, gap-photon)
# Hydrogen rest energies in joules. E is the spin-independent transition gap.
L0 = (me+mp)*c*c - 4*E/3
U0 = L0+E
split = E**2*(U0+L0)/(2*U0*L0)
fraction = 1/(1+(split/(hbar*A))**2)
assert abs(fraction-0.9326685) < 1.e-6
print('Separation (Hz), width (Hz), matched fraction', split/h, A/(2*pi), fraction)
# Integrate the two parts in lifetimes and compare the marked alternatives.
from cmath import exp as cexp
from math import cos
early = midpoint(exp,-35,-log(2))
late = midpoint(exp,-log(2),0)
for overlap in [0,0.4,1]:
    for phase in [0,pi/3,pi]:
        z = late*cexp(1j*phase)
        result = abs(early+overlap*z)**2 + abs(z)**2*(1-overlap**2)
        expected = (1+overlap*cos(phase))/2
        assert abs(result-expected) < 1.e-7
print('All numerical checks passed.')
