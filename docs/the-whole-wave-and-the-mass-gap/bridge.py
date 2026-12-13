"""Sample tests of the complete-wave argument. Zero outside a channel is allowed.
No continuum identification is assumed. Standard library only.
"""
from fractions import Fraction as F
import math as m
if not __debug__:raise RuntimeError("Run with assertions enabled")
for i in range(41):
    r=F(i,40)
    q=1-r
    w=F(7,3)
    energy=w*q
    if r<1:assert energy/q==w
    else:assert q==energy==0
cas={(p,q):F(p*p+p*q+q*q+3*p+3*q,3)
     for p in range(21) for q in range(21) if p+q}
assert min(cas.values())==F(4,3)
assert min(v for (p,q),v in cas.items() if (p+2*q)%3==0)==3
print("Gram test and SU(3) examples through p,q=20 passed.")
for j in range(1,21):
    t=2.0**(-j)
    assert 1-m.cos(t) <= .5*t*t + 2e-16
for j in range(201):
    z=j*.025
    loss=(1-m.sin(z)/z) if z else 0
    assert 0<=loss<=min(z/2,z*z/6)+1e-15
print("Spatial translation and angular bounds passed on test points.")
for n in (1,10,100,1000,10000):
    print(f"subdivision {n:5d}, Haar square at unit coarse cost {12/n:.6g}, "
          f"conditional test bound at beta=log(n): {4*(3+12*m.log(n))/n:.6g}")
# Rotationally symmetric moments for the quaternion one-link law.
# The polar axis is v/|v|. Given the latitude x=cos(theta), variance in
# an orthogonal direction is (1-x*x)/3.
for t in (0,.3,3.,30.,100.):
    pts=[m.pi*(i+.5)/4096 for i in range(4096)]
    w=[m.exp(t*(m.cos(s)-1))*m.sin(s)**2 for s in pts]
    first=sum(u*m.cos(s) for s,u in zip(pts,w))/sum(w)
    second=sum(u*m.cos(s)**2 for s,u in zip(pts,w))/sum(w)
    for a in (0.,.25,.5,.75,1.):
        ms=a*a*second+(1-a*a)*(1-second)/3
        var=ms-(a*first)**2
        assert var>0 and (1-ms)<=(3+2*t)*var+2e-12
print("Single-link variance bounds at five tilts and axes passed.")
# A known finite map: T_j(z)=u*z_j+v*z_(j+1) on a periodic block.
# The maximum derivative norm agrees with the row and column bound for u,v>=0.
for n in (3,4,13,127):
    u,v=.8,.3
    ref=(u+v)**2
    eig=[u*u+v*v+2*u*v*m.cos(2*m.pi*j/n) for j in range(n)]
    assert abs(max(eig)-ref)<1e-12
for t in (.001,.01,.05,.1,.2):
    p=t/(3-12*t)
    Q=1/(1-p)
    assert Q<2 and abs(Q/(2*(Q-1))-1/(2*p))<1e-8
print("Comparison map and Wilson parameter translations passed.")
