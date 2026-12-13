"""Numerical checks of the cross-article comparisons, Python 3.10+, standard library.
Run python -X utf8 comparisons.py with assertions enabled. No network or input files.
These examples exercise the stated assumptions. They do not validate a physical model.
"""
from math import sqrt, pi, cos, sin, gcd
from cmath import exp
from itertools import product
from fractions import Fraction as F
if not __debug__:
    raise RuntimeError("Please enable assertions.")
def close(x,y,eps=1e-10):
    assert abs(x-y) < eps*max(1,abs(x),abs(y)),(x,y)
def phase(x):
    return exp(2j*pi*x)

# 2.1, 2.2, 2.4 and 2.6. The two partner rates differ by one.
for r in range(-120,121):
    low=3*r-1
    residual=3*(F(low,3)+F(low+3,3))-1
    assert residual==6*r
    costs=[m*m+(m+1)**2 for m in (r-1,r,r)]
    assert sum(costs)==3+2*r*(3*r+1)
    assert max(costs)-1==residual**2/18+abs(residual)/3
    assert (max(costs)==1)==(residual==0)==(r==0)
    assert F(low+2*(low+3),3)==1+3*r
assert [n*n+(n+3)**2 for n in (-4,-1,2)]==[17,5,29]
print("2.1/2.2/2.4/2.6  Closed pairs, costs, charges and mixed residual agree at 241 offsets.")

# 2.2 and 2.3. Two circular channels and the spin raising test.
for d in range(-180,181):
    u=phase(d/360)
    plus,minus=(abs(1+t*1j*u)**2/4 for t in (-1,1))
    close(plus+minus,1);close(plus,(1+sin(d*pi/180))/2)
for amps,target in [([2,-1,-1],0),([1,1,1],3/8)]:
    close(sum(amps)**2/(8*sum(a*a for a in amps)),target)
close((1+.258)/(1-.360),1.965625)
print("2.2/2.3  Circular fractions sum to one at 361 angles. Proton and delta projections differ.")

# 2.7 and 3.1. Phase stepping. Both real and imaginary overlaps are tested.
def scan(a,b,g):
    return [a+b+2*sqrt(a*b)*(g*phase(j/4)).real for j in range(4)]
for a,b in [(25,25),(25+12.5*sqrt(3),25-12.5*sqrt(3)),(1,50)]:
    for v,d in product(range(11),range(40)):
        g=(v/10)*phase(d/40)
        w,x,y,z=scan(a,b,g)
        close(w+y,2*(a+b));close(w+y,x+z)
        close(((w-y)+1j*(z-x))/(4*sqrt(a*b)),g)
        close((2*sqrt(a*b)*abs(g)/(a+b))**2,(1-((a-b)/(a+b))**2)*abs(g)**2)
    for obs,want in zip(scan(a,b,(.5 if a==25 else 1)),[75,50,25,50]):
        if a!=1:close(obs,want)
print("2.7/3.1  1,320 four-phase scans recover the complex overlap with calibrated weights.")

# 3.1 and 3.2. Test the reduced frequency criterion by enumerating delays
# for which the FIRST tone points upward, before looking at the second tone.
pairs=0
for p,q in product(range(1,50),repeat=2):
    if gcd(p,q)!=1:continue
    valid=[a for a in range(p) if (q*(4*a+1)-p)%(4*p)==0]
    assert bool(valid)==(p%4==q%4 and p%4 in (1,3))
    pairs+=1
close(1+.01,1.01);close(1+5*.01,1.05)
close(cos(pi/4)+.01*cos(5*pi/4),.99/sqrt(2))
print("3.1/3.2 ",pairs,"reduced frequency pairs and a hidden fifth harmonic.")

# 3.3 and 3.4. Matched analyser and an initially common spatial pattern.
for j in range(100):
    u=phase(j/100)
    close(abs(sqrt(2)*(1-u)/3)**2,4*(1-u.real)/9)
close(.01/(4/9),.0225)
for turns,contrast in [((7/8,3/8),0),((7/4,3/4),1)]:
    c,d=(phase(-x) for x in turns)
    close(abs(c+d)/2,contrast)
    if not contrast:
        for j in range(100):
            t=phase(j/100)
            close((abs(1+t*c)**2+abs(1+t*d)**2)/4,1)
        joint=[abs(y)**2 for y in (2/sqrt(8),(c+d)/sqrt(8),0,(c-d)/sqrt(8))]
        for obs,target in zip(joint,[.5,0,0,.5]):close(obs,target)
        for sign,vec in product([1,-1],[1,c]):
            close(abs(sign*vec/2)**2,.25)
close(1/sqrt(1.02),.99014754298)
print("3.3/3.4  Analyser, flat and revived rings, joint probabilities and beat slope.")

# 3.5 and 3.6. Time-plane and internal-plane turns, reflection, energy and signed rotation.
def J(x):
    a,b,c,d=x
    return -c,-d,a,b
def K(x):
    a,b,c,d=x
    return -b,a,-d,c
def ref(x):
    a,b,c,d=x
    return a,-b,c,-d
def energy(x):return sum(v*v for v in x)/2
def L(x):a,b,c,d=x;return a*d-b*c
def neg(x):return tuple(-u for u in x)
for x in product(range(-3,4),repeat=4):
    assert J(K(x))==K(J(x)) and J(J(x))==K(K(x))==neg(x)
    assert ref(J(x))==J(ref(x)) and ref(K(x))==neg(K(ref(x)))
    assert energy(x)==energy(ref(x)) and L(x)==-L(ref(x))
    for t in [-1,1]:
        proj=tuple((u+t*v)/2 for u,v in zip(x,J(K(x))))
        close(energy(proj),(energy(x)+t*L(x))/2)
assert [((s+t)%3==0 and (n+t)%3==0) for s,t,n in
        [(-1,1,2),(-1,1,-2),(-1,-1,-2),(1,-1,-2)]]==[True,False,False,True]
print("3.5/3.6  2,401 states and the four candidate anti-up assignments.")

# 3.7 and 3.8. Angular averaging and clock inversion.
B=4/9;v=.5
def tagged(a,b):
    return 1-B*(cos(2*a)*cos(2*b)+v*sin(2*a)*sin(2*b))
close(tagged(0,0),5/9);close(tagged(pi/4,pi/4),7/9)
for t in range(31):
    angle=t*pi/30
    mean=sum(tagged(j*pi/180,angle+j*pi/180) for j in range(180))/180
    close(mean,1-B*(1+v)/2*cos(2*angle))
close((1+B*(1+v)/2)/(1-B*(1+v)/2),2)
for rho,r,s in product([1,2,1836.15],[.9,1,1.1],[.95,1,1.05]):
    value=(1+rho)/(1/r+rho*s)
    close(((1+rho)/value-1/r)/rho,s)
print("3.7/3.8  Angular averages, tagged orientations, 27 clock inversions.")
print("All comparison checks passed.")
