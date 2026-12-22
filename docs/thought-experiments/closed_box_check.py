"""The closed-surface check of the two-particle thought experiment, step by step, in exact arithmetic.

Run: python -I -B -X utf8 closed_box_check.py > closed_box_check_output.txt

The setup is the author's card on the page "Start here" (the published page "Requirements of a Theory of
General Relativity", 9 December 2026): two particles A and B inside a closed surface that nothing crosses,
Y apart, at rest, with the potential energy U(R) = -k/R at the distance R, and k/Y = 100 joules. A hand
inside the surface moves them. Each move is eps*Y with eps = 1/100.
  Step 1: A moves eps*Y away from B (B at rest).
  Step 2: right away, B moves eps*Y towards A.
  Step 3: nothing moves until the news of both moves has arrived (the delayed law) or at once (the at-once law).
Two laws for what acts on B during step 2:
  at once: B feels A where A is (distance from (1 + eps)Y down to Y);
  delayed: B feels A where A was before step 1 (distance felt from Y down to (1 - eps)Y), valid while no news of
           step 1 has reached B (each move slower than light: eps < 1/3).
The energy inside the surface is the hand's energy plus the energy of where A and B are, U(true distance) (H2),
plus their kinetic energy (zero at every stop: each move starts and ends at rest).
Every value is exact (fractions); decimals are printed to 30 significant digits with mpmath.
"""
from fractions import Fraction as Fr

import mpmath

mpmath.mp.dps = 40

kY = Fr(100)          # k/Y in joules
eps = Fr(1, 100)      # each move, as a share of Y


def U(r):
    """Potential energy at the distance r*Y, in joules: -k/(rY) = -(k/Y)/r."""
    return -kY / r


def show(x):
    return mpmath.nstr(mpmath.mpf(x.numerator) / x.denominator, 30)


put_in = U(1 + eps) - U(1)                       # step 1, both laws
out_at_once = U(1 + eps) - U(1)                  # step 2, at once: (1 + eps)Y -> Y
out_delayed = U(1) - U(1 - eps)                  # step 2, delayed: felt Y -> (1 - eps)Y
diff_delayed = out_delayed - put_in

print("Closed-surface check, two particles (k/Y = 100 J, eps = 1/100)")
print()
print("General forms (checked exactly here):")
assert put_in == kY * eps / (1 + eps)
assert out_delayed == kY * eps / (1 - eps)
assert diff_delayed == kY * 2 * eps**2 / (1 - eps**2)
print("  put in (step 1)              = (k/Y) eps/(1 + eps)   =", put_in, "=", show(put_in), "J")
print("  taken out at once (step 2)   = (k/Y) eps/(1 + eps)   =", out_at_once, "=", show(out_at_once), "J")
print("  taken out delayed (step 2)   = (k/Y) eps/(1 - eps)   =", out_delayed, "=", show(out_delayed), "J")
print("  delayed: taken out - put in  = (k/Y) 2eps^2/(1-eps^2) =", diff_delayed, "=", show(diff_delayed), "J")
print("  mirror-image moves as well (twice)                   =", 2 * diff_delayed, "=", show(2 * diff_delayed), "J")
print()

# The energy inside, step by step, as a change from the start (hand + where A and B are; at rest at each stop)
rows = []
U0 = U(1)
# start
rows.append(("start", Fr(0), Fr(0), Fr(0), Fr(0), Fr(0)))
# after step 1: true distance (1 + eps)Y
where1 = U(1 + eps) - U0
hand1 = -put_in
rows.append(("after step 1", where1, hand1, hand1 + where1, hand1, hand1 + where1))
# after step 2: true distance Y in both laws
where2 = U(1) - U0
hand2_once = hand1 + out_at_once
hand2_del = hand1 + out_delayed
rows.append(("after step 2", where2, hand2_once, hand2_once + where2, hand2_del, hand2_del + where2))
# after step 3: nothing moves
rows.append(("after step 3", where2, hand2_once, hand2_once + where2, hand2_del, hand2_del + where2))

print("Step by step, every value a change from the start, in joules:")
print("  columns: where A and B are | hand, at once | energy inside, at once | hand, delayed | energy inside, delayed")
for name, w, ho, io, hd, idl in rows:
    print("  %-13s %s" % (name, " | ".join(str(v) for v in (w, ho, io, hd, idl))))
    print("  %-13s %s" % ("", " | ".join(show(v) for v in (w, ho, io, hd, idl))))
assert all(r[3] == 0 for r in rows), "at once: the energy inside must never change"
assert rows[-1][5] == diff_delayed
print("  at once: the energy inside is the same at every step (checked).")
print("  delayed: the energy inside grows by", diff_delayed, "J in step 2, with nothing crossing the surface.")
print()

# The forces at the end of step 2 under the delayed law, as shares of the force at Y
fA = 1 / (1 + eps) ** 2     # A feels B where it was: (1 + eps)Y from A
fB = 1 / (1 - eps) ** 2     # B feels A where it was: (1 - eps)Y from B
print("Delayed law, end of step 2 (A and B Y apart):")
print("  force on A / force at Y =", fA, "=", show(fA))
print("  force on B / force at Y =", fB, "=", show(fB))
print()

# The range of eps
print("The formula holds for 0 < eps < 1. The experiment needs each move, slower than light, to end before any")
print("news of the other's move reaches it: two moves of eps*Y each take more than 2 eps Y/C, and the news of")
print("step 1 needs (1 - eps)Y/C to reach B's path, so 2 eps < 1 - eps, eps < 1/3. Here eps =", eps)
assert 2 * eps < 1 - eps
print()

# The animation's clock (the author's card): does B's move end before any news of step 1 reaches it?
CP = Fr(80)      # px per second: the speed of light on the animation's clock
YPX = Fr(500)    # Y in px
DRAW = Fr(10)    # moves drawn ten times larger
TM = Fr(3, 2)    # each move lasts 1.5 s
t_light_nature = (1 - eps) * YPX / CP            # 0.99Y, from A's place at the start of step 1 to B's path
t_light_drawn = (1 - eps * DRAW) * YPX / CP      # with the moves drawn ten times larger
t_B_done = 2 * TM                                # B's move ends 3 s after step 1 begins
print("The animation's clock:")
print("  light needs", t_light_nature, "=", show(t_light_nature), "s to cross 0.99Y (moves as in nature)")
print("  light needs", t_light_drawn, "=", show(t_light_drawn), "s with the moves drawn ten times larger")
print("  B's move ends", t_B_done, "s after step 1 begins")
assert t_B_done < t_light_drawn < t_light_nature
print("  so at every moment of step 2, B feels A where it was before step 1 (checked).")
