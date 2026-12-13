"""Twelve-direction lepton calculation. Run with ordinary Python 3."""
from cmath import exp
from math import pi, sqrt
from random import Random


def matrix(d, entry):
    return [[entry(i, j) for j in range(d)] for i in range(d)]


def scale(a, x):
    return [[a * z for z in row] for row in x]


def add(x, y):
    return matrix(len(x), lambda i, j: x[i][j] + y[i][j])


def mul(x, y):
    d = len(x)
    return matrix(d, lambda i, j: sum(x[i][t]*y[t][j] for t in range(d)))


def trace(x):
    return sum(x[i][i] for i in range(len(x)))


def adj(x):
    return matrix(len(x), lambda i, j: x[j][i].conjugate())


def equal(x, y):
    assert len(x) == len(y)
    return all(abs(a-b) < 1e-10 for r, s in zip(x, y) for a, b in zip(r, s))


def diagonal(values):
    return matrix(len(values), lambda i, j: values[i] if i == j else 0)


def mixing(d, a, b):
    u = matrix(d, lambda i, j: int(i == a and j == b))
    return [scale(.5, add(u, adj(u))), scale(.5j, add(adj(u), scale(-1, u)))]


I = diagonal([1, 1])
S = mixing(2, 0, 1) + [diagonal([.5, -.5])]
C = (mixing(3, 0, 1) + [diagonal([.5, -.5, 0])] + mixing(3, 0, 2)
     + mixing(3, 1, 2) + [scale(1/(2*sqrt(3)), diagonal([1, 1, -2]))])
assert len(S) == 3 and len(C) == 8
for basis in (S, C):
    for i, x in enumerate(basis):
        assert equal(x, adj(x)) and abs(trace(x)) < 1e-14
        for j, y in enumerate(basis):
            assert abs(2*trace(mul(x, y)) - int(i == j)) < 1e-14
for i, x in enumerate(S):
    for j, y in enumerate(S):
        assert equal(add(mul(x, y), mul(y, x)), scale(.5*(i == j), I))
assert equal(mul(S[0], S[1]), scale(.5j, S[2]))

# Check ordered noncommuting spin legs ending at each first-return power.
z = exp(2j*pi/3)
U, V = [scale(2j, x) for x in S[:2]]
assert not equal(mul(U, V), mul(V, U))
for n in (-3, 0):
    for phase, expected in [(0, []), (1, [1])]:
        keep = []
        for i, k in enumerate([1, -1]):
            ok = True
            for r in range(3):
                end = diagonal([z**r, z**(-r)])
                last = mul(adj(mul(U, V)), end)
                total = mul(U, mul(V, last))
                assert equal(total, end)
                for p in range(3):
                    factor = adj(total)[i][i] * z**(-n*p)
                    assert abs(factor - z**(-k*r-n*p)) < 1e-12
                    ok &= abs(factor - z**(-phase*r)) < 1e-12
            if ok:
                keep.append(k)
        assert keep == expected


def check(M, n):
    # SU(3) singlet realized by det(U) = 1. Its generators are tr(C_i).
    T = S + [scale(trace(x), I) for x in C] + [scale(n, I)]
    assert len(T) == 12
    K = scale(0, I)
    for i, x in enumerate(T):
        for j, y in enumerate(T):
            K = add(K, scale(M[i][j], mul(adj(x), y)))
    base = sum(M[i][i] for i in range(3))/4 + n*n*M[11][11]
    assert equal(K, diagonal([base + k*n*M[2][11] for k in (1, -1)]))
    return tuple(K[i][i].real for i in range(2))


def outer(y):
    return matrix(12, lambda i, j: y[i]*y[j])


unit = diagonal([1]*12)
y = [0, 0, 1] + [1]*8 + [1/3]
M = add(unit, outer(y))
for n, target in [(0, (1, 1)), (-3, (10, 12))]:
    result = check(M, n)
    assert all(abs(a-b) < 1e-12 for a, b in zip(result, target))
    print("n =", n, "R^2 kappa^2 at k = +1, -1:", result)

# Reproducible positive inverse metrics with dense ten-dimensional blocks.
rng = Random(43)
for _ in range(32):
    M = diagonal([rng.uniform(.1, 2)]*2 + [1]*10)
    for _ in range(10):
        M = add(M, outer([0, 0] + [rng.uniform(-2, 2) for _ in range(10)]))
    for n in (-3, 0, 3):
        check(M, n)
print("All generator, return and mixed-metric checks passed.")