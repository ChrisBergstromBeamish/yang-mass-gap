"""Closed routes, lepton turns and the product-metric example. Standard Python."""
from fractions import Fraction as F
from itertools import product
from math import pi,sqrt
a=F(1,3)
# s, c, u, with diagonal C=(c,c,-2c)
paths=[(1,0,0),(0,1,0),(0,0,1),(a,a,0),(0,a,a),(a,0,-a),(a,-a,a)]
turns=[1,0,-3,a,-1,4*a,-2*a]
for (s,c,u),w in zip(paths,turns):
    assert (s-3*u)==w
    assert (c-s-u)%1==0
for (s,c,u),sq,row in zip(paths[3:],(16,13,5,17),[(0,0,-1),(1,1,0),(-1,-1,-1),(0,0,1)]):
    assert 4*s*s+12*c*c+u*u==F(sq,9)
    assert tuple(-s+ci+2*u for ci in (c,c,-2*c))==row
assert F(3,4)+F(4,3)+4==F(73,12)
n=0
for r,p,l,m1,m2,q in product(range(-1,2),repeat=6):
    s,u=l+r*a,q+p*a
    c1,c2=m1+(r+p)*a,m2+(r+p)*a
    for ci in (c1,c2,-c1-c2):
        for k in (-1,1):
            for w in range(-4,5):
                assert (k*s+ci+w*u-a*(r*(k+1)+p*(w+1)))%1==0
                n+=1
    # For the lepton row, each return is twisted by the first generator only.
    for w in (-3,0):
        for laps in (1,2,3,4,10,1001):
            assert (laps*(s+w*u-r*a))%1==0
print("Triplet endpoint checks",n)
hcbar=299792458*6.62607015e-34/(2*pi*1.602176634e-19)
print('Spin, then electric radii (m/rad)',sqrt(3)*hcbar/.020,
      *[3*hcbar/sqrt(y*y-.010**2) for y in (510998.95069,105658375.5,1776930000)])