"""Article 4.6. Test Higgs ranks, signed doublets and beam asymmetry.
Uses standard Python 3.10+ with assertions enabled.
"""
from itertools import product
from fractions import Fraction as F


def null_centre(i, j):
    # i,j = 1 on a doublet and 0 on a singlet. Include one Higgs sign.
    return (1-2*i) * (-1) * (1-2*j) == 1


for i, j in product((0, 1), repeat=2):
    assert null_centre(i, j) == (i == 1-j)

# In bases diagonalizing the weak-centre signs, the only allowed
# blocks of M link opposite signs. A rectangular block can have
# rank at most the smaller of its row and column counts.
for n in range(1, 12):
    for left, right in product(range(n+1), repeat=2):
        rank_bound = min(left, n-right) + min(n-left, right)
        assert (rank_bound == n) == (left + right == n)

# The quark right-colour representation on copies is irreducible.
quark_pairs = [(l, r) for l, r in product([0, 3], repeat=2) if l+r == 3]
assert quark_pairs == [(0, 3), (3, 0)]

# Eight right-colour directions form an irreducible octet.
# Before applying the anomaly test, allow it independently on
# either chirality. The two ranks must sum to at most 11.
lepton_ranks = [copies + octet for copies in range(4) for octet in [0, 8]]
# Every nonzero integer quark shift a has |3+18a| >= 15 > 11.
assert 18 - 3 > 11
results = set()
for lq, rq in quark_pairs:
    sign = (lq-rq)//3
    for left, right in product(lepton_ranks, repeat=2):
        if left+right > 11:
            continue
        for a in [-1, 0, 1]:
            mixed = 3*(lq-rq)*(F(1, 6)+a) - F(left-right, 2)
            assert 2*mixed == sign*(3+18*a) - (left-right)
            if mixed == 0:
                results.add((sign, a, left, right))
assert results == {(+1, 0, 3, 0), (-1, 0, 0, 3)}
print('Allowed sign, quark shift, left and right lepton doublets:', sorted(results))


def orientations(edges):
    answers = []
    for bits in product([1, -1], repeat=6):
        choice = dict(zip('duscbt', bits))
        if all(choice[a] == choice[b] for a, b in edges):
            answers.append(bits)
    return answers


edges = ['du', 'us', 'sc', 'cb', 'bt']
assert set(orientations(edges)) == {(1,)*6, (-1,)*6}
# Removing the c-b edge permits a mirrored third family.
assert (1, 1, 1, 1, -1, -1) in orientations(['du', 'us', 'sc', 'bt'])
assert (3*F(1, 6)-F(1, 2))*sum([1, 1, -1]) == 0

# H1 Collaboration arXiv:1206.7007, Eq. 7 and Table 12, electrons.
measured = F(665, 337)
p1, p2 = F(-258, 1000), F(360, 1000)
ratios = [(1-s*p1)/(1-s*p2) for s in [1, -1]]
comparison = [round(float(x), 2) for x in [measured, *ratios]]
assert comparison == [1.97, 1.97, .55]
print('Beam cross section ratios, measured / left / right:', comparison)
