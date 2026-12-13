"""Return multiplicities, derivative bounds and an exact two-matrix example.

Run with Python 3. Energies are in eV throughout. Standard library only.
"""
from fractions import Fraction as F
from itertools import product
from math import pi, sqrt


def rows(twice_spin, n, characters):
    # A pair (a,b) means F(gh_i) = zeta^a F(g) or zeta^b F(g).
    return [k for a, b in characters
            for k in range(-twice_spin, twice_spin + 1, 2)
            if (k + a) % 3 == (n + b) % 3 == 0]


chars = list(product(range(3), repeat=2))
for rank in range(5):
    for labels in product(chars, repeat=rank):
        expected = labels.count((2, 0)) + labels.count((1, 0))
        for n in (0, -3):
            kept = rows(1, n, labels)
            assert len(kept) == expected <= rank
            assert len({n*k for k in kept}) <= (1 if n == 0 else 2)
for n in (0, -3):
    assert sorted(rows(1, n, [(a, 0) for a in range(3)])) == [-1, 1]
    for twice_spin in (1, 3):
        assert rows(twice_spin, n, [(2, 0)]*3) == [1]*3

charged = [F(t)*10**6 for t in ('.51099895069', '105.6583755', '1776.93')]
electron, muon, tau = charged
eps = F(1)
neutral_floor = (tau - electron) / 2
condition = ((tau - eps)/(electron + eps))**2
assert F('888.2') < neutral_floor/10**6 < F('888.21')
assert condition > 12000000
hc_bar = 6.62607015e-34 * 299792458 * 1e9 / (2*pi*1.602176634e-19)
assert 139 < hc_bar/sqrt(2) < 140
spin = [j*(j+1) - .25 for j in (.5, 1.5)]
assert spin == [.5, 3.5] and spin[1]/spin[0] == 7

# Fraction arithmetic keeps tiny neutral terms in sums with the tau square.
indices = range(3)
def matrix(entry):
    return tuple(tuple(entry(i, j) for j in indices) for i in indices)


def diagonal(values):
    return matrix(lambda i, j: values[i] if i == j else F(0))


def multiply(a, b):
    return matrix(lambda i, j: sum(a[i][k]*b[k][j] for k in indices))


def combine(a, b, c=1):
    return matrix(lambda i, j: a[i][j] + c*b[i][j])


def positive(a):
    # Sylvester's criterion for a real symmetric matrix.
    assert a == tuple(zip(*a))
    (p, q, r), (_, s, t), (_, _, u) = a
    return (p > 0 and p*s > q*q and
            p*s*u + 2*q*r*t - p*t*t - s*r*r - u*q*q > 0)


# One arbitrary orthogonal relative basis, not a fit to weak transitions.
V = matrix(lambda i, j: F(((1,2,2), (2,1,-2), (2,-2,1))[i][j], 3))
VT = tuple(zip(*V))
I = diagonal([F(1)]*3)
assert multiply(VT, V) == I
Z = diagonal([e*e for e in charged])
for offsets in (['0', '.00007537', '.002511'],
                ['.00240763', '.002483', '0']):
    # Illustrative lightest energy of 0.01 eV in either ordering.
    D = diagonal([F('.01')**2 + F(s) for s in offsets])
    X = multiply(multiply(V, D), VT)
    Y = combine(Z, X, -1)
    assert positive(X) and positive(Y) and positive(combine(I, X, -1))
    assert multiply(X, Y) != multiply(Y, X)
    assert multiply(multiply(VT, X), V) == D
    assert combine(X, Y) == Z
    assert combine(Y, X, 5) == combine(Z, X, 4)
    assert 2*eps**2/electron < F('3.92e-6')

print('Neutral floor (MeV), electric condition bound',
      float(neutral_floor/10**6), float(condition))
print('Both matrix examples pass. Charged partner gap bound (eV)',
      float(2*eps**2/electron))