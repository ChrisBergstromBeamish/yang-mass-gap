"""Run python -B check_spatial.py beside check_geometry.py (Python 3.10+).

Finite diagnostics for two slots of a joint profile on the 16D geometry.
All angles, spatial probes and the spin circuit are fixed before choosing
coefficients. These checks do not establish a universal selection rule.
"""
from cmath import exp, phase
from contextlib import redirect_stdout
from dataclasses import replace
from fractions import Fraction as F
from io import StringIO
from itertools import product
from math import cos, pi, sqrt

with redirect_stdout(StringIO()):
    import check_geometry as g  # Also runs the baseline assertions.


def at_time(point, t):
    return replace(point, X=point.X[:3] + (t,))


def spin_point(p, degrees):
    z = exp(1j * degrees * pi / 180)
    return replace(p, S=g.mult(g.diag(z, z.conjugate()), p.S))


def flip(k):
    return tuple(-v for v in k)


def spatial(p, k):
    return sum(x * v for x, v in zip(p.X[:3], k, strict=True))


def wave(p, spectator, n, kind, k):
    return g.joint(p, spectator, n, kind) * exp(1j * spatial(p, k))


def test_turn():
    # k and -k are distinct directions only for nonzero k. A turn exchanges
    # the two spatial basis states, never projecting their coefficients.
    k = (1.25, -.25, 1.75)
    assert flip(k) != k and flip(flip(k)) == k
    assert flip((0, 0, 0)) == (0, 0, 0)
    theta = .111
    for n, kind in [(-3, 'form'), (0, 'form'), (-1, 'triplet'), (2, 'triplet')]:
        for t, x in product((0, .17, .43), (-.4, 0, .6)):
            p = replace(g.P, X=(x, *g.P.X[1:3], t))
            b = at_time(g.B, t)
            y = g.joint(p, b, n, kind)
            outgoing, incoming = (wave(p, b, n, kind, d) for d in (k, flip(k)))
            assert abs(y) > g.eps and g.close(abs(outgoing), abs(incoming))
            assert g.close(outgoing + incoming, 2 * y * cos(spatial(p, k)))
            shifted = replace(p, z=p.z * exp(1j * theta))
            for d, old in ((k, outgoing), (flip(k), incoming)):
                new = wave(shifted, b, n, kind, d)
                assert g.close(phase(new / old) / theta, n)
                assert g.close(phase(new.conjugate() / old.conjugate()) / theta, -n)
                # Compare right spin and color weights of the coefficient.
                # For forms, the spin coframe contributes -2 separately.
                s1 = replace(p, S=g.mult(p.S, g.diag(exp(1j*theta), exp(-1j*theta))))
                c1 = replace(p, U=g.scale(p.U, g.w))
                assert g.close(wave(s1, b, n, kind, d), old * exp(-1j*theta))
                assert g.close(wave(c1, b, n, kind, d), old * (g.w if kind == 'triplet' else 1))
                for (a1, b1), (a2, b2) in product(g.H, repeat=2):
                    transformed = wave(g.right(p, a1, b1), g.right(b, a2, b2), n, kind, d)
                    pullback = g.w**(-2*b1) if kind == 'form' else 1
                    assert g.close(transformed * pullback, old)
        print(f"Spatial turn n={n:+d} -> {n:+d}, Q/e={F(n, 3)} per grain. "
              f"Conjugation gives n={-n:+d}.")
    assert all(not g.ok(-n, -1, 1) for n in (-1, 2))
    print("Both k signs pass 9 x 9 linked returns with fixed spin and color. "
          "Flipping n alone fails for both triplets.")


