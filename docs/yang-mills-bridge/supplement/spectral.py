"""Exact small Markov-chain checks for spectral.md. No Yang-Mills input."""
from fractions import Fraction as Q
from itertools import product
from math import prod


def check():
    # The symmetric flow has marginals pi. Diagonal entries exceed pi_i/2.
    states = range(3)
    flow = ((16, 3, 1), (3, 25, 2), (1, 2, 47))
    pi = [Q(sum(row), 100) for row in flow]
    P = [[Q(z, sum(row)) for z in row] for row in flow]
    assert sum(pi) == 1
    assert all(pi[i]*P[i][j] == pi[j]*P[j][i] for i,j in product(states, repeat=2))
    assert min(P[i][i] for i in states) > Q(1,2)

    def evolve(u, n=1):
        for _ in range(n):
            u = [sum(P[i][j]*u[j] for j in states) for i in states]
        return u

    def norm_sq(pair):
        return sum(pi[i]*row[i]**2 for row in pair for i in states)

    def distance_sq(pair, i, j):
        return sum((row[i]-row[j])**2 for row in pair)

    def centre(u):
        mean = sum(pi[i]*u[i] for i in states)
        return [v-mean for v in u]

    n, k = 2, 3
    # Rows are real and imaginary components of a centred preparation.
    f = [centre([5,-3,2]), centre([-4,2,7])]
    g = [evolve(row,k) for row in f]
    S = norm_sq(g)
    C = norm_sq([evolve(row,n) for row in g])
    two_steps = [[evolve([int(t==j) for t in states],n)[i]
                  for j in states] for i in states]
    D = sum(pi[x]*two_steps[x][i]*two_steps[x][j]*distance_sq(g,i,j)
            for x,i,j in product(states,repeat=3))/2
    assert D == S-C > 0

    mass, I = Q(0), Q(0)
    for row, sign in product(g,(-1,1)):
        z = [max(sign*v, Q(0))**2 for v in row]
        cuts = sorted(set(z+[Q(0)]))
        for left,right in zip(cuts,cuts[1:]):
            # p is constant on [left,right). This integrates the full tail.
            p = evolve([int(value>left) for value in z],n)
            for x in states:
                weight = (right-left)*pi[x]*p[x]
                mass += weight
                I += weight*(1-p[x])
    assert mass == S and D/2 <= I and I*I <= S*S-C*C

    def joint(path):
        return pi[path[0]]*prod(P[i][j] for i,j in zip(path,path[1:]))

    J = Q(0)
    for path in product(states, repeat=n+2):
        moved = list(path)
        moved[n] = 2-path[n]  # Counting-measure-preserving involution
        J += min(joint(path),joint(moved))*distance_sq(g,path[n],moved[n])
    local_D = S-norm_sq([evolve(row) for row in g])
    bound = 4*norm_sq(f)*Q(k,k+1)**k/(k+1)
    assert 0 < J <= 4*local_D <= 4*D and 4*local_D <= bound
    print("Exact three-state identities and inequalities (2), (4), (6) passed.")
    print("C/S = %.8f, I/S = %.8f, J/S = %.8f" % (C/S,I/S,J/S))
    print("Upper bound for J / ||f||^2 when r = 1")
    for shifted_steps in [10,100,1000,10000]:
        u = shifted_steps
        print("k = %5d   %.9g" % (u, 4*(u/(u+1))**u/(u+1)))

    for j in [2,10,100,10000]:
        tiny, weight = Q(1,j*j), Q(1,j)
        assert tiny < Q(1,2)
        first_inverse_moment = weight/tiny + (1-weight)
        assert first_inverse_moment >= j and weight == Q(1,j)
    print("Vanishing low-band weight and divergent first inverse moment checked.")


if __name__ == "__main__":
    check()
