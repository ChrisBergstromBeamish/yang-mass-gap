"""Selected finite calculations from Section 8. Run with Python 3.9 or later.

No downloads or packages. The intermediate values use the conventions in
the respective articles. Sampling supplements, and cannot replace, a proof.
"""
from math import asin, atan2, comb, cos, erf, hypot, isclose, pi, sin, sqrt, tan
from itertools import combinations, product
from cmath import exp

passed = []
def check(label, condition):
    if not condition:
        raise ArithmeticError(label)
    passed.append(label)
    print('PASS  ' + label)

def near(a,b,rel=1e-9):
    return isclose(a,b,rel_tol=rel,abs_tol=1e-13)

def crossing(f,a,b):
    if not f(a) <= 0 <= f(b):
        raise ValueError('root not bracketed')
    for _ in range(70):
        m=(a+b)/2
        if f(m)<0:
            a=m
        else:
            b=m
    return (a+b)/2

# 8.0-8.2. Spin and return tests
check('8.0  Opposite phases give distinguishable joint spins', all(
    near(abs((1+exp(1j*x))/2)**2,(1+cos(x))/2)
    for x in (0,pi/3,pi/2,pi)))
z=exp(2j*pi/3)
def accepted(k,n,triality=1):
    return sum(z**(-a*(k+triality)-b*(n+triality))
               for a,b in product(range(3),repeat=2))/9
check('8.2  Third-turn scalar return',all(abs(accepted(-1,n)-1)<1e-12
       and abs(accepted(1,n))<1e-12 for n in [-1,2]))
check('8.2  Selecting a quark pair by adjacent windings',[
    r for r in range(-6,7) if all(m*m+(m+1)**2==1 for m in (r,r,r-1))]==[0])
check('8.2  Singlet electric return for both orientations',
      all(abs(z**n-1)<1e-12 for n in (-3,0,3)))
# Counting is conditional on the symmetric ground spatial profile.
families=[(6*6,[0,2]),(6,[3]),(6*5,[1,3]),(comb(6,3),[1,1,3])]
check('8.3  198 spin multiplets and 508 projections',
    sum(n*len(js) for n,js in families)==198 and
    sum(n*sum(j+1 for j in js) for n,js in families)==508)
# Singlet contractions share 3 nonzero entries in two sets of size 9.
A={(i,i,j,j) for i,j in product(range(3),repeat=2)}
B={(i,j,j,i) for i,j in product(range(3),repeat=2)}
overlap=len(A&B)/sqrt(len(A)*len(B))
check('8.3  Two uncorrected squared projections sum to 10/9',
      near(overlap,1/3) and near(1+overlap**2,10/9))
check('8.3  Orthogonal combinations recover unit weight',
      near(3/8*(1+overlap)**2+3/4*(1-overlap)**2,1))
def theta(p,e):
    return 2*asin(sqrt(min(1,(1-e*e)/(4*p*(1-p)))))
def star(e):
    return crossing(lambda p:theta(p,e)/tan(theta(p,e)/2)-(1-2*p)/(1-p),
                    (1-e)/2,.5)
check('8.3  Half-overlap optimum and the B/W = 0.3 example',
      near(star(.5),.271443,2e-6) and near(theta(.3,.5),2.474646,2e-7))
for e in [.01,.2,.5,.7,.95]:
    s=star(e)
    for p in (s,(s+.5)/2):
        t=theta(p,e)
        alpha=atan2(p*sin(t),1-p+p*cos(t))
        m=(cos(alpha)-cos(t-alpha))/t
        lim=t+4*pi if p==s else t
        if min(cos(x-alpha)-cos(alpha)+m*x
               for x in (lim*i/5000 for i in range(5001))) < -1e-11:
            raise ArithmeticError('supporting line')
check('8.3  Supporting line sampled at 50,010 phases',True)
# 8.4. Units of energy Gamma Q and of time 1/Gamma.
check('8.4  Trigger and two incompatible constant past alignments',
      all(near((4.5+s)*4/19,target) for s,target in
          ((.25,1),(.5,20/19),(-.5,16/19))))
reserve=[1,1.5,.5]
check('8.4  Energy 27/4 for ready, plus and minus',
      all(near(5.5+.25+c+b+r,27/4)
          for c,b,r in zip([-.25,-.5,.5],reserve,[.25,0,0])))
check('8.4  Reserve action at frequency Gamma/2',
      [b/.5 for b in reserve]==[2,3,1])
def undo(angle,d):
    c=cos(angle)**2
    s=sin(angle)**2
    return 1-3*d/8*(1-c*c),1-d+d*(c*c+5*s*s/8)
check('8.4  Full and partial pointer reversal',all(
    near(x,y) for a,d,targets in [(pi/4,1,(23/32,13/32)),(pi/2,1,(5/8,5/8)),
       (pi/2,0,(1,1))] for x,y in zip(undo(a,d),targets)))
