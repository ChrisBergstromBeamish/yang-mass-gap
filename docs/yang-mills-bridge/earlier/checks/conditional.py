"""Section 7.7. Hellinger affinity and the microscopic failure test.
No network or third-party packages. Z(x) is the SU(2) one-link Haar integral.
"""
from math import cos, sin, pi, exp, expm1, log, sqrt, hypot, fsum

def log_Z(x, steps=8192):
    # Haar projection on x0 = cos(theta) has measure (2/pi)sin^2(theta) dtheta.
    return x+log(2*fsum(sin(j*pi/steps)**2*exp(x*(cos(j*pi/steps)-1))
                         for j in range(1,steps))/steps)

def independent(x):
    # Z(x) = sum_m (x^2/4)^m / (m! (m+1)!), all positive
    a=total=1.
    for j in range(1,10000):
        a*=x*x/(4*j*(j+1))
        total+=a
        if a<total*1.e-16: return log(total)
    raise ArithmeticError("failed to converge")

def affin(beta,method):
    return exp(method(5*beta)-method(hypot(5,1)*beta))

def variance_example():
    # u is the log ratio of the two unnormalised weights.
    base=(1.,3.,1.,2.)
    u=(0.,.2,-.1,.4)
    def z(t):
        return fsum(b*exp(t*v) for b,v in zip(base,u))
    a=z(.5)/sqrt(z(0)*z(1))
    tv=fsum(abs(b/z(0)-b*exp(v)/z(1)) for b,v in zip(base,u))/2
    v_bound=(max(u)-min(u))**2/4
    assert 1-a<=tv<=sqrt(1-a*a)<=sqrt(-expm1(-v_bound/4))+1.e-14
    print("Four-state check. Affinity, TV, variance certificate:",a,tv,sqrt(-expm1(-v_bound/4)))

def main():
    assert abs(log_Z(0))<1.e-12
    print("SU(2) opposite conditional preparations on one neighbouring link")
    print("beta     affinity       TV lower      row lower from 2 links")
    for b in (.03,.1,1,5,10,20,40,100):
        a=affin(b,log_Z)
        assert abs(a-affin(b,independent))<1.e-12
        assert 0<a<1
        print("%6.2f    %.9f    %.9f    %.9f"%(b,a,1-a,2*(1-a)))
    assert 2*(1-affin(10,log_Z))>1
    variance_example()
    print("PASS. Only microscopic worst-case single-link contraction is ruled out.")

if __name__=='__main__':
    if not __debug__: raise RuntimeError("Run with assertions enabled")
    main()

