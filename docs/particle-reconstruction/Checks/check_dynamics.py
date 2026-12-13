"""Article 4.6. Test the guarded pair, coframe maps and weak commutators.

No cutoff is used to define the links. The polynomial obstruction is proved
in the article. Here we test examples and the sign of its coefficient.
"""
from fractions import Fraction as F
from itertools import product
from math import comb


def local(x):
    return 1 - x*x


def half(x):
    return int(x % 2 == 0)


def third(f, x):
    return F(f(x-1)**2 - f(x)**2, 2)


def residual(f, x):
    return (third(f, x+1) - third(f, x) - 1)*f(x)


rules = [lambda x: 1, lambda x: 1-x, local, half]
expected = [(1,1,1,1), (2,1,0,-1), (0,1,0,-3), (0,1,0,1)]
for rule, row in zip(rules, expected):
    assert tuple(rule(i) for i in range(-1,3)) == row
for low in (-1,-3):
    for x in range(-100,101):
        n = low + 3*x
        assert half(x) == n % 2
        assert residual(half, x) == 0
        assert third(local,x) == 3*x*x-2*x**3-F(1,2)
        assert residual(local,x) == -6*x*x*local(x)
        both = (residual(local,x) == residual(local,x-1) == 0)
        assert both == (x in (0,1))
        for step, link in ((1,x),(-1,x-1)):
            if (x in (0,1)) != ((x+step) in (0,1)):
                assert local(link) == 0
        if x in (0,1):
            assert third(local,x) == x-F(1,2)
            assert residual(local,x) == 0
epsilon = F(1,1000)
assert local(-1)+epsilon == local(1)+epsilon == epsilon
assert residual(local,2) != 0
print("Unique joint defect kernel, affine leakage and half-turn SU(2) checked.")

# Use (coframe slot, spin sign) for the eight coframe-row combinations.
# A conjugation average kills an entry unless the exponents agree mod 3.
phase = [0,0,2,-2]
slots = list(product(range(4), (1,-1)))
allowed = [(a,s) for a,s in slots if (s+phase[a]) % 3 == 1]
assert allowed == [(0,1),(1,1),(2,-1)]
for i,j in product(range(3), repeat=2):
    for a,s in slots:
        if a != j:
            continue
        t = s*allowed[j][1]*allowed[i][1]  # D swaps the two signs
        kept = (s+phase[a]-t-phase[i]) % 3 == 0
        if (a,s) in allowed:
            assert kept and (i,t) == allowed[i]
        if kept:
            assert ((a,s) in allowed) == ((i,t) in allowed)
print("All nine return-averaged coframe matrix units checked.")


def adj(a):
    return [[x.conjugate() for x in c] for c in zip(*a)]


def mul(a,b):
    return [[sum(x*y for x,y in zip(row,col)) for col in zip(*b)] for row in a]


def add(a,b,s=1):
    return [[x+s*y for x,y in zip(r,t)] for r,t in zip(a,b)]


def scale(a,s):
    return [[x*s for x in r] for r in a]


def tr(a):
    return sum(r[i] for i,r in enumerate(a))


def twice_B(A,x):
    return add(mul(A(x-1),adj(A(x-1))),mul(adj(A(x)),A(x)),-1)


def twice_left(A,x):
    return add(mul(twice_B(A,x+1),A(x)),mul(A(x),twice_B(A,x)),-1)


# A constant partial isometry can pair distinct copies on an infinite
# tower. It does not pair all copies at the desired link.
def partial(x):
    return [[0,1],[0,0]]


for x in range(-5,6):
    assert twice_left(partial,x) == scale(partial(x),2)

# Test the negative trace coefficient with normal leading matrix C.
# In both examples the next coefficient D commutes with C.
for C,G in [([[1,0],[0,2]],[[0,3],[3,1]]),
            ([[0,1],[-1,0]],[[1,1],[-1,1]])]:
    P = mul(C,adj(C))
    assert P == mul(adj(C),C)
    for m in (1,2,3):
        def A(x):
            return add(scale(C,x**m),scale(G,x**(m-1)))
        n = 3*m-2
        def trace_at(x):
            return tr(mul(adj(C),twice_left(A,x)))
        # n-th forward difference of a polynomial of degree n, divided
        # by n!, gives its leading coefficient.
        from math import factorial
        values = [trace_at(x) for x in range(n+1)]
        diff = sum((-1)**(n-k)*comb(n,k)*z for k,z in enumerate(values))
        assert diff == -2*factorial(n)*m*(2*m-1)*tr(mul(P,P)) < 0
print("Constant-link exception and matrix obstruction examples checked.")
