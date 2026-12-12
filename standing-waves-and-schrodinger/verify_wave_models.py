"""Reproduce the two articles' main checks. Run with Python 3.10+ without -O.
No third-party modules, network calls, files or physical measurements are required.
The checks test formulae in specified models. They cannot establish the premises.
"""
import cmath as cm
from math import sqrt, sin, cos, pi, atan, tan, acos, hypot, exp, isclose
from itertools import product
import sys

if not __debug__:
    sys.exit("Run without the -O flag so numerical assertions are active.")

def near(x, y, tol=1e-9):
    assert abs(x - y) <= tol * max(1, abs(x), abs(y)), (x, y, tol)

def eigen(i, x, g, sign):
    d = hypot(x - i, 2*g)
    return (i+x+sign*d)/2, (1+sign*(x-i)/d)/2

for i, x, g in [(2, 5, 2), (5, 5, 2), (5, 2, 2), (5, 2, sqrt(3))]:
    for sign in [-1, 1]:
        E, w = eigen(i, x, g, sign)
        a, b = sqrt(1-w), sign * sqrt(w)
        near(i*a+g*b, E*a)
        near(g*a+x*b, E*b)
        near(i*a*a+x*b*b+2*g*a*b, E)
        h = 1e-5
        near((eigen(i,x+h,g,sign)[0]-eigen(i,x-h,g,sign)[0])/(2*h),w)
        if g == sqrt(3):
            near(w*E, 1)
        print("I, X, g = %g, %g, %.5f  E=%.7f  w=%.7f  E*w=%.7f" % (i,x,g,E,w,E*w))

# A full spin turn between the two symmetric routes.
near(2*cos(2*pi/4), 0)
for w in [0, .2, .5, .8, 1]:
    n = 1000
    s = [(j+.5)/n for j in range(n)]
    near(sum((1-w)*cos(2*pi*y)**2 for y in s)/n, (1-w)/2)
    near(sum((1-w)*sin(2*pi*y)**2 for y in s)/n, (1-w)/2)
    near(sum(2*w*sin(pi*y)**2 for y in s)/n, w)
# Check size derivative by symmetric differences at A = sqrt(3)/2 in natural units.
A = sqrt(3)/2
near((eigen(sqrt(3)/(A+h),5,2,-1)[0]-eigen(sqrt(3)/(A-h),5,2,-1)[0])/(2*h), -1.6/A, 1e-7)

def path_sum(n, alpha):
    total = {}
    for labels in product((-1,1), repeat=n):
        turns = sum(b!=a for a,b in zip((1,)+labels, labels))
        amp = cos(alpha)**(n-turns)*(-1j*sin(alpha))**turns
        key = (sum(labels),labels[-1])
        total[key] = total.get(key,0)+amp
    return total

for alpha in (.1,.3,.55):
    C,S = cos(alpha),sin(alpha)
    for n in (1,2,3,6,10):
        amplitudes = path_sum(n, alpha)
        near(sum(abs(t)**2 for t in amplitudes.values()),1)
        if n==3:
            near(amplitudes[(1,1)],-2*S*S*C)
        for k in (-.9,0,.35):
            right,left = 1,0
            for _ in range(n):
                right,left = (cm.exp(-1j*k)*(C*right-1j*S*left),
                              cm.exp(1j*k)*(C*left-1j*S*right))
            for direction, val in [(1,right),(-1,left)]:
                near(sum(z*cm.exp(-1j*k*r) for (r,d),z in amplitudes.items() if d==direction),val)
    # Dimensionless quasienergy curvature, hbar=c=tau=1.
    h = 1e-4
    curv = 2*(acos(cos(alpha)*cos(h))-alpha)/h**2
    near(curv, 1/tan(alpha), 2e-6)
    print("alpha=%.2f  kinetic excess=%.6f percent" % (alpha,100*(tan(alpha)/alpha-1)))

# Gaussian in units hbar = initial sigma = 1, initial centre zero.
def wave(x,t,k,m):
    u = t/(2*m)
    centre = k*t/m
    return ((2*pi)**(-.25)/cm.sqrt(1+1j*u) *
            cm.exp(1j*k*x-1j*k*k*u-(x-centre)**2/(4*(1+1j*u))))
for mass in (1,3,7):
    k=1.2
    for t in (0,.37*mass,2*mass):
        h=.00025
        for x in (-2,-.2,.7,1.3,3):
            dt=(wave(x,t+h,k,mass)-wave(x,t-h,k,mass))/(2*h)
            dxx=(wave(x+h,t,k,mass)-2*wave(x,t,k,mass)+wave(x-h,t,k,mass))/h**2
            near(1j*dt,-dxx/(2*mass),2e-7)
        dx=.01
        density=[(j*dx,dx*abs(wave(j*dx,t,k,mass))**2) for j in range(-1800,1801)]
        mean=k*t/mass
        near(sum(z for x,z in density),1)
        near(sum(z*x for x,z in density),mean)
        near(sum(z*(x-mean)**2 for x,z in density),1+(t/(2*mass))**2)

# Compare kinetic responses, same initial packet width.
for i,x,g in [(2,5,2),(5,5,2)]:
    L,l=eigen(i,x,g,-1)
    U,u=eigen(i,x,g,1)
    print("Whole versus X-only time ratios:",U/L,l/u)
    for sign in (-1,1):
        E,w=eigen(i,x,g,sign)
        p=.0005
        near(2*(eigen(i,x+p*p/2,g,sign)[0]-E)/p**2,w,2e-7)

# Lithium-6, Verstraten et al. https://arxiv.org/abs/2404.05699, Figures 2 and 3.
# These are rounded fit parameters. The following is a cross-check, not a new fit.
hbar=6.62607015e-34/(2*pi)
m_li=6.0151228874*1.66053906892e-27
omega=2*pi*600000
for n in [(.42+.47+.49+.45)/4,.46]:
    shift=.108
    speed=sqrt((2*(n-shift)+1)*hbar*omega/(2*m_li))
    sites=speed*1e-6/709e-9
    print("n=%.4f  slope=%.6f m/s, %.6f lattice sites/us" % (n,speed,sites))
    near(sites, .25935 if n<.46 else .25973, 5.0e-6)
print("All numerical checks passed.")
