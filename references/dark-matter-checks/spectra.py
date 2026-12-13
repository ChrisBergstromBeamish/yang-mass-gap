"""Reproduce 'Can a frequency be dark?' and the unit-ring lab using Python 3.10+.

The calculations concern the stated models, not astronomical observations.
Run with python spectra.py. No external files or third-party packages needed.
"""

from cmath import exp
from fractions import Fraction as F
from itertools import product
from math import pi, sin


def check(condition, explanation):
    if not condition:
        raise AssertionError(explanation)


def determinant(rows):
    (a, b, c), (d, e, f), (g, h, i) = rows
    return a * (e * i - f * h) - b * (d * i - f * g) + c * (d * h - e * g)


def rings():
    lengths = (F(1), F(2), F(3, 2))
    expected = {
        F(1): (1, 2, F(3, 2)),
        F(1, 2): (2, 4, 3),
        F(2): (F(1, 2), 1, F(3, 4)),
        F(3, 2): (F(2, 3), F(4, 3), 1),
    }
    for wavelength, row in expected.items():
        check(tuple(L / wavelength for L in lengths) == row, "Ring table")
    for n in range(1, 301):
        for denominator in range(1, 12):
            f = F(n, denominator)
            common = all((f * L).denominator == 1 for L in lengths)
            check(common == (f % 2 == 0), "Intersection of ring spectra")
    # Equal trip weights. Compute the sum directly and compare with the formula.
    for N, numerator in product(range(2, 31), range(-33, 34)):
        x = F(numerator, 16)
        a = sum(exp(2j * pi * r * x) for r in range(N)) / N
        intensity = (1 if x.denominator == 1 else
                     (sin(pi * N * x) / (N * sin(pi * x))) ** 2)
        check(abs(abs(a) ** 2 - intensity) < 1e-12, "Finite return sum")
    for N, answer in [(10, F(0)), (11, F(1, 121))]:
        check(F(sum((-1)**r for r in range(N)), N)**2 == answer, "Half turn")
    print("Three ring lists, common frequencies and finite return sums passed.")


def returns():
    # Work in Z[zeta] with zeta**2 = -1-zeta.  Count all nine terms.
    def average(k, n, tau):
        counts = [0, 0, 0]
        for r, s in product(range(3), repeat=2):
            counts[(r * (k + tau) + s * (n + tau)) % 3] += 1
        return F(counts[0] - counts[2], 9), F(counts[1] - counts[2], 9)

    for k, n, tau in product(range(-6, 7), range(-9, 10), range(-2, 3)):
        passes = (k + tau) % 3 == 0 and (n + tau) % 3 == 0
        check(average(k, n, tau) == (int(passes), 0), "Nine return phases")
    for n in (-1, 2, 5):
        check(average(-1, n, 1) == (1, 0), "Admitted triplet")
    for k in (-1, 1):
        check(average(k, -3, 0) == (0, 0), "Ordinary scalar singlet")
    for a, b, c in product(range(1, 9), repeat=3):
        d = determinant(((1, 1, 1), (a, b, c), (a*a, b*b, c*c)))
        check(d == (b - a) * (c - a) * (c - b), "Seam mismatch determinant")
    print("Joint return projection, spin rows and three-frequency test passed.")


def recoil():
    def lines(n, m):
        return F(n*n - m*m, 2*n), F(n*n - m*m, 2*m)

    check(lines(2, 1) == (F(3, 4), F(3, 2)), "Recoil example")
    for n in range(2, 121):
        check((n-1)**2 < n*n-n < n*n, "Emission between adjacent squares")
        for m in range(1, n):
            check(m*m < m*m+m < (m+1)**2, "Absorption between adjacent squares")
            out, inc = lines(n, m)
            check((n-out)**2 - out**2 == m*m, "Emission four-momentum")
            check((m+inc)**2 - inc**2 == n*n, "Absorption four-momentum")
            check(F(1, 2) not in (out, inc), "Half-frequency line")
    # In the lab, the photon travels right and the target travels left.
    beta, gamma, f = F(4, 5), F(5, 3), F(1, 2)
    check(gamma**2 * (1-beta**2) == 1, "Boost")
    check(gamma * (1+beta) * f == lines(2, 1)[1], "Doppler shift")
    check((gamma+f)**2 - (-gamma*beta+f)**2 == 4, "Moving-target invariant")
    check((1+f+f)**2 - (f-f)**2 == 4, "Two opposed photons")
    print("Recoil for 7,140 level pairs, boosted target and two photons passed.")


