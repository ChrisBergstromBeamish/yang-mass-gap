"""Article 4.6. Spin from first-order propagation. Standard Python 3."""
from itertools import product


def make(n,f):
    return [[f(i,j) for j in range(n)] for i in range(n)]


def eye(n):
    return make(n,lambda i,j:int(i==j))


def scale(x,A):
    return [[x*z for z in row] for row in A]


def add(*AA):
    return [[sum(xs) for xs in zip(*rows)] for rows in zip(*AA)]


def mul(A,B):
    return [[sum(a*b for a,b in zip(r,c)) for c in zip(*B)] for r in A]


def tensor(A,B):
    m=len(B)
    return make(len(A)*m,lambda i,j:A[i//m][j//m]*B[i%m][j%m])


def bracket(A,B,sign=-1):
    return add(mul(A,B),scale(sign,mul(B,A)))


def eps(i,j,k):
    return (j-i)*(k-j)*(k-i)//2


def dot(x,A):
    return add(*(scale(c,a) for c,a in zip(x,A)))


def norm_squared(A):
    return add(*(mul(a,a) for a in A))


def rotation_test(alpha,J,spin_preserved):
    n=len(J[0])
    I,Z=eye(n),scale(0,eye(n))
    s=[scale(-.5j,mul(alpha[(i+1)%3],alpha[(i+2)%3])) for i in range(3)]
    J2=norm_squared(J)
    R=[add(j,scale(-1,k)) for j,k in zip(J,s)]
    for i,j in product(range(3),repeat=2):
        delta=int(i==j)
        assert bracket(alpha[i],alpha[j],1)==scale(2*delta,I)
        assert bracket(s[i],s[j],1)==scale(.5*delta,I)
        e=[1j*eps(i,j,k) for k in range(3)]
        assert bracket(J[i],J[j])==dot(e,J)
        assert bracket(J[i],alpha[j])==dot(e,alpha)
        assert bracket(R[i],alpha[j])==Z
        assert bracket(s[j],bracket(J2,s[i]),1)==dot(e,R)
    for p in [(1,0,0),(0,1,0),(0,0,1),(2,-3,6)]:
        A=dot(p,alpha)
        assert mul(A,A)==scale(sum(x*x for x in p),I)
    assert all(bracket(J2,a)==Z for a in alpha)==spin_preserved
    if spin_preserved:
        assert J==s and J2==scale(.75,I)
    return J2


sigma=[[[0,1],[1,0]],[[0,-1j],[1j,0]],[[1,0],[0,-1]]]
for copies in (1,3,9):
    J=[tensor(scale(.5,s),eye(copies)) for s in sigma]
    for sign in (-1,1):
        rotation_test([scale(2*sign,j) for j in J],J,True)

# Chiral velocities and a mass term exchanging the two signs.
alpha=[tensor(sigma[2],s) for s in sigma]
J=[tensor(eye(2),scale(.5,s)) for s in sigma]
rotation_test(alpha,J,True)
Gamma=scale(-1j,mul(alpha[0],mul(alpha[1],alpha[2])))
B=tensor(sigma[0],eye(2))
assert Gamma==tensor(sigma[2],eye(2))
assert all(bracket(B,a,1)==scale(0,eye(4)) for a in alpha+[Gamma])

# Six components with the same wavefront speed but mixed spin.
L=[make(3,lambda r,c:-1j*eps(i,r,c)) for i in range(3)]
alpha=[tensor(s,eye(3)) for s in sigma]
J=[add(scale(.5,a),tensor(eye(2),l)) for a,l in zip(alpha,L)]
J2=rotation_test(alpha,J,False)
assert bracket(J2,alpha[2])!=scale(0,eye(6))
P3=add(J2,scale(-.75,eye(6)))  # Three times the spin-3/2 projector
assert mul(P3,P3)==scale(3,P3) and sum(P3[i][i] for i in range(6))==12
assert mul(J2,P3)==scale(3.75,P3)

# d=twice spin, k=twice right projection. Count covectors separately.
def rows(d,powers,required):
    return [(k,p) for k in range(-d,d+1,2) for p in powers
            if (k+p-required)%3==0]


for d in range(32):
    assert all(abs(k)==1 for k in range(-d,d+1,2))==(d==1)
assert rows(1,[0],-1)==rows(3,[0],-1)==[(-1,0)]
for extras in (0,8):
    assert len(rows(1,[0,0,2,-2]+[0]*extras,1))==3+extras
assert rows(0,[0,0,2,-2],1)==[(0,-2)]
print("Cone, spin selection, mass exchange, mixed-spin counterexample and return rows passed.")
