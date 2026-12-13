"""Exact complex-channel and infinite-series checks for article 7.3.
Python 3.10+, standard library. Algebraic checks do not construct a field theory.
"""
from fractions import Fraction as Q
from itertools import product

def norm(z):
    return z[0]**2+z[1]**2

def inner(z,w):
    return z[0]*w[0]+z[1]*w[1]

def plus(z,w):
    return z[0]+w[0], z[1]+w[1]

def mult(z,w):
    return z[0]*w[0]-z[1]*w[1], z[0]*w[1]+z[1]*w[0]

def times(t,z):
    return t*z[0], t*z[1]

def shift(A,leaves,D):
    assert all(B>D for B,c in leaves)
    return A-D-sum(Q(norm(c),B-D) for B,c in leaves)

def verify_square(A,leaves,D,z,w):
    direct=(A-D)*norm(z)
    completed=shift(A,leaves,D)*norm(z)
    for (B,c),u in zip(leaves,w,strict=True):
        direct+=(B-D)*norm(u)+2*inner(z,mult(c,u))
        arg=plus(u,times(Q(1,B-D),mult((c[0],-c[1]),z)))
        completed+=(B-D)*norm(arg)
    assert completed==direct
    return direct

def main():
    A=3
    leaves=[(2,(1,0)),(3,(1,1))]
    assert shift(A,leaves,1)==0
    vectors=list(product((-1,0,1),repeat=2))
    for z,u,v in product(vectors,repeat=3):
        assert verify_square(A,leaves,1,z,[u,v])>=0
    assert verify_square(A,leaves,1,(1,0),[(-1,0),(Q(-1,2),Q(1,2))])==0
    print("Complex star. 729 integer-vector checks and exact threshold witness at D=1.")
    # Individually positive two-coordinate blocks do not imply a common bound.
    for n in [2,4,16,256,4096]:
        eps=Q(1,n)
        bad=[(1,(1,0)),(1,(1,0))]
        assert shift(2+eps,bad,0)==eps
        assert shift(2+eps,bad[:1],0)>1
        E=verify_square(2+eps,bad,0,(1,0),[(-1,0),(-1,0)])
        assert E/3==Q(1,3*n)
        print("Near cancellation n =",n,"normalised trial energy",E/3)
    # One hub with countably many leaves B_j=2, c_j=2^(-j), j>=1.
    T=Q(1,6)
    A=1
    b=2
    D=b*(A-T)/(A+b)
    assert D==Q(5,9)
    for N in (1,4,16,64):
        leaves=[(b,(Q(1,2**j),0)) for j in range(1,N+1)]
        assert shift(A,leaves,0)==A-T*(1-Q(1,4**N))
        assert shift(A,leaves,D)>=0
    print("Geometric tail. T=1/6, verified finite prefixes with uniform D=5/9.")
    # The interacting chain can consume a strictly limited fraction of dGamma(h).
    beta=Q(1,4)
    for k in range(1,100):
        assert k-beta*(k-1)==1+(k-1)*(1-beta)>=1
    print("PASS. No infinite-dimensional convergence is presumed from these checks.")

if __name__=="__main__":
    if not __debug__: raise RuntimeError("Run with assertions enabled")
    main()

