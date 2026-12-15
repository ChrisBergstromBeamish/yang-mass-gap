"""Reproduce the algebraic and numerical checks in 7.15-7.20. Python 3.9+."""
from cmath import exp as cexp
from itertools import product
from math import sqrt, acosh, exp, log, cos, cosh, sinh, isclose, pi
from fractions import Fraction as F

if not __debug__:
    raise RuntimeError("Run without -O so all assertions are checked.")

# Exact arithmetic in Q[sqrt(2)], representing a+b*sqrt(2) by (a,b).
def r(x, y=0):
    return F(x), F(y)

def sub(x, y):
    return x[0]-y[0], x[1]-y[1]

def mul(x, y):
    return x[0]*y[0]+2*x[1]*y[1], x[0]*y[1]+x[1]*y[0]

beta = F(2,5)
a = 2*beta/3
d = 7*beta/3
d1 = r(F(4,3)-a-d)
d2 = sub(mul(r(3-d,-a),d1),r(3*a*a))
d3 = sub(mul(r(F(16,3)-6*a-d),d2),mul(r(2*a*a,a*a),d1))
assert d1 == r(F(2,15))
assert d2 == r(F(14,225),F(-8,225))
assert d3 == r(F(524,3375),F(-368,3375))
for x,y in [d1,d2,d3]:
    assert x>0 and y<=0 and x*x > 2*y*y
for b in [F(0), F(1,3), F(2,5)]:
    assert (F(4,3)-3*b)*(3-F(19,3)*b)-4*b*b/3 == (36-157*b+159*b*b)/9
print("PASS  Exact 2-block determinant and positive 3-block minors at beta=2/5")

# For t=0.057, cosh(t) <= 1/(1-t*t/2) by the power series.
# Check M3 - (2*beta + (beta/3) cosh(t)) I positive with that upper bound.
t = F(57,1000)
shift = 2*beta + (beta/3)/(1-t*t/2)
u1 = r(F(4,3)-a-shift)
u2 = sub(mul(r(3-shift,-a),u1),r(3*a*a))
u3 = sub(mul(r(F(16,3)-6*a-shift),u2),mul(r(2*a*a,a*a),u1))
for x,y in [u1,u2,u3]:
    assert x>0 and y<=0 and x*x>2*y*y
assert 1-1/(1+t+t*t/2+t**3/6)>F(554,10000)
print("PASS  Exact alpha > 0.057 and fraction > 5.54 percent at beta=2/5")

def least(b):
    # Bisection on positive definiteness of M3 - x I by leading minors.
    t = 2*b/3
    lo,hi = -10.,10.
    for i in range(80):
        x=(lo+hi)/2
        m1=4/3-t-x
        m2=(3-sqrt(2)*t-x)*m1-3*t*t
        m3=(16/3-6*t-x)*m2-(2+sqrt(2))*t*t*m1
        if min(m1,m2,m3)>0:
            lo=x
        else:
            hi=x
    return lo

for b in [1/10, 1/3, 2/5]:
    A,B = least(b)-2*b, b/6
    alpha = acosh(A/(2*B))
    if b==1/3: assert 1.8216<alpha<1.8217
    if b==2/5: assert 0.05705<alpha<0.05706
    def G(n):
        return exp(-alpha*abs(n))/(2*B*sinh(alpha))
    for n in range(-50,51):
        assert abs(A*G(n)-B*(G(n-1)+G(n+1))-(n==0))<1.e-12
    print(f"PASS  Green recurrence, beta={b:.9f}  A={A:.10f}  B={B:.10f}  alpha={alpha:.10f}")

for R in [0.5,1,2,3]:
    w=1/R
    for p in [0.,1.,2.5,3.]:
        assert isclose(sqrt(sqrt(w*w+p*p)**2-p*p), w)
    for h in [0.01,0.5,1.,2.]:
        B=w/sinh(w*h)
        A=2*B*cosh(w*h)
        assert isclose(acosh(A/(2*B))/h,w,abs_tol=1.e-10)
print("PASS  Rest frequency from moving wave and gaussian kernel step")

# Unit reference length. A fast first vector hides a slower second vector.
# Remaining probes have the fast rate. No cancellations in their mixture.
def rate(N,low):
    slowweight=0.25 if N>=2 else 0.
    total=1-2.**(-N)
    return -log((slowweight*exp(-low*N)+(total-slowweight)*exp(-2*N))/total)/N
assert isclose(rate(1,0.1),2.)
for low in [0.,0.1,1.]:
    assert low <= rate(300,low) <= low+log(4)/300+1.e-12
print("PASS  Finite mixture examples with slow rates of 0, 0.1 and 1")

