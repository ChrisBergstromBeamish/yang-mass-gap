"""Article 04. Python 3.10+ standard library. Run with assertions enabled.
Entries are complex, matrices row-major. No collider data or lattice fits
are performed here. Published numerical inputs are identified in the text.
"""
import math
import cmath
from itertools import product
from random import Random

if not __debug__:
    raise RuntimeError("Please run without -O to enable the checks.")
rng = Random(20261212)
J = range(3)
sqrt, pi = math.sqrt, math.pi

def close(x, y, tol=3e-11):
    assert abs(x-y) < tol*max(abs(y),1), (x,y)
def mat(f):
    return [[f(i,j) for j in J] for i in J]
def E(a,b):
    return mat(lambda i,j:int(i==a and j==b))
def add(*A):
    return mat(lambda i,j:sum(a[i][j] for a in A))
def k(c,A):
    return mat(lambda i,j:c*A[i][j])
def dag(A):
    return mat(lambda i,j:A[j][i].conjugate())
def transpose(A):
    return mat(lambda i,j:A[j][i])
def mul(A,*other):
    for B in other:
        A=mat(lambda i,j:sum(A[i][r]*B[r][j] for r in J))
    return A
def tr(A):
    return sum(A[i][i] for i in J)
def norm2(A):
    return sum(abs(A[i][j])**2 for i,j in product(J,repeat=2))
def same(A,B,tol=3.e-11):
    close(sqrt(norm2(add(A,k(-1,B)))),0,tol)
def delta(a,b):
    return int(a==b)
I=mat(delta)
T=[]
for i,j in [(0,1),(0,2),(1,2)]:
    T.extend([k(.5,add(E(i,j),E(j,i))),k(-.5j,add(E(i,j),k(-1,E(j,i))))])
T.insert(2,k(.5,add(E(0,0),k(-1,E(1,1)))))
T.append(k(1/sqrt(12),add(I,k(-3,E(2,2)))))
for a,b in product(range(8),repeat=2):
    close(tr(mul(T[a],T[b])),delta(a,b)/2)
for i,j,r,s in product(J,repeat=4):
    lhs=sum(t[i][j]*t[r][s] for t in T)
    close(lhs,(delta(i,s)*delta(j,r)-delta(i,j)*delta(r,s)/3)/2)
same(add(*(mul(t,t) for t in T)),k(4/3,I))

def random_vector():
    v=[complex(rng.gauss(0,1),rng.gauss(0,1)) for _ in J]
    n=sqrt(sum(abs(z)**2 for z in v))
    return [z/n for z in v]
def dot(x,y):
    return sum(x[i].conjugate()*y[i] for i in J)
def cross(x,y):
    return [x[i-2]*y[i-1]-x[i-1]*y[i-2] for i in J]

# A discrete twirl by clock and shift gives the same first conjugation moment
# as SU(3) Haar averaging: phases kill off-diagonals, shifts equalise diagonals.
zeta=cmath.exp(2j*pi/3)
clock=mat(lambda i,j:delta(i,j)*zeta**i)
unitaries=[mat(lambda i,j:delta(i,(j+a)%3)*zeta**(b*j))
           for a,b in product(J,repeat=2)]
def twirl(M):
    return k(1/9,add(*(mul(u,M,dag(u)) for u in unitaries)))
same(twirl(clock),k(0,I))
def pair(M): return k(-1,add(*(mul(t,M,t) for t in T)))
def qq(M): return add(*(mul(t,M,transpose(t)) for t in T))
same(pair(I),k(-4/3,I))
for t in T: same(pair(t),k(1/6,t))
for i,j in product(J,repeat=2):
    A=E(i,j); B=E(j,i)
    same(qq(add(A,B)),k(1/3,add(A,B)))
    same(qq(add(A,k(-1,B))),k(-2/3,add(A,k(-1,B))))
    same(twirl(A),k(tr(A)/3,I))
for _ in range(80):
    x,y,z=[random_vector() for j in J]
    M=mat(lambda i,j:x[i]*y[j].conjugate())
    same(twirl(M),k(tr(M)/3,I))
    close(norm2(twirl(M)),abs(dot(y,x))**2/3)
    c=[t.conjugate() for t in cross(x,y)]
    d=abs(dot(c,z))**2
    close(1-d,abs(dot(y,x))**2+sum(abs(a)**2 for a in cross(c,z)))
    assert d/6 <= 1/6+1e-12