def carts():
    for tick in range(-100, 101):
        d = F(tick, 100)
        K = ((4+d, -1, 0), (-1, 4, -1), (0, -1, 4-d))
        mode = (1, d, -1)
        applied = tuple(sum(x * y for x, y in zip(row, mode)) for row in K)
        check(applied == tuple(4*x for x in mode), "Fixed-frequency eigenvector")
        # Both polynomials have degree <=3. Four values identify them uniquely.
        for lam in (0, 1, 2, 5):
            shifted = [[K[i][j] - lam*(i == j) for j in range(3)] for i in range(3)]
            expected = (4-lam)*((4-lam)**2 - 2 - d*d)
            check(determinant(shifted) == expected, "Characteristic polynomial")
        check(2 + d*d < 16, "Positive squared frequencies")
        norm2 = sum(x*x for x in mode)
        central = mode[1]**2 / norm2
        differential = (mode[0] - mode[2])**2 / (2 * norm2)
        check(central + differential == 1, "Complementary sensor weights")
        check(central == d*d / (2 + d*d), "Middle sensor projection")
        check((central == 0) == (tick == 0), "Exact central null")
        if abs(tick) == 50:
            check(central == F(1, 9), "Half imbalance")
        # A trajectory with y identically zero has y, y'' and y'''' all zero.
        # The rows b, bK and bK^2 then annihilate both position and velocity.
        b = (0, 1, 0)
        bK = K[1]
        bK2 = tuple(sum(bK[i]*K[i][j] for i in range(3)) for j in range(3))
        check(determinant((b, bK, bK2)) == 2*d, "No other invisible trajectory")
    print("Cart modes, stability, sensor weights and visibility passed at 201 settings.")


def lab():
    rho = F(1, 2)
    weights = [rho**(2*j) for j in range(3)]
    check([210*w/sum(weights) for w in weights] == [160, 40, 10], "Time bins")
    # Compute a finite sum and include its analytically summed geometric tail.
    u, N = rho**2, 25
    partial = sum((1-u)*u**j * F(j+1, 2) for j in range(N))
    tail = u**N * (N + 1/(1-u)) / 2
    check(partial + tail == F(2, 3), "Mean outward reach")
    # Three-port Fourier mixer. The column vectors are indexed by route.
    zeta = exp(2j*pi/3)
    mixer = [[zeta**(i*j) / 3**0.5 for j in range(3)] for i in range(3)]
    for j, k in product(range(3), repeat=2):
        overlap = sum(row[j].conjugate()*row[k] for row in mixer)
        check(abs(overlap - (j == k)) < 1e-12, "Unitary mixer")
    for percent in range(101):
        r = percent / 100
        norm = 1 + r**2 + r**4
        recorded = [sum(abs(row[j]*r**j)**2 for j in range(3))/norm for row in mixer]
        check(all(abs(v-1/3) < 1e-12 for v in recorded), "Recorded routes")
        for degrees in range(361):
            q = r * exp(1j*pi*degrees/180)
            p = [abs(row[0]+q*row[1]+q*q*row[2])**2/norm for row in mixer]
            check(abs(sum(p)-1) < 1e-12, "Mixer conservation")
            if percent == 50 and degrees in (0, 180):
                counts = [49, 7, 7] if degrees == 0 else [9, 27, 27]
                check(all(abs(63*v-n) < 1e-12 for v, n in zip(p, counts)), "Mixer counts")
    f, g = F(1, 2), F(1, 4)
    E, p = 1 + f - g, f + g
    check(E**2 - p**2 == 1 and E-1 == F(1, 4) and p == F(3, 4), "Backscatter")
    print("Time bins, mean reach, 36,461 mixer settings, recorded paths and recoil passed.")


if __name__ == "__main__":
    rings()
    returns()
    recoil()
    carts()
    lab()
