"""Article 4.4. Local scalar quark fit and optional gap. Standard Python 3."""
from cmath import exp
from math import cos, sin
from itertools import product


def matrix(f):
    return [[f(i, j) for j in range(3)] for i in range(3)]


def diagonal(x):
    return matrix(lambda i, j: x[i] if i == j else 0)


def trans(A):
    return matrix(lambda i, j: A[j][i])


def adj(A):
    return matrix(lambda i, j: A[j][i].conjugate())


def mul(A, B):
    return matrix(lambda i, j: sum(A[i][k]*B[k][j] for k in range(3)))


def combine(x, A, y, B):
    return matrix(lambda i, j: x*A[i][j] + y*B[i][j])


def close(A, B, atol=1e-8):
    for x, y in zip(sum(A, []), sum(B, [])):
        assert abs(x-y) < atol + 2e-13*abs(y), (x, y)


I = diagonal([1, 1, 1])


def on_copies(F):
    """Differentiate each basis coefficient, then collect output columns."""
    close(F, adj(F))
    mu = sum(F[i][i] for i in range(3))/3
    C = trans(combine(1, F, -mu, I))
    close(C, adj(C))
    assert abs(sum(C[i][i] for i in range(3))) < 1e-9
    # R(C) sends the j-th basis function to sum_i C[j][i] F_i.
    return matrix(lambda i, j: mu*I[i][j] + C[j][i])


# 1 TeV central values. Antusch, Hinze and Saad, arXiv:2510.01312v2,
# Table 2. One common unit so target entries are X = 10^6 y.
up = (6.15, 3110, 861600)
down = (13.5, 268, 14010)
angles = (.22704, .04275, .00377)
s, t, r = map(sin, angles)
c, d, h = map(cos, angles)
z = exp(1.139j)
R12 = [[c, s, 0], [-s, c, 0], [0, 0, 1]]
U13 = [[h, 0, r*z.conjugate()], [0, 1, 0], [-r*z, 0, h]]
R23 = [[1, 0, 0], [0, d, t], [0, -t, d]]
V = mul(R23, mul(U13, R12))
close(mul(adj(V), V), I, 1e-14)
A = diagonal(up)
B = mul(V, mul(diagonal(down), adj(V)))
assert abs(B[0][2] - (19.65694-47.83528j)) < 6e-6
RA, RB = on_copies(A), on_copies(B)
close(RA, A)
close(RB, B)


def D(n):
    return combine((n+1)/3, RA, (2-n)/3, RB)


def K(n):
    return mul(adj(D(n)), D(n))


for n, U, values in [(2, I, up), (-1, V, down)]:
    close(mul(adj(U), mul(D(n), U)), diagonal(values))
    close(mul(adj(U), mul(K(n), U)), diagonal([x*x for x in values]), 3e-7)
    print("n =", n, "energies in X units", values)

# Multiplication by exp(-3i theta) preserves the coefficient columns.
overlap = mul(adj(I), V)
close(overlap, V, 1e-14)
J = (overlap[0][0]*overlap[1][1]*(overlap[0][1]*overlap[1][0]).conjugate()).imag
assert abs(J - 3.206298095e-5) < 1e-13
print("B_13 =", B[0][2], "J from the four central angles =", J)
close(D(5), combine(2, A, -1, B))
close(D(-4), combine(2, B, -1, A))
step = combine(1, A, -1, B)
for n in range(-10, 12, 3):
    neighbors = combine(1, K(n+3), 1, K(n-3))
    second = combine(1, neighbors, -2, K(n))
    close(second, combine(2, mul(step, step), 0, I))


def rows(d, a, b, n):
    """d=2j, (a,b) colour, n=3Q/e. Each row has dim(a,b) copies."""
    return [k for k in range(-d, d+1, 2)
            if (k+a-b) % 3 == 0 and (n+a-b) % 3 == 0]


def penalty144(d, a, b, n):
    # Exact integer 144 P, avoiding roundoff in the two Casimirs.
    return (9*(d*(d+2)-3)**2 + 16*(a*a+a*b+b*b+3*a+3*b-4)**2
            + 144*((n+1)*(n-2))**2)


for n in (-1, 2):
    assert rows(1, 1, 0, n) == rows(3, 1, 0, n) == [-1]
    assert rows(2, 1, 0, n) == [2]
    assert penalty144(3, 1, 0, n) == 144*9
for n in (-4, 5):
    assert penalty144(1, 1, 0, n) == 144*324

# Finite cross-check of the article's unrestricted proof.
allowed = {g: penalty144(*g) for g in
           product(range(13), range(7), range(7), range(-10, 12)) if rows(*g)}
assert {g for g, p in allowed.items() if p == 0} == {(1, 1, 0, -1), (1, 1, 0, 2)}
assert min(p for p in allowed.values() if p) == 225  # 144 * 25/16
print("Checked", len(allowed), "allowed labels. Minimum nonzero P = 25/16.")