def test_orbit():
    # Preassigned S_0 = g.S, with second column (1,1)/sqrt(2). Fix the
    # left diagonal orbit including its origin before the test profiles.
    samples = tuple(spin_point(g.P, i) for i in range(360))
    cases = [(1, 1, [90, 270]), (1, 1j, [135, 315]), (1, 0, []),
             (0, 1, []), (2, 1, []), (0, 0, [])]
    for a, b, expected in cases:
        for n, t in product((-1, 2), (0, .17, .43)):
            spectator = at_time(g.B, t)
            vals = []
            for point in samples:
                p = at_time(point, t)
                factor = g.joint(p, spectator, n, 'neutral_basis') * p.U[0][0]
                assert abs(factor) > g.eps
                vals.append(factor * (a*p.S[0][1] + b*p.S[1][1]))
            peak = max(map(abs, vals))
            # An identically zero restriction has no isolated nodes.
            nodes = [i for i,v in enumerate(vals) if g.close(v)] if peak > g.eps else []
            assert nodes == expected
            assert (peak > g.eps) == (abs(a) + abs(b) > 0)
            assert bool(nodes) == (abs(a) == abs(b) > 0)
        if peak > g.eps:
            # Post-hoc choice: every nonzero linear combination has a zero
            # somewhere in SU(2), even one travelling on the fixed circuit.
            r = sqrt(abs(a)**2 + abs(b)**2)
            v, u = -b/r, a/r
            other = ((u.conjugate(), v), (-v.conjugate(), u))
            assert g.special(other) and g.close(a*other[0][1] + b*other[1][1])
        result = f"nodes {nodes} degrees" if nodes else (
            "zero profile rejected" if peak <= g.eps else "no nodes")
        print(f"Fixed spin orbit (a,b)=({a},{b}) for n=-1,+2 gives {result}.")
    print("Every nonzero control has a zero somewhere on SU(2). "
          "The choice of circuit matters.")


def test_return_controls():
    # At the identity base point no nonzero restriction has a node.
    for a,b in ((1,1), (1,1j), (1,0), (0,1), (2,1), (0,0)):
        for alpha in range(360):
            t=exp(1j*alpha*pi/180)
            S=g.diag(t,t.conjugate())
            assert g.special(S)
            val=a*S[0][1] + b*S[1][1]
            assert g.close(abs(val),abs(b))
            right=g.mult(g.S,S)
            orig=a*g.S[0][1]+b*g.S[1][1]
            moved=a*right[0][1]+b*right[1][1]
            assert g.close(moved,orig*t.conjugate())
    y=g.joint(g.P,g.B,-1,'triplet')
    assert abs(y)>g.eps and not g.close(-y,y) and g.close(-(-y),y)
    # An instantaneous cancellation need not stay at a fixed angle.
    for t in (0, .2, .9):
        node=pi/2+t/2
        val=lambda alpha:exp(1j*alpha)+exp(1j*(t-alpha))
        assert g.close(val(node))
        assert g.close(val(pi/2))==(t==0)
    print("Identity start rejects all tested doublets. Right turns give one common phase.")
    print("Two phase reversals close together and fail separately. Relative phase drift moves nodes.")


def test_copies():
    for n, r in product((-3, 0, 3), (-1, 1)):
        counts = [len(g.rows(n, 1, 0, p=weights, r=twist))
                  for weights, twist in (((0,), 0), ((0,), r),
                                         (g.directions, 0), (g.directions, r))]
        assert counts == [0, 1, 2, 3]
    print("Colorless spin-1/2 copies per n=-3,0,+3 (either phase sign) "
          "are 0 baseline, 1 phase, 2 directions, 3 both. No generation identification.")


def test_target():
    # External comparison only. Use central MS-bar inputs at 2 GeV,
    # in MeV with C=1. Delta shifts the squared energy in this test.
    mu, md = F('2.16'), F('4.70')
    target = md**2 - mu**2
    assert target == F('17.4244')
    cap = F('.511')**2 / 3
    for s, u in product(map(F, ('1/7', '1', '23/2')), map(F, ('1/11', '1', '13/4'))):
        up = g.d1(2, 1, 1, s, u, -1)
        down = g.d1(-1, 1, 1, s, u, -1)
        assert up - down == F(1, 3)
        # Conditional only: extend scalar D1 unchanged to a lepton sector
        # admitting n=-3, j=1/2. The untwisted scalar sector has no such row.
        assert not g.rows(-3, 1, 0)
        electron_factor = 1 + 1/(12*s**2)
        e0_sq = F('.511')**2 / electron_factor
        split = e0_sq * (up - down)
        assert 0 < split < cap
        correction = (md**2 - e0_sq*down) - (mu**2 - e0_sq*up)
        assert correction == target + split
        assert correction / split > 1 + target / cap > 201
    print("Central MS-bar inputs (2 GeV) give Delta_d - Delta_u = 17.4244 MeV^2 + g, "
          "g = E0^2/3.")
    print("If a free electron obeys that same law with rest energy <= 0.511 MeV, "
          "g < (0.511 MeV)^2 / 3 and the central correction exceeds 201 g.")
    print("These are conditional comparison targets. No masses or survival probabilities predicted.")


if __name__ == '__main__':
    test_turn()
    test_orbit()
    test_return_controls()
    test_copies()
    test_target()