def spacetime_checks():
    # The fourth coordinate is s = ct. Using c != 1 tests the conversion.
    c, v, radius, hbar = 3., 2., 2.5, 0.8
    rest = sqrt(3)*v/radius
    threshold = hbar*rest
    volume = (2*pi)**3  # periodic cube, dimensionless length units

    def dot(a, b):
        return sum(x*y for x, y in zip(a, b))

    def phase(k, omega, xyz, s):
        return cexp(1j*(dot(k, xyz) - (omega/c)*s))

    # Real field in a single unit internal harmonic. Combine every wave
    # at the event before squaring. The time derivative is c*d/ds.
    def read(modes, xyz, s):
        field, dt, grad = 0., 0., [0., 0., 0.]
        for k, omega, b in modes:
            z = sqrt(2/(volume*omega))*b*phase(k, omega, xyz, s)
            field += z.real
            dt += omega*z.imag
            for j in range(3):
                grad[j] -= k[j]*z.imag
        strain = (rest*field)**2/2
        density = (dt**2 + c*c*dot(grad, grad))/2 + strain
        flux = tuple(-c*c*dt*g for g in grad)
        return density, flux, strain

    origin = (0., 0., 0.)
    at_rest = [(origin, rest, sqrt(hbar))]
    for t in [0., pi/(4*rest), pi/(2*rest)]:
        u, flux, strain = read(at_rest, origin, c*t)
        assert isclose(volume*u, threshold) and dot(flux, flux) == 0
        assert isclose(volume*strain, threshold*cos(rest*t)**2, abs_tol=1e-14)
    assert strain < 1e-28 and u > 0
    print("PASS  At rest the local strain vanishes at a quarter period while E = hbar*omega0")

    # A coherent pair with opposite momenta has a spacetime node where
    # both the displacement and all first derivatives vanish.
    omega = sqrt(c*c + rest*rest)
    pair = [((k, 0, 0), omega, 1j*sqrt(hbar/2)) for k in (-1, 1)]
    point = (pi/2, 0., 0.)
    assert read(pair, point, 0.)[0] < 1e-28
    assert read(pair, point, c*pi/(2*omega))[0] > 1e-5
    assert sum(om*abs(b)**2 for _, om, b in pair) > threshold
    print("PASS  Local cancellation at a spacetime node with nonzero total energy")

    # Include opposite momenta, a rest term and genuine x,y,z variation.
    data = [((1,0,0), 1+1j), ((-1,0,0), -1j), ((0,1,0), -2+1j),
            ((0,0,2), 1.), ((-1,-1,1), -1+0.5j), (origin, 0.5)]
    scale = sqrt(hbar/sum(abs(b)**2 for k, b in data))
    modes = [(k, sqrt(c*c*dot(k,k) + rest**2), scale*b) for k, b in data]
    action = sum(abs(b)**2 for k, om, b in modes)
    energy = sum(om*abs(b)**2 for k, om, b in modes)
    mom = [sum(k[j]*abs(b)**2 for k, om, b in modes) for j in range(3)]
    assert isclose(action, hbar) and energy > threshold
    assert energy**2 - c*c*dot(mom, mom) >= (rest*action)**2

    # Frequencies in every product of two modes are integers from -4
    # through 4, so the 7-point periodic rule per axis has no alias to zero.
    n = 7
    grid = list(product([2*pi*i/n for i in range(n)], repeat=3))
    readings = []
    for t in [-0.7, 0., 0.31, 1.2]:
        s = c*t
        for k, om, b in modes:
            f = phase(k, om, origin, s)
            assert abs(f - cexp(-1j*om*t)) < 1e-13
            assert isclose(abs(f*b)**2, abs(b)**2)
            assert isclose((om/c)**2 - dot(k,k), (rest/c)**2)
        rows = [read(modes, xyz, s) for xyz in grid]
        assert all(u >= strain >= 0 for u, flux, strain in rows)
        readings.append(rows[0][0])
        dV = volume/len(grid)
        assert isclose(dV*sum(u for u, flux, strain in rows), energy, rel_tol=1e-12)
        for j in range(3):
            p = dV*sum(flux[j] for u, flux, strain in rows)/c**2
            assert isclose(p, mom[j], abs_tol=1e-12)
    assert max(readings) - min(readings) > 1e-5
    print(f"PASS  Six modes on four ct slices of a 7^3 grid, E={energy:.9f}, "
          f"floor={threshold:.9f}, all three momentum components conserved")

    # Independently approximate c*d_s u + div J by centred differences.
    step = 1e-5
    event = (0.24, -0.62, 1.11, 0.85)
    def derivative(axis):
        def sample(delta):
            pt = list(event)
            pt[axis] += delta
            u, flux, _ = read(modes, pt[:3], pt[3])
            return c*u if axis == 3 else flux[axis]
        return (sample(step) - sample(-step))/(2*step)
    terms = [derivative(axis) for axis in range(4)]
    assert abs(terms[3]) > 1e-5 and abs(sum(terms)) < 1e-9
    print("PASS  Local energy balance c*d_s u + div J at a moving-wave event, s = ct")

    # Time alone cannot separate two modes of the same frequency.
    # A spatial translation makes their relative phase pi.
    null_k = (rest/c, 0., 0.)
    for s in [0., 0.4, 2.]:
        assert phase(origin, rest, origin, s) == phase(null_k, rest, origin, s)
        x = (pi*c/rest, 0., 0.)
        assert abs(phase(origin, rest, x, s) - phase(null_k, rest, x, s)) > 1.999999
    for length in [10., 100., 1e4, 1e6]:
        k = 2*pi/length
        flat = hbar*c*k
        colour = hbar*sqrt((c*k)**2 + rest**2)
        assert colour > threshold and isclose(colour**2 - flat**2, threshold**2)
    assert flat < threshold/10000 and isclose(colour, threshold, rel_tol=1e-9)
    print("PASS  Equal clocks distinguished in space, soft constant harmonic and colour threshold")

spacetime_checks()

print("These are checks of formulas and examples. They do not verify the analytic estimates or continuum existence.")