print("All 81 Fierz entries, exchange channels, twirls and product bounds passed.")

# Independent finite loop using exact overlaps between the two triplet frames.
# U(x,y)=exp(i x T1) exp(i y T2). Forward and reverse loops have identical
# symmetric contraction losses. The orientation difference isolates curvature.
def rotation(a,t):
    A=T[a]
    return add(I,k(2j*math.sin(t/2),A),k(4*(math.cos(t/2)-1),mul(A,A)))
def U(x,y): return mul(rotation(0,x),rotation(1,y))
def polygon(points,p):
    L=I
    for r,s in zip(points,points[1:]):
        overlap=add(k(1-p,I),k(p,mul(dag(U(*s)),U(*r))))
        L=mul(overlap,L)
    return L
def estimate(h,p):
    path=[(0,0),(h,0),(h,h),(0,h),(0,0)]
    f=polygon(path,p);b=polygon(path[::-1],p)
    return k(-.5/(h*h),add(f,k(-1,b)))
for angle in range(91):
    p=math.sin(math.radians(angle))**2
    # Opposite small squares remove terms of odd order in the side length.
    F=k(.5,add(estimate(.0005,p),estimate(-.0005,p)))
    same(F,k(1j*p*(1-p),T[2]),1e-8)
    close(-2*tr(mul(F,F)),(p*(1-p))**2,1e-8)
print("91 finite-loop extrapolations of the projected curvature passed.")

# Exact transports for the two paths across a small square in the example.
# At constant y, B_x is i*p*T1 conjugated by exp(i*y*T2).
# Along y it is i*p*T2. Both short routes therefore integrate exactly.
def square(p,side):
    x=rotation(0,-p*side)
    y=rotation(1,-p*side)
    u=rotation(1,side)
    path1=mul(y,x)
    path2=mul(dag(u),x,u,y)
    loop=mul(dag(path2),path1)
    cost=norm2(add(path1,k(-1,path2)))
    close(cost,2*(3-tr(loop).real))
    return cost/side**4
for angle in range(91):
    p=math.sin(math.radians(angle))**2
    limit=(p*(1-p))**2/2
    close(square(p,.002),limit,1e-7)
close(square(.5,.002),1/32,1e-7)
print("91 Wilson plaquette costs and equal-mixing limit 1/32 passed.")

CF,CA=4/3,3
ratio=CA/CF
jet_err=math.hypot(.014,.036,.066)
close(ratio,2.25)
print(f"CA/CF={ratio:.5f}. DELPHI [6] offset {2.261-ratio:.3f}, quadrature error {jet_err:.6f}.")
beta0=(11*CA-4*.5*5)/3
Q0,Q,alpha0=91.1876,10.52,.1180
alpha=alpha0/(1+alpha0*beta0*math.log(Q/Q0)/(2*pi))
R0=3*sum(q*q for q in (2/3,-1/3,-1/3,2/3))
R=R0*(1+3*CF/4*alpha/pi)
close(alpha,.1712502126281232)
close(R,3.515035452302026)
print(f"alpha_s({Q} GeV)={alpha:.8f}. R0={R0:.8f}, first correction included R={R:.8f}.")
print("CLEO [8] 3.56 +/- 0.01 +/- 0.07 at 10.52 GeV is an external comparison.")
# A semigroup check for the 2D model, not a 4D Wilson-loop calculation.
for r in [.1,1.,2.,5.]:
    for time in [.2,.7,3.]:
        g2=.9
        weight=math.exp(-g2**2*CF*(r*time/10)/2)**10
        close(-math.log(weight)/time,g2**2*CF*r/2)
def lower(r,v=.14):
    return (r+1-math.hypot(r-1,2*v))/2
for r in [.1,.5,1,1.5,3]:
    slope=(lower(r+.00001)-lower(r-.00001))/.00002
    close(slope,(1-(r-1)/math.hypot(r-1,.28))/2,5e-10)
print("Planar area composition and two-state string-breaking slopes passed.")

