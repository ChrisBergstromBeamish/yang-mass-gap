"""Exact charge, anomaly, centre and state checks for Article 4.6."""

from fractions import Fraction as F
from itertools import product


h = F(1, 2)


def family(q, ell, r=None):
    # Input fields, before conjugation. Each value is
    # (colour dimension, weak dimension, hypercharge, +1 for L or -1 for R).
    fields = {
        "Q": (3, 2, q, 1),
        "L": (1, 2, ell, 1),
        "u": (3, 1, q + h, -1),
        "d": (3, 1, q - h, -1),
        "e": (1, 1, ell - h, -1),
    }
    if r is not None:
        fields["N"] = (1, 1, r, -1)
    return fields


def anomalies(fields):
    # Convert every RH field to a left-handed conjugate. Use unit
    # fundamental indices for the mixed non-Abelian coefficients.
    colour3 = colour2Y = weak2Y = gravity = cubic = doublets = 0
    for colour, weak, hypercharge, sign in fields.values():
        y = sign * hypercharge
        if colour == 3:
            colour3 += sign * weak
            colour2Y += weak * y
        if weak == 2:
            weak2Y += colour * y
            doublets += colour
        gravity += colour * weak * y
        cubic += colour * weak * y**3
    return colour3, colour2Y, weak2Y, gravity, cubic, doublets % 2


# A polynomial of degree at most three in each variable is fixed by its
# values on a Cartesian grid of four distinct points per variable.
grid = (-1, 0, h, 1)
for q, ell, r in product(grid, grid, grid):
    weak = 3*q + ell
    cubic = (ell + h)**3 - 6*h**2*weak - r**3
    assert anomalies(family(q, ell, r)) == (
        0, 0, weak, ell + h - r, cubic, 0)
    if r == 0:
        assert anomalies(family(q, ell)) == anomalies(family(q, ell, r))

# Minimal spectrum from mixed gravity and SU(2)^2 Y cancellation.
ell = -h
q = -ell / 3
minimal = family(q, ell)
dirac = family(q, ell, 0)
assert anomalies(minimal) == anomalies(dirac) == (0,)*6

# Let the active lepton count differ from the three quark copies. At
# positive count the gravity sum fixes ell = -h. The weak sum then
# fixes q = count/18, before imposing the integer colour-centre test.
allowed = []
for count in range(1, 12):
    candidate = family(F(count, 18), -h)
    copies = {(name, i): row for name, row in candidate.items()
              for i in range(3 if row[0] == 3 else count)}
    assert anomalies(copies)[2:5] == (0, 0, 0)
    upper = 3*(candidate["Q"][2] + h)
    if (upper + 1) % 3 == 0:
        allowed.append(count)
        assert anomalies(copies) == (0,)*6
assert allowed == [3]

weights = {"Q": (2, -1), "L": (0, -3), "u": (2,), "d": (-1,),
           "e": (-3,), "N": (0,), "H": (3, 0)}
for name, (colour, weak, Y, _) in (dirac | {"H": (1, 2, h, 0)}).items():
    triality = int(colour == 3)
    parity = int(weak == 2)
    centre = 2*triality + 3*parity + 6*Y  # phase in sixths of a turn
    assert (6*Y).denominator == 1 and centre % 6 == 0
    t3 = (h, -h) if weak == 2 else (0,)
    n = tuple(3*(m + Y) for m in t3)
    assert n == weights[name]
    for charge in n:
        assert (centre - 2*(triality + charge)) % 6 == 0
        assert (triality + charge) % 3 == 0

# Allow r to vary. With the circle fixed the integer 2*epsilon labels
# the possibilities. Check one complete set of residues modulo six.
for eps in [F(k, 2) for k in range(6)] + [F(1, 7), F(-5, 9), F(3)]:
    shifted = family(q + eps/3, ell - eps, -eps)
    assert anomalies(shifted) == (0,)*6
    shifts = []
    for name, (colour, _, Y, _) in shifted.items():
        delta = Y - dirac[name][2]
        assert delta == eps * (F(1, 3) if colour == 3 else -1)
        shifts.append(6*delta)
    assert all(d % 1 == 0 for d in shifts) == (2*eps % 1 == 0)
    assert all(d % 6 == 0 for d in shifts) == (eps % 3 == 0)

# Two independent counts before and after weak symmetry breaking.
bosons = 2*(8 + 3 + 1) + 4
assert bosons == 2*(1 + 8) + 3*3 + 1 == 28
for kind, fields, spins, total in (
        ("Majorana", minimal, 2, 118), ("Dirac", dirac, 4, 124)):
    weyl = sum(c*w for c, w, _, _ in fields.values())
    fermions = 2 * 3 * weyl
    assert fermions == 6*3*4 + 3*4 + 3*spins
    assert bosons + fermions == total
    print(f"{kind}: {weyl} Weyl components per family, "
          f"{bosons} boson + {fermions} fermion states = {total}")
print("Anomalies, electric charges and centre phases verified.")
