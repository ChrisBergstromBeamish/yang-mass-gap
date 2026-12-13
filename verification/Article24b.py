"""Additional checks for Article 2.4. Run with Python 3."""
from fractions import Fraction as F
from itertools import product, combinations
from cmath import exp, pi

zeta = exp(2j*pi/3)
assert abs(1 + zeta + zeta*zeta) < 1e-14
for n, expect in [(-1,0),(2,F(8,3))]:
    assert F(2*n*(n+3),9) + F(4,9) == expect

# Use unnormalised delta tensors. All matrix elements below are exact.
labels = list(product(range(3), repeat=4))
A = {(i,j,k,l): int(i==k and j==l) for i,j,k,l in labels}
B = {(i,j,k,l): int(i==l and j==k) for i,j,k,l in labels}
def dot(x,y):
    return sum(x[t]*y[t] for t in labels)
assert dot(A,A) == dot(B,B) == 9
assert dot(A,B) == 3
D = {t: A[t]-B[t] for t in labels}
S = {t: A[t]+B[t] for t in labels}
assert dot(D,S)==0

# Equations 38 and 39 acting on two slots at a time.
def exchange(w,i,j):
    out = {}
    for t in labels:
        u = list(t)
        if (i<2)==(j<2):
            u[i],u[j] = t[j],t[i]
            out[t] = F(w[tuple(u)],2) - F(w[t],6)
        else:
            trace = 0
            if t[i]==t[j]:
                for k in range(3):
                    u[i]=u[j]=k
                    trace += w[tuple(u)]
            out[t] = F(w[t],6) - F(trace,2)
    return out

pairs = list(combinations(range(4),2))
for w,like,cross in [(D,F(-2,3),F(-1,3)), (S,F(1,3),F(-5,6))]:
    K = [F(dot(w,exchange(w,i,j)),dot(w,w)) for i,j in pairs]
    assert K == [like,cross,cross,cross,cross,like]
    assert sum(K)==F(-8,3)
    print("Exchange factors", *K, "sum", sum(K))
assert F(dot(S,A)**2,dot(S,S)*dot(A,A)) == F(2,3)

# Sum all six matrices in units of alpha_s / b.
for a,expected in [(F(1),0),(F(1,2),2),(F(5,4),F(-2,5))]:
    def energy(w):
        terms = [exchange(w,i,j) for i,j in pairs]
        return {t: (terms[0][t]+terms[-1][t])/a +
                sum(x[t] for x in terms[1:-1]) for t in labels}
    assert dot(S,energy(D))==0
    gap = dot(S,energy(S))/dot(S,S) - dot(D,energy(D))/dot(D,D)
    assert gap==expected
    print("a / b", a, "gap in units of alpha_s / b", gap)