def check_metrics():
    """Numerical checks in the T_a = lambda_a / 2 convention. Set R = 1."""
    from math import sqrt
    from itertools import combinations_with_replacement

    def mat(f):
        return [[f(i, j) for j in range(3)] for i in range(3)]

    def mul(A, B):
        return mat(lambda i, j: sum(A[i][k] * B[k][j] for k in range(3)))

    def combine(terms):
        terms = list(terms)
        return mat(lambda i, j: sum(c * X[i][j] for c, X in terms))

    def comm(A, B):
        return combine([(1, mul(A, B)), (-1, mul(B, A))])

    def near(a, b):
        assert abs(a - b) < 1e-11, (a, b)

    def pair(a, b):
        return [mat(lambda i, j: z if (i, j) == (a, b) else
                    z.conjugate() if (i, j) == (b, a) else 0)
                for z in (0.5, -0.5j)]

    def diag(x):
        return mat(lambda i, j: x[i] if i == j else 0)

    u = 1 / (2 * sqrt(3))
    T = (pair(0, 1) + [diag([0.5, -0.5, 0])] + pair(0, 2)
         + pair(1, 2) + [diag([u, u, -2 * u])])
    J = range(8)
    axes = list(combinations_with_replacement(J, 2))
    # Each off-diagonal variable fills both H_ab and H_ba.
    columns = []
    for a, b in axes:
        P = mul(T[a], T[b])
        if a != b:
            P = combine([(1, P), (1, mul(T[b], T[a]))])
        columns.append([P[i][i].real for i in range(3)] +
                       [v for i, j in ((0, 1), (0, 2), (1, 2))
                        for v in (P[i][j].real, P[i][j].imag)])
    rows = list(map(list, zip(*columns)))
    pivots = []
    for c in range(len(axes)):
        k = len(pivots)
        if k == len(rows):
            break
        p = max(range(k, len(rows)), key=lambda r: abs(rows[r][c]))
        if abs(rows[p][c]) < 1e-12:
            continue
        rows[k], rows[p] = rows[p], rows[k]
        rows[k] = [v / rows[k][c] for v in rows[k]]
        for r, row in enumerate(rows):
            if r != k:
                rows[r] = [v - row[c] * w for v, w in zip(row, rows[k])]
        pivots.append(c)
    assert len(axes) == 36 and len(pivots) == 9
    kernel = []
    for c in range(36):
        if c not in pivots:
            H = [[0.0] * 8 for _ in J]
            for i, v in [(c, 1.0)] + [(p, -rows[k][c]) for k, p in enumerate(pivots)]:
                a, b = axes[i]
                H[a][b] = H[b][a] = v
            kernel.append(H)
    assert len(kernel) == 27

    def verify(B, base):
        # B = base*I + H. Recompute full matrices without using the row reduction.
        nz = [(a, b, B[a][b]) for a in J for b in J if B[a][b]]
        F = combine((v, mul(T[a], T[b])) for a, b, v in nz)
        for i in range(3):
            for j in range(3):
                near(F[i][j], base * (4 / 3) * (i == j))
        response = []
        for j in J:
            Y = combine((v, comm(T[a], comm(T[b], T[j]))) for a, b, v in nz)
            # 2 tr(T_i Y) is the i-th coefficient of Y.
            col = [2 * sum(T[i][r][s] * Y[s][r] for r in range(3)
                           for s in range(3)) for i in J]
            for i in J:
                Hij = B[i][j] - base * (i == j)
                near(col[i], 3 * base * (i == j) - Hij)
            response.append(col[j].real)
        return response

    for H in kernel:
        verify(H, 0)
    for delta in (-0.8, -0.3, 0, 0.3, 0.8):
        weights = [1 + delta, 1 - delta] + [1] * 6
        eigen = verify([[weights[i] * (i == j) for j in J] for i in J], 1)
        for actual, expected in zip(eigen, [3 - delta, 3 + delta] + [3] * 6):
            near(actual, expected)
        mean = sum(eigen) / 8
        near(mean, 3)
        near(sum((v - mean) ** 2 for v in eigen) / 8, delta ** 2 / 4)
    print("Metric map rank 9/36. All 27 kernel directions and five spectra passed.")


check_metrics()