# 8.5. Rationalized difference, neglecting corrections of relative order 1e-49.
def offset(a,b):
    phi=lambda x:1e9*erf(x/sqrt(2))/x
    return 2*6.67430e-11*1e-13/299792458**4*(phi(a)-phi(b))/8
def shifts(a,b):
    f=lambda d:offset(a-d,b-d)
    plus,minus=f(1)-f(0),f(-1)-f(0)
    return (plus+minus)/2,-minus/(plus-minus)
mean,mix1=shifts(9,11)
_,mix2=shifts(8,12)
check('8.5  Static Gaussian shift at equal odds',
      near(mean*1e52,1.30409,5e-6))
check('8.5  Two analysers require different cancellation odds',
      near(mix1,.42424,2e-5) and near(mix2,.42109,2e-5) and mix1>mix2)
check('8.6  Nominal decay budget in MeV',near(1232-938.272-134.977,158.751))
check('8.6  Repeated survival with fixed conditional magnitudes',
      near((12/(12+6+2))**2,9/25))
check('8.7  Two-body recoil with massless radiation (c = 1)',
      all(near(q+hypot(d,q),w) for w,d in [(10,9),(10,5),(1878,1876)]
          for q in [(w-d)-(w-d)**2/(2*w)]))
check('8.8  Conditional velocity, retained and discarded',
      near((.75-.25)*.4,.2) and near((.25-.75)*.4,-.2))
u=crossing(lambda x:tan(x/2)-x,2.3,2.5)
M=(1-cos(u))/u
check('8.9  Constant for all steps',near(1/M,1.380050,2e-7))
hbar=6.582119569e-16 # eV s
C=299792458
L=hbar*C/510998.95*1e12
check('8.9  Electron minima on three different sets of steps (pm)',
      all(near(x*L,y,5e-7) for x,y in zip([4*pi/3,2*pi,4*pi],[1.617540,2.426310,4.852620])))
check('8.9  Beat frequency vanishes at speed C/3',
      near(1.25-1-.75/3,0))
vec=[v for v in product((-1,1),repeat=3) if v[0]*v[1]*v[2]==1]
check('8.10 Tetrahedral spin overlaps squared',len(vec)==4 and all(
    near((1+sum(x*y for x,y in zip(a,b))/3)/2,1/3)
    for a,b in combinations(vec,2)))
check('8.10 Equal-prior tetrahedral readout, whole and reduced',
      near((1+1)/4,.5) and near((1+1/3)/4,1/3))
check('8.11 Colour centre and integer baryon reading, finite sample',all(
    (abs(z**(n-a)-1)<1e-12)==((n-a)%3==0)
    for n,a in product(range(12),repeat=2)))
check('8.12 Rest-cycle length in pm',near(2*pi*L,2.42631,1e-6))
tau=pi*hbar/(sqrt(.01**2+75.37e-6)-.01)*1e12
gamma=1/sqrt(1-.6**2)
check('8.13 Same event pair and fixed position, in ps',all(
    near(x,y,1.1e-5) for x,y in zip([tau,gamma*tau,tau/gamma],[.63768,.79710,.51015])))
tick=pi*hbar/(.8*105.65838e6-.51099895e6)
check('8.14 Two-species example in units of 1e-23 seconds',
      near(tick*1e23,2.46125,3e-6) and near(.8*tick*1e23,1.969,3e-6))
# Four-square inequality in C = 1 units. Normalize D = 1.
margin=0
for i in range(101):
    x=pi*i/200
    t,r=cos(x)/sqrt(2),sin(x)/sqrt(2)
    for j in range(21):
        for k in range(151):
            w=k/10
            phi=w*(t-r*(j/10-1))
            g=pi/2*(1-cos(phi))
            if r-t<=.5:
                g-=sin(phi)
            margin=min(margin,w-g)
check('8.15 Four-square window, 320,271 sampled mode and shift pairs',
      margin>=-1e-12 and M<4/(pi*sqrt(3)))
check('8.15 Saturation by a light step with two modes',
      near((pi/(2*(1/sqrt(2))))/2,pi/(2*sqrt(2))))
for dot in (-1,0,.25,1):
    joint={(s,t):(1-s*t*dot)/4 for s,t in product((-1,1),repeat=2)}
    if not (near(sum(joint.values()),1) and near(joint[1,1]+joint[1,-1],.5)
        and near(joint[1,1]+joint[-1,-1],(1-dot)/2)):
        raise ArithmeticError('joint example')
check('8.16 Equal sign odds can hide different local energy odds',True)
print('\n%d checks passed. These are finite calculations, not a Lean build.' % len(passed))
print('General existence of compatible histories and experimental validation remain open.')
