"""Finite checks for granularity.md. Run with Python 3.10+ and the standard library.

These tests check algebra and the example. The form and spectral arguments are
proved in the appendix, outside this script.
"""
from fractions import Fraction as F
from itertools import combinations, permutations
from math import exp, pi, sqrt


def verify_identity():
    # Polynomial numerator after clearing 3 (1+s) (1+4s).
    left = (3 + 0 - 2, 3 + 3 - 10, 0 + 12 - 8)
    assert left == (1, -4, 4)
    for s in [F(0), F(1, 2), F(10000)] + [F(i, 31) for i in range(300)]:
        a = 1 / (1 + 4 * s) + s / (1 + s) - F(2, 3)
        assert a == (1 - 2 * s) ** 2 / (3 * (1 + s) * (1 + 4 * s)) >= 0


def fixed_point_free(p):
    return all(i != j for i, j in enumerate(p))


def verify_graph(n):
    labels = range(n)
    # Arbitrary symmetric positive rational overlaps exercise the row bounds.
    h = [[F(1, 1 + (i - j) ** 2) for j in labels] for i in labels]
    sums = [sum(row) - 1 for row in h]
    states = {p for p in permutations(labels) if fixed_point_free(p)}
    images, entries = set(), {}
    for p in states:
        for i in labels:
            q = list(p) + [p[i]]
            q[i] = n
            assert fixed_point_free(q) and tuple(q) not in images
            images.add(tuple(q))
            restored = q[:-1]
            restored[restored.index(n)] = q[n]
            assert tuple(restored) == p
        row = F(0)
        for i, j in combinations(labels, 2):
            q = list(p)
            q[i], q[j] = q[j], q[i]
            q = tuple(q)
            if q in states:
                value = h[i][j] / (1 + sums[i] + sums[j])
                entries[p, q] = value
                row += value
        assert row <= F(n, 2)
    assert all(entries[q, p] == weight for (p, q), weight in entries.items())
    assert len(images) == n * len(states)
    return len(states), len(images), len(entries)


def gaussian_mean(function):
    # Radial midpoint integration in units of the Gaussian width.
    step = 1 / 2048
    total = 0.0
    for i in range(10 * 2048):
        r = (i + 0.5) * step
        total += r * r * exp(-r * r) * function(r)
    return total * step * 4 / sqrt(pi)


def verify_example():
    J, g, b = 4, F(1, 20), F(1, 20)
    d = F(2, 3) * min(4, J)
    loss = 2 * g + b / 2
    lower = 2 * (d - loss)
    essential = min(2 * J, 3 * (d - loss)) - 2 * g
    assert (lower, essential) == (F(61, 12), F(301, 40))
    # pi > 3, sqrt(3) > 12/7 and sqrt(4/5) > 8/9 certify separation.
    assert F(12, 7) ** 2 < 3 and F(8, 9) ** 2 < F(4, 5)
    upper = 8 / F(12, 7) + 8 * (1 - F(4, 5) * F(8, 9))
    assert upper < 7 < essential
    trial = 8 / sqrt(pi) + 8 * (1 - 0.8 ** 1.5)
    numeric = gaussian_mean(lambda r: 4 * r + 8 * (1 - exp(-r * r / 4)))
    assert abs(numeric - trial) < 1e-10 and lower < trial < upper
    print(f"Gap >= {lower}, trial {trial:.10f}, rest essential edge >= {essential} (units hbar c/R)")
    print(f"Radial quadrature {numeric:.10f}, rational trial bound < {upper}")


if __name__ == "__main__":
    verify_identity()
    print("n   permutations   insertion images   directed reconnections")
    for n in range(2, 7):
        print(n, *verify_graph(n))
    verify_example()
    print("Finite algebra, graph and example checks passed.")
