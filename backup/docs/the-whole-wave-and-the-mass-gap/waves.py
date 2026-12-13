"""Numerical and exact sample checks for the two field calculations of 7.8.
Run with Python 3.10+. No third-party dependencies. These are not proofs of a gap.
"""
import math as m
from fractions import Fraction as F

def lowest(a,w,c=1.0):
    b=(a*c)**2
    if b==0 or w==0: return 0.0,0.0 if b==0 else abs(a)
    if w>=4*b: return b,0.0
    return w/2-w*w/(16*b),m.sqrt(b-w*w/(16*b))/c

def band(p,a,w,s=-1,c=1):
    return c*c*(p*p+a*a)+w/2+s*m.hypot(2*c*c*a*p,w/2)

def dos(e,a,w,c=1,n=20000):
    # All momenta outside this interval are forbidden by the kinetic lower bound.
    limit=abs(a)+e/c
    h=limit/n
    integral=sum(max(e*e-band(h*(i+.5),a,w,s,c=c),0.0)
                 for s in (-1,1) for i in range(n))
    return h*integral/(4*m.pi**2*c*c) # factor 2 from +/- longitudinal momentum

def flow(t,y,k,s):
    f,v,u,p,z,q=y
    w=k*k-2*s*k*f
    return [v,-2*f**3,p,-w*u,q,-w*z]

def monodromy(k,s=1,N=4000):
    # f(0)=1, f'(0)=0. T=4*integral_0^1 dx/sqrt(1-x^4).
    T=m.gamma(.25)*m.sqrt(m.pi)/m.gamma(.75)
    h=T/N
    y=[1.,0.,1.,0.,0.,1.]
    def step(y,d,r): return [a+r*b for a,b in zip(y,d)]
    for j in range(N):
        t=h*j
        d=flow(t,y,k,s)
        b=flow(t+h/2,step(y,d,h/2),k,s)
        c=flow(t+h/2,step(y,b,h/2),k,s)
        e=flow(t+h,step(y,c,h),k,s)
        y=[v+h*(p+2*q+2*r+u)/6 for v,p,q,r,u in zip(y,d,b,c,e)]
    f,v,u,p,z,q=y
    assert abs(f-1)+abs(v)<1e-9 and abs(u*q-p*z-1)<1e-7
    return T,u+q

def small_k(N=40000):
    # f'²=1-f^4, primitive of f = sign(-f') arccos(f²)/2
    # on each monotone half-period.  x=sin(t) on first quarter.
    h=m.pi/(2*N)
    def w(t):return 1/m.sqrt(1+m.sin(t)**2)
    xs=[(i+.5)*h for i in range(N)]
    return 1+sum(w(t)*m.acos(m.sin(t)**2)**2 for t in xs)/sum(w(t) for t in xs)

if __name__=="__main__":
    if not __debug__: raise RuntimeError("Use assertions")
    for c in (.3,1,1.4):
        for a in (0,.25,1,1.75):
            for w in (0,.02,1,2,4*(c*a)**2,8,31):
                l,p=lowest(a,w,c)
                assert abs(l-band(p,a,w,-1,c))<1e-12
                for j in range(81):
                    t=j/16
                    assert band(t,a,w,-1,c)>=l-1e-12
                    # trace and determinant of rotated Hermitian Fourier matrix
                    v=c*c*(t*t+a*a)
                    assert abs(band(t,a,w,-1,c)*band(t,a,w,1,c)
                          -(v*(v+w)-(2*c*c*a*t)**2))<1e-10
                if a*w:
                    L=m.pi/a
                    bound=min(c*c*m.pi**2/(5*L**2),w/4)
                    assert l>=bound-1e-12
    print("Turning polarisation with c=a=1, w=2")
    l,p=lowest(1,2)
    print("min lambda %.8f, |k_1| %.8f, frequency %.8f"%(l,p,m.sqrt(l)))
    for e in (.5,.8,.87,1.,1.4):
        n=dos(e,1,2)
        assert (n>0)==(e>m.sqrt(l))
        print("E=%.2f, integrated one-body density %.9f"%(e,n))
    assert abs(dos(1,0,0)-1/(3*m.pi**2))<1e-9
    for j in range(-6,7):
        for i in range(-3,4):
            f,u=F(j,3),F(i,5)
            a,b,d=f+u,f-u,f
            assert ((a*b)**2+(a*d)**2+(b*d)**2)/2 == (3*f**4+u**4)/2
    print("Exact rational magnetic shear cancellation passed.")
    ref=small_k()
    print("Long wavelength coefficient 1+4<primitive^2> = %.8f"%ref)
    ratios=[]
    for k in (0.,.005,.01,.02,.05,.3,.6,1.):
        T,D=monodromy(k)
        assert abs(D-monodromy(k,-1)[1])<2e-8
        assert abs(D-monodromy(k,N=2000)[1])<2e-8
        if k==0:assert abs(D-2)<1e-11
        if 0<k<=.02:
            assert -2<D<2
            ratios.append((2-D)/(T*k)**2)
        print("k=%.3f, trace %.9f, slow frequency %s"%
              (k,D,("%.8f"%(m.acos(D/2)/T) if abs(D)<=2 else "unstable")))
    # Richardson removes the O(k^2) correction to the normalized trace deficit.
    for small,large in zip(ratios,ratios[1:]):
        assert abs((4*small-large)/3-ref)<3e-7
    print("PASS. Static continuum bands and linearised SU(2) sample tests.")
