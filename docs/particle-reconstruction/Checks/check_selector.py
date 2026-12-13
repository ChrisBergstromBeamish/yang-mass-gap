"""Check finite fermion selection and the weak action. Python 3, standard library.

The proof for unbounded labels is in the article. This script checks exact
integer labels in a finite box and tests matrices in complex arithmetic.
"""
from cmath import exp, pi
from itertools import product
from math import sqrt


def rows(field, d, a, b, n):
    # d = twice spin. The covector exponents count sigma3, dtheta, sigma-, sigma+.
    if field == "q":
        powers, twist = [0], 0
    else:
        if a or b:  # left colour invariance of the basic form
            return []
        powers, twist = [0, 0, 2, -2], 1
    triality = a-b
    if (n+triality) % 3:
        return []
    return [(k,p) for k in range(-d,d+1,2) for p in powers
            if (k+p+triality-twist) % 3 == 0]


def cost144(field, d, a, b, n):
    # 144 clears the denominators of all three squared terms.
    low = -1 if field == "q" else -3
    spin4 = d*(d+2)-3
    colour3 = a*a+a*b+b*b+3*a+3*b-(4 if field == "q" else 0)
    return 9*spin4**2 + 16*colour3**2 + 144*((n-low)*(n-low-3))**2


selected = {}
gaps = {}
for field,d,a,b,n in product("ql",range(9),range(6),range(6),range(-12,13)):
    keep = rows(field,d,a,b,n)
    if not keep:
        continue
    value = cost144(field,d,a,b,n)
    if value:
        gaps[field] = min(gaps.get(field,value),value)
        continue
    colour_dim = (a+1)*(b+1)*(a+b+2)//2
    copies = len(keep)*colour_dim
    selected[field,d,a,b,n] = (copies,copies*(d+1)*colour_dim)
    for (k,p),r,t,m in product(keep,range(3),range(3),range(-5,6)):
        # Endpoint h1^r h2^t, with m additional electric turns.
        phase = r*(k+p+a-b)+(3*m+t)*(n+a-b)
        twist = r if field == "l" else 0
        assert (phase-twist) % 3 == 0
        opposite = r*(-k-p+b-a)+(3*m+t)*(-n+b-a)
        assert (opposite+twist) % 3 == 0
        assert (phase + 3*(3*m+t) - twist) % 3 == 0
assert selected == {("q",1,1,0,n):(3,18) for n in (-1,2)} | {
    ("l",1,0,0,n):(3,6) for n in (-3,0)}
assert sum(dim for copies,dim in selected.values()) == 48
assert gaps == {"q":225, "l":81} and rows("l",0,0,0,0) == [(0,-2)]
assert cost144("l",0,0,0,0) == 81
print("Four sectors, 48 complex components, quark gap 25/16 and lepton gap 9/16.")


def matrix(size, f):
    return [[f(i,j) for j in range(size)] for i in range(size)]


def adj(A):
    return matrix(len(A),lambda i,j: A[j][i].conjugate())


def mul(A,B):
    return matrix(len(A),lambda i,j: sum(A[i][k]*B[k][j] for k in range(len(A))))


def add(A,B,t=1):
    return matrix(len(A),lambda i,j: A[i][j]+t*B[i][j])


def comm(A,B):
    return add(mul(A,B),mul(B,A),-1)


def check(A,B,t=1):
    assert all(abs(x-t*y) < 2e-12 for r,s in zip(A,B) for x,y in zip(r,s))


def unitary(angle):
    # Fourier matrix between two nontrivial diagonal unitary factors.
    return matrix(3,lambda i,j: exp(1j*(2*pi*i*j/3+angle*(i+2*j*j)))/sqrt(3))


I = matrix(6,lambda i,j: int(i == j))
Z = matrix(6,lambda i,j: 0)
for low in (-1,-3):
    # First three coordinates have lower charge, last three upper charge.
    n = [low]*3+[low+3]*3
    N = matrix(6,lambda i,j: n[i]*I[i][j])
    L = matrix(6,lambda i,j: ((low+3-n[i])/3)*I[i][j])
    H = matrix(6,lambda i,j: ((n[i]-low)/3)*I[i][j])
    check(mul(L,H),Z)
    check(add(L,H),I)
    check(mul(L,L),L)
    check(mul(H,H),H)
    # Lower columns of the raising map multiply by exp(-3 i theta).
    # Upper columns vanish BEFORE the shift could leave the pair.
    plus = matrix(6,lambda i,j: int(n[i] == n[j]+3 and i%3 == j%3)*L[j][j])
    minus = matrix(6,lambda i,j: int(n[i] == n[j]-3 and i%3 == j%3)*H[j][j])
    for theta in (0,.58,1.79,2.1):
        for w in n:
            assert abs(exp(-3j*theta)*exp(-1j*w*theta)-exp(-1j*(w+3)*theta)) < 1e-12
    third = matrix(6,lambda i,j: (H[i][j]-L[i][j])/2)
    Y = matrix(6,lambda i,j: N[i][j]/3-third[i][j])
    for UL,UH in [(unitary(.15),unitary(-.83)), (unitary(-.4),unitary(.22))]:
        bases = matrix(6,lambda i,j: (UL if i<3 else UH)[i%3][j%3]
                       if i//3 == j//3 else 0)
        check(mul(adj(bases),bases),I)
        up = mul(adj(bases),mul(plus,bases))
        down = mul(adj(bases),mul(minus,bases))
        mixing = mul(adj(UH),UL) if low == -1 else mul(adj(UL),UH)
        check(matrix(3,lambda i,j: up[3+i][j]),
              mixing if low == -1 else adj(mixing))
        check(adj(up),down)
        check(mul(up,up),Z)
        check(mul(down,down),Z)
        check(mul(up,down),H)
        check(mul(down,up),L)
        check(comm(up,down),third,2)
        for ladder, sign in ((up,1),(down,-1)):
            check(comm(third,ladder),ladder,sign)
            check(comm(N,ladder),ladder,3*sign)
            check(comm(Y,ladder),Z)
    # On the unselected tower the same affine expression is not idempotent.
    outside = (low+3-(low+6))/3
    assert outside**2 != outside
print("Mixed returns, conjugates, both weak pairs, mixing conventions and commutators passed.")
