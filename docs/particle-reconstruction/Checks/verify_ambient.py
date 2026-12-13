"""Hodge energy on basic one-forms and its coupling to eight colour forms.

Python 3, standard library only. Rows s=0,1 stand for f_+, f_-.
The frame is X1, X2, X3+P, E+Q, followed by the eight colour vectors.
Only horizontal pairs enter a pairing against d of a basic form.
"""
from itertools import combinations, product


def dot(x, y):
    return sum(a.conjugate()*b for a, b in zip(x, y))


def bracket(x, y):
    # Anti-Hermitian, traceless 3 by 3 matrices stored in row order.
    return tuple(sum(x[3*i+k]*y[3*k+j] - y[3*i+k]*x[3*k+j]
                     for k in range(3)) for i, j in product(range(3), repeat=2))


zero = (0,)*9
colour = [(1j,0,0, 0,-1j,0, 0,0,0), (1j,0,0, 0,1j,0, 0,0,-2j)]
for i, j in combinations(range(3), 2):
    for z in (1, 1j):
        g = list(zero)
        g[3*i+j], g[3*j+i] = z, -z.conjugate()
        colour.append(tuple(g))
assert all(dot(g, h) == 0 for g, h in combinations(colour, 2))
assert sum((k+r) % 3 == 1 for k in (1,-1) for r in [2,-2]+[0]*10) == 11


def check(n, a, b, eta, c, P, Q, expected):
    # Inverse metric in the horizontal frame. The three spin derivatives
    # are -i times the Pauli matrices divided by two, acting on a row.
    M = [[1/a**2,0,0,0], [0,1/a**2,0,0],
         [0,0,1/b**2+eta**2/c**2,-eta/c**2], [0,0,-eta/c**2,1/c**2]]

    def derivative(i, row):
        u, v = row
        return [(-.5j*v,-.5j*u), (.5*v,-.5*u),
                (-.5j*u,.5j*v), (-1j*n*u,-1j*n*v)][i]

    axes = range(4)
    pairs = list(combinations(axes, 2))
    phi, z = (1, 0), (0, 0)
    forms = [[derivative(i, phi) for i in axes],
             [z, z, z, phi], [z, z, phi, z]]

    def d(form):
        ans = {}
        for i, j in pairs:
            # [X_i,X_j] has horizontal part -epsilon_ijk X_k.
            u, v = derivative(i, form[j]), derivative(j, form[i])
            w = form[3-i-j] if j < 3 else z
            ans[i,j] = tuple(u[s]-v[s]+(1 if i+1 == j else -1)*w[s]
                             for s in range(2))
        return ans

    def delta(form):
        return tuple(-sum(M[i][j]*derivative(i,form[j])[s]
                          for i,j in product(axes,repeat=2)) for s in range(2))

    def inner2(x, y):
        return sum((M[i][k]*M[j][l]-M[i][l]*M[j][k])*dot(x[i,j],y[k,l])
                   for (i,j),(k,l) in product(pairs, repeat=2))

    low = 1/(2*a*a)+1/(4*b*b)+(n-eta/2)**2/c**2
    high = (b/a**2+1/(2*b))**2+(n-eta/2)**2/c**2
    # Test both low eigenvectors and the orthogonal complement.
    def mass(x, y):
        return sum(M[i][j]*dot(x[i],y[j]) for i,j in product(axes,repeat=2))

    basis = []
    for x in forms:
        for e in basis:
            r = mass(e,x)/mass(e,e)
            x = [tuple(u-r*v for u,v in zip(p,q)) for p,q in zip(x,e)]
        assert mass(x,x).real > 1e-8
        basis.append(x)
    for x, ev in zip(basis, (low, low, high)):
        for y in forms:
            energy = inner2(d(y),d(x)) + dot(delta(y),delta(x))
            assert abs(energy-ev*mass(y,x)) < 1e-9

    # A vertical test gamma has delta gamma = 0. Compute the horizontal
    # part of d gamma by bracketing the lifts and subtracting the lifted
    # base bracket. Test each of the eight independent colour coordinates.
    corrections = [zero, zero, P, Q]
    couplings = []
    for g in colour:
        dg = {}
        for i,j in pairs:
            raw = bracket(corrections[i], corrections[j])
            base = corrections[3-i-j] if j < 3 else zero
            value = dot(g,raw) + (1 if i+1 == j else -1)*dot(g,base)
            dg[i,j] = (-value, 0)
        couplings.append([inner2(dg, d(x)) for x in forms])
    assert all(abs(row[0]) < 1e-10 for row in couplings)
    rank = int(any(abs(t) > 1e-10 for row in couplings for t in row))
    if any(abs(x[1]*y[2]-x[2]*y[1]) > 1e-10
           for x,y in combinations(couplings,2)):
        rank = 2
    assert 3-rank == expected
    if rank == 1:
        assert all(abs(row[1]) < 1e-10 for row in couplings)


for n in (-3, 0):
    for metric in [(1,1,0,1), (1.3,.7,-.6,1.8), (.8,1.4,.2,.7)]:
        for p,q,count in [(zero,colour[2],3), (colour[0],colour[1],2),
                          (colour[0],colour[2],1)]:
            check(n,*metric,p,q,count)
print("Both charges, three quotient metrics and all three lift cases passed.")