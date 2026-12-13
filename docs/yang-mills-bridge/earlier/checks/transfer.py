"""Finite checks for Article 05. Python 3.10+ standard library. No external input.
Numbers use a time spacing and hbar of one. The compact SU(2) character
example has just one spatial loop. The four-dimensional incidence check is
distinct from it. Neither computes a continuum spectrum.
"""
from collections import Counter, defaultdict
from itertools import combinations, product
from math import exp, log, log1p, tanh, sin, cos, pi, fsum, atanh, isclose


def wilson_incidence(size):
    """Explicitly enumerate elementary unoriented plaquettes on a 4-torus."""
    def shift(x, i):
        return x[:i]+((x[i]+1) % size,)+x[i+1:]
    incidence = defaultdict(Counter)
    for x in product(range(size),repeat=4):
        for i,j in combinations(range(4),2):
            face = [(x,i), (shift(x,i),j), (shift(x,j),i), (x,j)]
            assert len(set(face)) == 4
            for link in face:
                for neighbor in face:
                    if link == neighbor:
                        continue
                    incidence[link][neighbor] += 1
                    dt = abs(link[0][0]-neighbor[0][0])
                    assert min(dt,size-dt) <= 1
    assert len(incidence) == 4*size**4
    for row in incidence.values():
        assert sum(row.values()) == 6*3
    return max(sum(row.values()) for row in incidence.values())


def tv_check():
    """Check TV <= tanh(range of log likelihood ratio / 4) on a finite family."""
    weights = (1.,2.,7.)
    p = [w/sum(weights) for w in weights]
    for v in product((-1.,-.1,.4,1.),repeat=3):
        b = [x*exp(u) for x,u in zip(p,v)]
        tv = .5*sum(abs(x-y/sum(b)) for x,y in zip(p,b))
        assert tv <= tanh((max(v)-min(v))/4)+2.e-15


def finite_bound(x):
    """-log(tanh(x)) without subtracting two nearly equal numbers."""
    t = exp(-2*x)
    return log1p(t)-log1p(-t)


def bessel(n,x):
    """I_n(x) for integer n >= 0 in the small test range below."""
    term = 1.
    for k in range(1,n+1):
        term *= x/(2*k)
    terms = [term]
    for j in range(1,100):
        term *= x*x/(4*j*(j+n))
        terms.append(term)
        if term < terms[0]*1.e-18:
            return fsum(terms)
    raise ArithmeticError("series did not converge")


def su2(n,beta):
    """Independent angle quadrature for the transfer eigenvalue in spin n/2."""
    m = 4096
    return 2*fsum(sin(pi*j/m)*sin((n+1)*pi*j/m)*exp(beta*cos(pi*j/m))
                  for j in range(1,m))/(m*(n+1))


def example():
    print("SU(2), one spatial loop, no spatial plaquettes")
    print("beta     fundamental ratio    energy above vacuum   finite bound")
    for beta in (.03,.5,1.,2.,4.):
        base = su2(0,beta)
        for n in range(1,6):
            ratio = su2(n,beta)/base
            expected = bessel(n+1,beta)/bessel(1,beta)
            assert isclose(ratio,expected,abs_tol=2.e-13)
            assert 0 < ratio < tanh(beta)
        ratio = su2(1,beta)/base
        print(f"{beta:5g} {ratio:20.12f} {-log(ratio):21.12f} {finite_bound(beta):16.12g}")


def rate_checks():
    # A single finite-time ratio below the desired bound can miss a faint state.
    low,high,w = .05,1.5,1.e-9
    def corr(t):
        return (1-w)*exp(-high*t)+w*exp(-low*t)
    rate = lambda t: log(corr(t)/corr(t+1))
    assert rate(0)>1. and abs(rate(40)-low)<1.e-10
    # The same gapless limiting correlation can have strictly gapped approximants.
    # Uniform measure on [1/N,1+1/N] tends to the uniform law on [0,1].
    t=6.
    limit=(1-exp(-t))/t
    errors=[abs(exp(-t/n)*limit-limit) for n in (8,16,32,64,128)]
    assert all(x>y for x,y in zip(errors,errors[1:]))
    print("Early and late effective rates for a faint state",rate(0),rate(40))
    print("Errors for gapped measures approaching gapless limit",errors)


if __name__ == "__main__":
    assert __debug__, "Run without -O for assertion checks"
    for size in (3,4,5):
        assert wilson_incidence(size)==18
    tv_check()
    print("4D incidence and finite likelihood checks passed")
    print("Sufficient local criterion beta <",atanh(1/18))
    print("beta = 0.03, a = hbar = 1")
    beta=.03
    q=18*tanh(beta)
    print("q",q," volume-independent lower bound",-log(q))
    for L in (3,4,8,12):
        E=3*L**3
        print("side",L,"spatial links",E,"global bound",finite_bound(beta*E))
    example()
    rate_checks()
    print("All checks passed. The continuum construction and gap remain open.")

