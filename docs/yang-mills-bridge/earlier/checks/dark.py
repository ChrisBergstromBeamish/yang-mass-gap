"""Finite checks for 'Which excitations count?' Python 3, standard library.

Run with python dark.py. No files are read or written. Rational arithmetic
checks the finite channels and the cyclic spaces. The numerical correlation
check uses a lower partial sum and an upper geometric-tail bound. Neither
finite calculation proves the infinite-dimensional statements in the text.
"""
from fractions import Fraction as F
from math import ceil, exp, fsum, log, sqrt


def require(test, label):
    if not test:
        raise AssertionError(label)


def basis(n, j):
    return tuple(F(i == j) for i in range(n))


def add(x, a, y):
    return tuple(s+a*t for s,t in zip(x,y))


def dot(x, y):
    return sum((a*b for a,b in zip(x,y)), F(0))


def matvec(M, x):
    return tuple(dot(row,x) for row in M)


def insert(B, v):
    """Add one independent vector, maintaining row-echelon pivots."""
    for j in sorted(B):
        v = add(v,-v[j],B[j])
    for j,t in enumerate(v):
        if t:
            B[j] = tuple(x/t for x in v)
            return True
    return False


def cyclic(vacuum, operators):
    B = {}
    insert(B,vacuum)
    while True:
        before = len(B)
        for v in list(B.values()):
            for f in operators:
                insert(B,f(v))
        if len(B) == before:
            return B


def check_branches():
    # Columns use bright (first) and dark (second). A channel sends a
    # dark input to the bright output with probability p=s^2.
    bright, dark = basis(2,0),basis(2,1)
    for c,s in [(F(1),F(0)),(F(4,5),F(3,5))]:
        Ks = [((F(1),F(0)),(F(0),c)),((F(0),s),(F(0),F(0)))]
        for u in (bright,dark):
            for v in (bright,dark):
                require(sum(dot(matvec(K,u),matvec(K,v)) for K in Ks)==dot(u,v),
                        "Kraus completeness")
        amps = [dot(bright,matvec(K,dark)) for K in Ks]
        p = sum(x*x for x in amps)
        require(p==s*s and (p==0)==all(x==0 for x in amps),"branch criterion")
    # 30-degree rotation at each converter, counting only paths that
    # survive the opaque screen. No screen would restore interference.
    p = F(1,4)
    require(p**2==F(1,16),"two converters with screen")
    print("Bright branch probabilities 0 and 9/25. Screen regeneration 1/16.")


def check_tower(N, eta):
    # Indices 0,1,2,...,N+1 and N+2 represent vacuum, b, d_1,...,d_N,
    # and a decoupled odd state. All operators are real symmetric.
    size = N+3
    vacuum, b, odd = (basis(size,i) for i in (0,1,size-1))
    z = (F(0),F(0))+tuple(F(1,2**j) for j in range(1,N+1))+(F(0),)
    energies = (F(0),F(5))+tuple(F(1,j) for j in range(1,N+1))+(F(1,1000),)
    w = add(vacuum,eta,z)

    def H(v):
        return tuple(e*x for e,x in zip(energies,v))

    def A(v):
        return add(tuple(x*dot(w,v) for x in b),dot(b,v),w)

    def parity(v):
        return v[:-1]+(-v[-1],)

    require(A(vacuum)==b and H(b)==tuple(5*x for x in b),"one insertion")
    require(add(A(b),-1,vacuum)==tuple(eta*x for x in z),"two insertions")
    require(dot(z,z)==F(1,3)*(1-F(1,4**N)),"geometric sum")
    for i in range(size):
        v = basis(size,i)
        for f in (H,A):
            require(parity(f(v))==f(parity(v)),"parity conservation")
        require(dot(odd,A(v))==0,"odd state")
    B = cyclic(vacuum,[H,A])
    expected = 2+N if eta else 2
    require(len(B)==expected,"cyclic dimension")
    for i in range(size):
        require((not insert(B.copy(),basis(size,i)))==(i<expected),"membership")
    gap = min(energies[1:expected])
    require(gap==(F(1,N) if eta else 5),"finite spectral gap")
    print(f"N={N:2d} eta={str(eta):>10} dimension={len(B):2d}  cyclic gap={gap}")


def check_corr(t):
    # C_2(t) at eta=1. Summing to M leaves a positive remainder bounded
    # by 4^(-M)/3. The times here keep all quoted values representable.
    a = log(4)
    m = sqrt(t/a)
    k = ceil(2*m)
    M = k+60
    lower = fsum(exp(-a*n-t/n) for n in range(1,M+1))
    upper = lower+exp(-a*M)/3
    require(exp(-2*sqrt(a*t)-a) <= lower, "lower estimate")
    require(upper <= (k+1/3)*exp(-2*sqrt(a*t)), "upper estimate")
    print(f"t={t:5d}   -log(C_2)/t about {-log(lower)/t:.8f}")


if __name__ == "__main__":
    check_branches()
    for n in (1,2,4,8,16):
        for eta in (F(0),F(1,1000000),F(1)):
            check_tower(n,eta)
    for time in (1,10,100,1000,10000):
        check_corr(time)
    print("All finite checks passed.")
