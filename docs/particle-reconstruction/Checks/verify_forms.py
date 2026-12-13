"""Check the twisted basic one-form spectrum on Y. Standard library only.

The calculation stays in the original spin/electric coordinates, including
their cross term. It uses exterior differentiation and the Koszul formula
directly, without the local change of coordinates or Ricci formula.
"""
from itertools import combinations
from math import isclose, sqrt
from random import Random


def count(covectors, twist):
    return [(k, p) for k in (-1, 1) for p in covectors if (k+p-twist) % 3 == 0]


spin = (0, 2, -2)
basic = spin + (0,)
assert [len(count(spin, r)) for r in range(3)] == [2, 2, 2]
assert [len(count(basic, r)) for r in range(3)] == [2, 3, 3]
assert count(basic, 1) == [(-1, 2), (1, 0), (1, 0)]
assert len(count(basic + (0,)*8, 1)) == 11


def inner(u, v):
    return sum(x.conjugate()*y for x, y in zip(u, v))


def gram(columns):
    return [[inner(x, y) for y in columns] for x in columns]


def compare(matrix, expected):
    scale = max(1, *(abs(v) for row in expected for v in row))
    for row, ref in zip(matrix, expected):
        for v, w in zip(row, ref):
            assert abs(v-w) < 3e-11*scale, (v, w)


def check(a, b, c, eta, n):
    # Left-invariant orthonormal vectors (X1/a,X2/a,X3/b,(d_theta-eta X3)/c).
    # [Xi,Xj]=-epsilon_ijk Xk, Xi=i Pauli_i/2.
    I = range(4)
    C = [[[0.0]*4 for _ in I] for _ in I]
    for i, j, k, v in ((0,1,2,-b/a**2), (1,2,0,-1/b), (2,0,1,-1/b),
                        (3,0,1,eta/c), (3,1,0,-eta/c)):
        C[i][j][k], C[j][i][k] = v, -v

    def gamma(i, j, k):
        return (C[i][j][k] - C[j][k][i] + C[k][i][j])/2

    def df(i, f):
        # f is the column of coefficients in the basis (f_+, f_-).
        p, m = f
        return ((-0.5j*m/a, -0.5j*p/a), (0.5*m/a, -0.5*p/a),
                (-0.5j*p/b, 0.5j*m/b),
                (-1j*(n-eta/2)*p/c, -1j*(n+eta/2)*m/c))[i]

    def derivatives(form):
        # Components in orthonormal frames. Coefficients are spin pairs.
        delta = [-sum(df(i, form[i])[r] for i in I) for r in (0, 1)]
        d = [df(i, form[j])[r] - df(j, form[i])[r]
             - sum(C[i][j][k]*form[k][r] for k in I)
             for i, j in combinations(I, 2) for r in (0, 1)]
        flat = [df(i, form[j])[r] for i in I for j in I for r in (0, 1)]
        nabla = [df(i, form[j])[r] - sum(gamma(i,j,k)*form[k][r] for k in I)
                 for i in I for j in I for r in (0, 1)]
        return d + delta, nabla, flat, delta

    zero = (0, 0)
    basis = [(zero, zero, (1, 0), zero),
             ((0, 1/sqrt(2)), (0, -1j/sqrt(2)), zero, zero),
             (zero, zero, zero, (1, 0))]
    H, R, F, exact = [gram(block) for block in zip(*(derivatives(u) for u in basis))]
    u, w, y, q = 1/(2*b), 1/(sqrt(2)*a), b/a**2, (n-eta/2)/c
    lam = u*u+w*w
    mu = (u+y)**2
    assert isclose(mu-lam, y*y+w*w, rel_tol=2e-10)
    g = (u, w, q)
    compare(exact, [[v*t for t in g] for v in g])
    H0 = [[lam+y*y+q*q, -w*y, 0], [-w*y, 2*w*w+u*u+q*q, 0], [0, 0, lam+q*q]]
    compare(H, H0)
    compare(F, [[lam+q*q, 0, 0], [0, lam+((n+eta/2)/c)**2, 0], [0, 0, lam+q*q]])
    for i, ric in enumerate((y*y/2, 2*w*w-y*y/2, 0)):
        H0[i][i] -= ric
    compare(R, H0)

    def values(M):
        center = (M[0][0]+M[1][1]).real/2
        gap = sqrt(((M[0][0]-M[1][1]).real/2)**2 + abs(M[0][1])**2)
        return [center-gap, M[2][2].real, center+gap]

    t = (b/a)**2
    mid, rad = 1+1/t+2*t, sqrt(1+8*t)
    rough = values(R)
    compare([values(H)], [[lam+q*q, lam+q*q, mu+q*q]])
    compare([rough], [[(v/(4*a*a)+q*q) for v in (mid-rad, 2+1/t, mid+rad)]])
    assert min(rough) > 0
    assert max(rough)/sorted(rough)[1] <= 37/7+1e-11
    return sorted(rough)


compare([check(1, 1, 1, 0, 0)], [[0.25, 0.75, 1.75]])
for n in (0, -3):
    levels = check(1, sqrt(3), 2, 2*n, n)
    assert isclose(levels[2]/levels[1], 37/7)
rng = Random(74351)
for _ in range(100):
    lengths = [10**rng.uniform(-0.7, 0.7) for _ in range(3)]
    shear = rng.uniform(-7, 7)
    for n in (-3, 0, 3):
        check(*lengths, shear, n)
print("Passed: return counts, exact sector, Hodge, rough and flat blocks.")
print("300 mixed examples plus round and sharp cases. Maximum rough ratio:", sqrt(37/7))