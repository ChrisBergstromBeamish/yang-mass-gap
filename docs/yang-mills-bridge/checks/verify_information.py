"""Finite checks for Section 7.22-7.25. Run with Python 3 and SymPy, assertions enabled."""
from sympy import Matrix, I, eye, diag, zeros, sqrt, Rational, symbols, simplify, trace, cos, sin
import sympy

def unit(i,j):
    m=zeros(3)
    m[i,j]=1
    return m

def pair(i,j):
    x=unit(i,j)
    return [(x+x.T)/2, I*(x.T-x)/2]

T=pair(0,1)+[diag(1,-1,0)/2]+pair(0,2)+pair(1,2)+[diag(1,1,-2)/(2*sqrt(3))]
assert all(2*trace(u*v)==int(i==j) for i,u in enumerate(T) for j,v in enumerate(T))
assert all(11-Matrix([[trace(x*y) for x in T] for y in T[:n]]).rank() == 11-n for n in range(1,9))
print("PASS fixed component tests: 11 candidates, 10 with one test, 3 with all eight")

def bracket(a,b):
    return a*b-b*a

def P(v):
    z=Matrix(v)
    return z*z.H/z.dot(z)

def vec(x):
    return x.reshape(9,1)

def comm_rank(ps):
    M=zeros(0,8)
    for p in ps:
        M=M.col_join(Matrix.hstack(*[vec(bracket(p,x)) for x in T]))
    return 11-M.rank()

p=[P(v) for v in [[1,0,0],[1,1,0],[1,0,1]]]
assert [comm_rank(p[:j]) for j in range(4)]==[11,7,4,3]
assert comm_rank([unit(j,j) for j in range(3)])==5
print("PASS complete frequency tests: 11, 7, 4, 3; three orthogonal axes leave 5")
for r,want in [(0,[1,1,1]),(1,[5,5,1])]:
    assert [m*m+(m+1)**2 for m in (r,r,r-1)]==want
print("PASS quark pair circuit costs")

e=symbols("epsilon",positive=True)
weights=[4-3*e if i in [2,7] else e for i in range(8)]
assert simplify(sum(weights)-8)==0
assert simplify(sum((w*x*x for w,x in zip(weights,T)),zeros(3))-Rational(4,3)*eye(3))==zeros(3)
vals=[]
for j,Y in enumerate(T):
    res=sum((w*bracket(X,bracket(X,Y)) for w,X in zip(weights,T)),zeros(3))
    lam=3*e if j in [2,7] else 4-e
    assert simplify(res-lam*Y)==zeros(3)
    vals.append(lam)
assert simplify(sum(vals)/8-3)==0
assert simplify(sum((x-3)**2 for x in vals)/8-3*(1-e)**2)==0
for n in (1,2,10,100,1000):
    assert sqrt((3*e).subs(e,Rational(1,n*n))/3)==Rational(1,n)
print("PASS triplet and adjoint actions for symbolic epsilon, mean and variance, five frequency ratios")

# Curvatures at the origin and the Lie algebra their brackets generate.
directions=[I*T[i] for i in [0,1,3,7]]
span=[bracket(x,y) for i,x in enumerate(directions) for y in directions[i+1:]]
span+= [bracket(x,y) for i,x in enumerate(span) for y in span[i+1:]]
span+= [bracket(x,y) for i,x in enumerate(span) for y in span[i+1:]]
assert Matrix.hstack(*(vec(x) for x in span)).rank()==8
assert T[0]*Matrix([0,0,1])==zeros(3,1)

p,theta,d=symbols('p theta d',real=True,positive=True)
# In an orthogonal direct sum of three triplets, U=I at the point and U'=iT4.
a,b=cos(theta),sin(theta)
V=Matrix.vstack(sqrt(1-p)*eye(3),sqrt(p)*a*eye(3),sqrt(p)*b*eye(3))
D=Matrix.vstack(zeros(3),sqrt(p)*(a*directions[2]-b*d*eye(3)),sqrt(p)*(b*directions[2]+a*d*eye(3)))
# Keep 0<p<1 when simplifying the real amplitude sqrt(1-p).
Vh=Matrix.hstack(sqrt(1-p)*eye(3),sqrt(p)*a*eye(3),sqrt(p)*b*eye(3))
assert simplify(Vh*V-eye(3))==zeros(3)
assert simplify(Vh*D-p*directions[2])==zeros(3)
H=D.H*(eye(9)-V*Vh)*D
assert simplify(H-H.subs(d,0)-p*d*d*eye(3))==zeros(3)
print("PASS all eight directions generated, equal connection and different extrinsic gradient")
print("SymPy",sympy.__version__,"Finite algebra only. No verification of continuum dynamics.")
