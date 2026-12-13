"""Article 4.6. Verify the second-harmonic rule with exact SU(3) characters.
Reference: H. Osborn, Group Theory notes, Eqs. (7.80) and (7.81).
https://damtp.cam.ac.uk/user/ho/GNotes.pdf
"""


def product(powers):
    """Ascending coefficients of the product of (1 - z**power)."""
    p = [1]
    for power in powers:
        old = p
        p = old + [0] * power
        for i, x in enumerate(old):
            p[i + power] -= x
    return p


def harmonic_ranks(a, b):
    """Divide the shifted character exactly. The shift is d=a+b."""
    d = a + b
    p = product((a + 1, b + 1, d + 2))
    q = product((1, 1, 2))
    result = {}
    for i in range(2*d + 1):
        coeff = p[i]  # q[0] is 1
        result[i - d] = coeff
        for j, factor in enumerate(q):
            p[i + j] -= factor * coeff
    assert not any(p), "nonzero remainder"
    assert sum(result.values()) == (a + 1)*(b + 1)*(d + 2)//2
    assert all(x == result[-k] and x > 0 for k, x in result.items())
    return result


def centre(n, a, b):
    return (n + a - b) % 3 == 0


def main():
    assert harmonic_ranks(1, 0) == {-1: 1, 0: 1, 1: 1}
    assert harmonic_ranks(0, 2) == {-2: 1, -1: 1, 0: 2, 1: 1, 2: 1}
    assert harmonic_ranks(1, 1) == {-2: 1, -1: 2, 0: 2, 1: 2, 2: 1}
    assert harmonic_ranks(3, 0)[2] == 1
    passed = set()
    limit = 45
    for a in range(limit):
        for b in range(limit):
            ranks = harmonic_ranks(a, b)
            if ranks.get(2, 0) == 0:
                passed.add((a, b))
    assert passed == {(0, 0), (1, 0), (0, 1)}
    for n in range(-18, 19):
        keep = {label for label in passed if centre(n, *label)}
        assert keep == {[(0, 0), (0, 1), (1, 0)][n % 3]}
        assert all(centre(n, *label) == centre(n + 3, *label) for label in passed)
    # Apply the right test to the whole orbit span of each summand.
    # Discarding only the single weight-2 vector of the octet is insufficient.
    lepton = [(0, 0)] * 3 + [(1, 1)]
    quark = [(0, 1)]
    for fields, total in [(lepton, 11), (quark, 3)]:
        dimensions = [sum(harmonic_ranks(*label).values()) for label in fields]
        assert sum(dimensions) == total
        assert sum(d for d, label in zip(dimensions, fields) if label in passed) == 3
    print("SU(3) characters checked:", limit**2, "survivors:", sorted(passed))
    print("Right colour orbit test: lepton 11 -> 3, quark 3 -> 3.")


if __name__ == "__main__":
    main()
