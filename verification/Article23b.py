"""Additional checks for Article 2.3. Run with Python 3."""
from fractions import Fraction as F
from math import isclose, sqrt

# Each z-basis string has overlap 1/sqrt(8) with +++ along x.
for row, expected in [((2, -1, -1), F(0)), ((1, 1, 1), F(3, 8))]:
    assert row[1] == row[2]
    weight = F(sum(row)**2, 8 * sum(x*x for x in row))
    assert weight == expected
    print("Spin projection", row, weight)

# The eigenvalues of G are p and 1-p in its eigenbasis.
for p in (F(1), F(1,2), F(3,4)):
    d = p*(1-p)
    ends = [(1 + sign*sqrt(1 - 4*d))/4 for sign in (-1,1)]
    weights = [(p*t + (1-p)*(1-t))/2 for t in (F(k,100) for k in range(101))]
    assert all(isclose(x,y) for x,y in zip(ends,(min(weights),max(weights))))
    print("Constant fraction", min(weights), max(weights))

left, right = (F(1258,640), F(742,1360))
data = F(665,337)
assert [round(float(x),3) for x in (left,right,data)] == [1.966,0.546,1.973]
print("H1, left, mirror", float(data), float(left), float(right))
