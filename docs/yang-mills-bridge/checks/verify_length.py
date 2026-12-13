"""Reproduce the algebraic and numerical checks in 7.15-7.20. Python 3.9+."""
from math import sqrt, acosh, exp, log, cosh, sinh, isclose
from fractions import Fraction as F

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
print("These are checks of formulas and examples. They do not verify the analytic estimates or continuum existence.")
