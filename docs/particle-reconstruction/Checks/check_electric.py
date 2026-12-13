"""Article 4.6. Check the electric-pair calculation with exact arithmetic.
The proof for all windings uses the inequalities in the article. This script
checks examples, threshold cases, finite multiplicities and a countermodel.
"""
from fractions import Fraction as F


def pair(l):
    return l, l + 3


def winding(l):
    return sum(map(abs, pair(l)))


def d(l):
    return sum(n * n for n in pair(l))


def y(l):
    return F(2*l + 3, 6)


def least(labels, cost=d):
    labels = tuple(labels)
    best = min(map(cost, labels))
    return {l for l in labels if cost(l) == best}


labels = range(-600, 601)
expected = {0: {-3, 0}, 1: {-2}, 2: {-1}}
for l in labels:
    assert d(l - 3) - d(l) == -12*l
    assert d(l + 3) - d(l) == 12*(l + 3)
    assert (winding(l) == 3) == (-3 <= l <= 0)
    assert d(l) == 18*y(l)**2 + F(9, 2)
    conjugate = -l - 3
    assert pair(conjugate) == tuple(-n for n in reversed(pair(l)))
    assert y(conjugate) == -y(l) and d(conjugate) == d(l)
for t in range(3):
    tower = [l for l in labels if l % 3 == t]
    assert least(tower) == least(tower, winding) == expected[t]
assert [d(l) for l in [-4, -1, 2]] == [17, 5, 29]
assert [d(l) for l in [-3, 0]] == [9, 9]
for parity, winners in [(1, (-1,-3)), (0, (-4,0))]:
    for t, winner in zip((2, 0), winners):
        assert least(l for l in labels if l % 3 == t and l % 2 == parity) == {winner}
assert -9*y(-4)/y(0) == 15

# When both lepton orientations use one neutral 11-space, its irreducible
# eight can occur in at most one orientation. The remaining three are trivial.
pairs = {(m, p) for m in range(12) for p in range(12-m)
         if 9*y(-1) + m*y(-3) + p*y(0) == 0}
assert pairs == {(3,0), (4,1), (5,2), (6,3), (7,4)}
invariant = {(a+8*(o == -1), b+8*(o == 1))
             for a in range(4) for b in range(4-a) for o in (-1,0,1)}
assert pairs & invariant == {(3,0)}
print("Minimum pairs and colours checked. Allowed lepton orientations:", pairs & invariant)


def anomalies(l):
    h = y(l)
    right = [h - F(1,2), h + F(1,2)]
    assert right == [F(n,3) for n in pair(l)]
    grav = 2*h - sum(right)
    cube = 2*h**3 - sum(x**3 for x in right)
    assert grav == 0 and cube == -F(3,2)*h
    return h, grav, cube


# Shift quarks by 6k and leptons by -18k. Every such family obeys the
# odd-lower rule, mixed weak, mixed gravitational and cubic anomaly tests.
for k in range(-64,65):
    q, l = -1+6*k, -3-18*k
    assert q % 2 == l % 2 == 1 and (q+1) % 3 == l % 3 == 0
    assert all(9*x + 3*z == 0 for x,z in zip(anomalies(q), anomalies(l)))
    assert (winding(l) == winding(q) == 3) == (k == 0)
print("129 paired towers pass the anomaly tests. Only the central one minimizes winding.")
