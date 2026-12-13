"""Reproduce the boson profile counts, energy test and current algebra.

Use Python 3.10+ with assertions enabled. Only the standard library is used.
Finite examples check the analytic formulas. They do not establish a gauge theory.
"""
from fractions import Fraction as Q
from math import isclose, sqrt
from random import Random


def copies(j, a, b, n):
    """Integral spin j and SU(3) Dynkin labels (a,b)."""
    dim = (a+1)*(b+1)*(a+b+2)//2
    good = [k for k in range(-2*j, 2*j+1, 2)
            if (k+a-b) % 3 == (n+a-b) % 3 == 0]
    return good, len(good)*dim


for n in (0, -3, 3):
    assert copies(1, 0, 0, n) == ([0], 1)
    assert copies(0, 0, 0, n) == ([0], 1)
assert copies(1, 1, 1, 0) == ([0], 8)
assert 3*8*copies(1, 1, 1, 0)[1] == 192
delta = Q("80.3625")**2 - Q("91.1879")**2
assert round(delta) == -1857


def inner(a, b):
    return sum(x.conjugate()*y for x, y in zip(a, b))


def comm(a, b):
    # Row-major 3 x 3 matrices.
    return [sum(a[3*i+k]*b[3*k+j]-b[3*i+k]*a[3*k+j] for k in range(3))
            for i in range(3) for j in range(3)]


def positive(matrix):
    """Check positive pivots of a Hermitian Gram matrix."""
    a = [row[:] for row in matrix]
    for k in range(len(a)):
        pivot = a[k][k]
        assert abs(pivot.imag) < 1e-10 and pivot.real > 1e-10
        for i in range(k+1, len(a)):
            for j in range(k+1, len(a)):
                a[i][j] -= a[i][k]*a[k][j]/pivot


# Colour generators with 2 tr(t_a t_b)=delta_ab.
colour = [[.5,0,0, 0,-.5,0, 0,0,0],
          [x/(2*sqrt(3)) for x in [1,0,0, 0,1,0, 0,0,-2]]]
for i, j in ((0,1), (0,2), (1,2)):
    for z in (.5, -.5j):
        h = [0]*9
        h[3*i+j], h[3*j+i] = z, z.conjugate()
        colour.append(h)
for i, a in enumerate(colour):
    for j, b in enumerate(colour):
        assert abs(2*inner(a,b)-(i == j)) < 1e-12
        ab = comm(a,b)
        assert abs(sum(abs(2*inner(h,ab))**2 for h in colour)-2*inner(ab,ab)) < 1e-12


def check_metric(rng):
    # A frame of covector contractions has two transverse rows and ten
    # mixed rows in the order spin axis, eight colours, electric angle.
    # Its Gram matrix is a positive, generally non-diagonal inverse metric.
    alpha = rng.uniform(.2, 4)
    mixed = [[rng.uniform(-.8,.8) if j > i else float(j == i)*rng.uniform(.6,1.8)
              for j in range(10)] for i in range(10)]
    mee = sum(row[-1]**2 for row in mixed)
    # Spin 1 on m=0. T1,T2 each give a unit norm and T3 gives zero.
    t1 = [1/sqrt(2), 0, 1/sqrt(2)]
    t2 = [-1j/sqrt(2), 0, 1j/sqrt(2)]
    t3 = [0, 0, 0]
    transverse = alpha*(inner(t1,t1)+inner(t2,t2)).real

    def singlet(n):
        return transverse + sum(sum(abs(row[0]*t3[j] + n*row[-1]*(j == 1))**2
                                    for j in range(3)) for row in mixed)

    assert isclose(singlet(0), 2*alpha)
    assert isclose(singlet(-3), singlet(3))
    assert isclose(singlet(3)-singlet(0), 9*mee) and mee > 0
    # On the octet the excess over 2 alpha is the Gram matrix of the
    # colour commutators. Check all eight positive pivots.
    derivatives = [[] for _ in colour]
    for row in mixed:
        C = [sum(row[j+1]*colour[j][k] for j in range(8)) for k in range(9)]
        for out, h in zip(derivatives, colour):
            out.extend(comm(C, h))
    positive([[2*inner(a,b) for b in derivatives] for a in derivatives])


rng = Random(962)
for _ in range(15):
    check_metric(rng)


def parity(n):
    return 1 if n % 2 == 0 else -1


def charge(n):
    return Q(n, 3)


def check_tower(s):
    # s=1 for matter and s=-1 for reversed parity, e.g. scalar doublet.
    # Work on the infinite basis, with no artificial endpoints.
    def t3(n):
        return Q(s*parity(n), 2)

    def raise_amp(n):
        return int(t3(n) < 0)

    def lower_amp(n):
        return raise_amp(n-3)

    for n in range(-48, 49):
        assert parity(n+3) == -parity(n)
        up, down = raise_amp(n), lower_amp(n)
        assert up*raise_amp(n+3) == down*lower_amp(n-3) == 0
        pm, mp = down*raise_amp(n-3), up*lower_amp(n+3)
        assert pm+mp == 1 and pm-mp == 2*t3(n)
        assert (t3(n+3)-t3(n))*up == up
        assert (t3(n-3)-t3(n))*down == -down
        assert charge(n+3)-charge(n) == 1
        if up:
            assert charge(n+3)-t3(n+3) == charge(n)-t3(n)
        if s == -1:
            assert t3(-n) == -Q(parity(n), 2)
    if s == 1:
        for r in range(-10,11):
            assert 9*(Q(1,6)+2*r) + 3*(-Q(1,2)+2*r) == 24*r
            for n, Y in ((-1+6*r, Q(1,6)+2*r), (-3+6*r, -Q(1,2)+2*r)):
                assert raise_amp(n) == lower_amp(n+3) == 1
                assert charge(n)-t3(n) == charge(n+3)-t3(n+3) == Y
    else:
        assert raise_amp(0) == lower_amp(3) == 1
        assert charge(0)-t3(0) == charge(3)-t3(3) == Q(1,2)
        assert 3**2-0**2 == 9  # [electric Laplacian,T+] on the constant.


check_tower(1)
check_tower(-1)
print("Spin-one copies: neutral singlet 1, each charged singlet 1, octet 8.")
print("W squared minus Z squared, GeV^2:", float(delta), "versus positive scalar prediction.")
print("Passed 15 mixed metrics, colour algebra, both half-turn rules and hypercharges.")
