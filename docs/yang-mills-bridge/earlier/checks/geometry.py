"""Checks for the alternating scalar wave. Python 3, standard library only.

Use python geometry.py without -O. All frequencies are angular frequencies.
This checks examples and algebra, never an infinite-dimensional spectral claim.
"""
from itertools import product
from math import acos, cos, pi, sin, sqrt, isclose
from random import Random

if not __debug__:
    raise RuntimeError("These checks require assertions. Run without -O.")


def matrix(epsilon, r, n=768):
    """Transfer in tau over one coefficient period, using classical RK4."""
    dt = pi / n

    def derivative(t, m):
        a, b, c, d = m
        q = r + 4 * epsilon * (1-r) * cos(t)**2
        return c, d, -q*a, -q*b

    m = (1., 0., 0., 1.)
    for j in range(n):
        t = dt*j

        def step(x, h):
            return tuple(b+h*a for a, b in zip(x, m))

        k1 = derivative(t, m)
        k2 = derivative(t+dt/2, step(k1, dt/2))
        k3 = derivative(t+dt/2, step(k2, dt/2))
        k4 = derivative(t+dt, step(k3, dt))
        m = tuple(x+dt*(a+2*b+2*c+d)/6
                  for x, a, b, c, d in zip(m, k1, k2, k3, k4))
    a,b,c,d = m
    assert abs(a*d-b*c-1) < 1e-10
    return m


def nu2(epsilon, r, n=768):
    """Squared principal phase divided by pi squared. Compare two-sided estimate."""
    assert 0 < epsilon <= .25 and 0 <= r < 1
    a, b, c, d = matrix(epsilon, r, n)
    trace = a + d
    assert -2 < trace < 2
    result = (acos(trace/2) / pi)**2
    lo = r + 2*epsilon*(1-r)
    hi = r + 4*epsilon*(1-r)
    assert lo - 2e-9 <= result <= hi + 2e-9
    if epsilon < .25:
        delta = epsilon**2*(1-r)/(1-4*epsilon)
        assert result <= lo + delta + 2e-9
    return result


def omega(h, k, g=.0016, e=1., c=1., n=768):
    d = len(k)
    big = 2*sqrt(d)*c/h
    eps = 2*g*e / big**2
    r = sum(sin(h*x/2)**2 for x in k)/d
    return big*sqrt(nu2(eps, r, n))


def check_lattice():
    """Check the actual nonlinear lattice and a nonuniform tangent vector."""
    d, n, g = 3, 6, .13
    sites = list(product(range(n), repeat=d))
    shift = lambda j, m, t: j[:m]+((j[m]+t)%n,)+j[m+1:]
    sigma = {j:(-1)**sum(j) for j in sites}
    def lap(x,j):
        return sum(2*x[j]-x[shift(j,m,+1)]-x[shift(j,m,-1)] for m in range(d))
    q, s = .17, -.31
    x = {j:q+sigma[j]*s for j in sites}
    xx = {j:v*v for j,v in x.items()}
    potential = sum(x[j]*lap(x,j) + g*xx[j]*lap(xx,j)
                    for j in sites)/(2*len(sites))
    assert isclose(potential, 2*d*s*s + 8*d*g*q*q*s*s, abs_tol=1e-12)
    for j in sites:
        force = -lap(x,j)-2*g*x[j]*lap(xx,j)
        target = -16*d*g*q*s*s - sigma[j]*4*d*s*(1+4*g*q*q)
        assert abs(force-target) < 1e-11
    k = tuple(2*pi*idx/n for idx in (1,-1,2))
    r = sum(sin(z/2)**2 for z in k)/d
    y = {j:cos(sum(u*v for u,v in zip(k,j))+.57) for j in sites}
    xy = {j:sigma[j]*s*y[j] for j in sites}
    for j in sites:
        force = -lap(y,j)-4*g*sigma[j]*s*lap(xy,j)
        assert abs(force+4*d*(r+4*g*s*s*(1-r))*y[j])<1e-11
    print("Full lattice versus alternating reduction and tangent: OK")


def check_edge():
    """Spot-check the scalar inequality after transverse oscillator completion."""
    rng = Random(417)
    for _ in range(2000):
        a,b,hbar,g = [10**rng.uniform(-1,1) for _ in range(4)]
        x,y = rng.uniform(-30,30),rng.uniform(-30,30)
        s, t = (x+y)/sqrt(2), (x-y)/sqrt(2)
        v = b*((x-y)**2+g*(x*x-y*y)**2)
        assert isclose(v, 2*b*t*t+4*b*g*s*s*t*t, rel_tol=2e-10, abs_tol=1e-11)
        post = hbar*sqrt(2*a*b*g)*abs(s) + 2*b*t*t
        bound = hbar*sqrt(a*b*g)*(abs(x)+abs(y)) - hbar**2*a*g/4
        assert post >= bound - 1e-10
    print("Edge identity and residual bound: 2000 algebraic samples OK")


if __name__ == "__main__":
    check_lattice()
    check_edge()
    for eps in (.0001, .003, .05, .2, .249, .25):
        values = [nu2(eps, i/50) for i in range(50)]
        assert all(x<y for x,y in zip(values,values[1:]))
        print("epsilon %.6f    nu(0)^2 %.10f    lower %.10f" % (eps,values[0],2*eps))
    print("c = 1, g = 0.0016, e = 1. Frequencies along one axis.")
    print("spacing      k=0          k=0.4       largest step change")
    for h in (1.,.5,.25,.125):
        row = [omega(h,(k,0,0)) for k in (0.,.4)]
        row2 = [omega(h,(k,0,0),n=1536) for k in (0.,.4)]
        diff = max(abs(x-y) for x,y in zip(row,row2))
        assert diff<1e-8
        print("%7.3f   %12.9f  %12.9f    %.3g" % (h,*row2,diff))
    print("limit     %12.9f  %12.9f" % (.08, sqrt(.4**2+.08**2)))
    print("No fixed background floor if preparations can approach e = 0.")
    for j in (1,10,100,1000):
        e = 1/j**2
        print("e=%-10g   limiting rest frequency %.8f"%(e,2*sqrt(.0016*e)))
    print("All numerical checks passed. No gauge-field calculation was assumed.")
