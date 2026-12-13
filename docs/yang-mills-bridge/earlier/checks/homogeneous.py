"""Section 7.5. Independent arithmetic checks for the homogeneous gauge model.
Python 3.10+, standard library. No field spectrum is inferred from sampling.
"""
from fractions import Fraction as Q
from itertools import product
from math import log, pi, sqrt, isclose

def dot(v,w):
    return sum(x*y for x,y in zip(v,w))

def bracket(v,w):
    a,b,c=v
    x,y,z=w
    return b*z-c*y,c*x-a*z,a*y-b*x

def constant_logs(m,C):
    """Natural log of the conservative analytic lower bound in rescaled units."""
    n=3*m
    U=n/4+n*C/8
    B=U+1
    a=sqrt(C)/2
    R=4*B/a
    t=1/(1+R)
    log_kernel=-(n/2)*log(2*pi*t)-2*R**2/t-t*C/2*(8*R**4+n*(n+2)*t*t/2)
    log_M2=2*U-(n/2)*log(4*pi)
    return min(0.,log_kernel-log(4*t)-log_M2),R,t

def scaling(hbar,g,L):
    V=L**3
    r=(hbar/(g*V))**(1/3)
    e=hbar**(4/3)*g**(2/3)/L
    assert isclose(hbar**2/(V*r*r),e,rel_tol=1.e-12)
    assert isclose(V*g*g*r**4,e,rel_tol=1.e-12)
    return e

def check():
    vecs=list(product(range(-2,3),repeat=3))
    for u,v in product(vecs,repeat=2):
        br=bracket(u,v)
        assert dot(br,br)==dot(u,u)*dot(v,v)-dot(u,v)**2
    unit=[(1,0,0),(0,1,0),(0,0,1)]
    for u in vecs:
        assert sum(dot(bracket(u,v),bracket(u,v)) for v in unit)==2*dot(u,u)
    # Ordered-pair bookkeeping without needing a field approximation.
    T=[Q(1,7),Q(2,3),Q(23,9)]
    V={(0,1):Q(3,11),(0,2):Q(4,9),(1,2):Q(5,13)}
    bound=sum((T[j]+V[tuple(sorted([i,j]))])/2
              for i,j in product(range(3),repeat=2) if i!=j)
    assert bound==sum(T)+sum(V.values())
    for h,g in product((.15,1.,2.),(.5,1.,3.)):
        for length in [1,2,4,8,16,32]:
            assert isclose(length*scaling(h,g,length),scaling(h,g,1))
    r,R,t=constant_logs(3,2.)
    print("SU(2) cross-product convention, C=2. Exact pairs checked:",len(vecs)**2)
    print("Log10 of dimensionless analytic lower bound: %.3f" % (r/log(10)))
    print("Localization radius %.6g and heat time %.6g" % (R,t))
    print("Natural units. Columns L and gap divided by its L=1 value")
    for L in (1,2,4,8,16,32):
        print(L, scaling(1.,1.,L))
    print("PASS. Arithmetic checks only. No spectral approximation or continuum claim.")

if __name__=='__main__':
    check()

