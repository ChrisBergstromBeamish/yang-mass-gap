"""Finite overlap, Wilson cost and curvature checks. Run python gauge.py (no dependencies).

Matrix convention: comparisons multiply column vectors on the left, last edge first.
Random Haar samples are not needed for the identity checks. Z3 enumeration checks
the half-edge pushforward exactly on the centre only, not the non-Abelian theorem.
"""
from itertools import product
from math import cos, sin, pi, sqrt
from random import Random

I = ((1,0,0),(0,1,0),(0,0,1))
Z = tuple((0,0,0) for _ in range(3))
rng = Random(137)
def dagger(a):
    return tuple(tuple(x.conjugate() for x in col) for col in zip(*a))
def mat(a,b):
    cols = tuple(zip(*b))
    return tuple(tuple(sum(x*y for x,y in zip(row,col)) for col in cols) for row in a)
def add(a,b,k=1):
    return tuple(tuple(x+k*y for x,y in zip(r,s)) for r,s in zip(a,b))
def scale(a,k):
    return tuple(tuple(k*x for x in row) for row in a)
def n2(a):
    return sum(abs(x)**2 for row in a for x in row)
def distance(a,b):
    return sqrt(n2(add(a,b,-1)))
def tr(a):
    return sum(a[j][j] for j in range(3))
def det(a):
    (x,y,z),(p,q,r),(u,v,w)=a
    return x*(q*w-r*v)-y*(p*w-r*u)+z*(p*v-q*u)
def su2(x,y,z):
    """exp(-i(x sigma1 + y sigma2 + z sigma3)/2) in first 2 colours."""
    t = sqrt(x*x+y*y+z*z)
    if t==0: return I
    c = cos(t/2)
    f = sin(t/2)/t
    return ((c-1j*z*f,(-y-1j*x)*f,0),((y-1j*x)*f,c+1j*z*f,0),(0,0,1))
def random_su3():
    def block(): return su2(*(rng.uniform(-pi,pi) for j in range(3)))
    p=((0,1,0),(0,0,1),(1,0,0))
    ans=mat(mat(block(),p),mat(block(),p))
    ans=mat(ans,mat(block(),p))
    assert abs(det(ans)-1)<1e-13 and distance(mat(dagger(ans),ans),I)<1e-13
    return ans
def score(u,v):
    """Squared path mismatch d^2, two independent formulae."""
    cost=distance(u,v)**2
    closed=mat(dagger(v),u)
    assert abs(cost-2*(3-tr(closed).real)) < 1e-11
    return cost

def torus():
    dims=(3,3,3,6)
    points=list(product(*(range(n) for n in dims)))
    edges=list(product(points,range(4)))
    def step(x,j):
        return tuple((u+(i==j))%dims[i] for i,u in enumerate(x))
    def label(x,j): return (j,tuple(u%3 for u in x))
    H={x:{} for x in points}
    target={}
    for x,j in edges:
        y=step(x,j)
        u=random_su3()
        w=random_su3()
        assert label(x,j) not in H[x] and label(x,j) not in H[y]
        H[y][label(x,j)]=w
        H[x][label(x,j)]=mat(w,u)
        target[x,j]=u
    def overlap(y,x):
        common=H[x].keys() & H[y].keys()
        assert len(common)==(8 if x==y else 1)
        gram=Z
        for e in common:
            gram=add(gram,mat(dagger(H[y][e]),H[x][e]))
        return scale(gram,1/8)
    assert max(distance(overlap(x,x),I) for x in points)<1e-12
    reconstructed={(x,j):scale(overlap(step(x,j),x),8) for x,j in edges}
    maxerr=max(distance(reconstructed[k],u) for k,u in target.items())
    assert maxerr<1e-12
    S={x:random_su3() for x in points}
    flat={(x,j):mat(dagger(S[step(x,j)]),S[x]) for x,j in edges}
    gauge={(x,j):mat(mat(dagger(S[step(x,j)]),u),S[x]) for (x,j),u in target.items()}
    def plaquettes(U):
        for x in points:
            for i in range(4):
                for j in range(i+1,4):
                    yield score(mat(U[step(x,i),j],U[x,i]),mat(U[step(x,j),i],U[x,j]))
    a,b,c,d=map(lambda u:list(plaquettes(u)),(target,reconstructed,gauge,flat))
    assert max(d)<1e-24 and max(a)>1 and len(a)==6*len(points)
    assert max(abs(t-y) for t,y in zip(a,b))<1e-11
    assert max(abs(t-y) for t,y in zip(a,c))<1e-11
    print('Grid',dims,'vertices',len(points),'links',len(edges),'squares',len(a))
    print('Overlap labels',len(set(label(*k) for k in edges)),'max link error %.3g'%maxerr)
    print('Largest flat square cost %.3g; sum of general square costs %.9f'%(max(d),sum(a)))

def centre():
    # Four edges. A conditional law of the half-edge variables is checked by counting.
    counts={}
    for h in product(range(3),repeat=8):
        u=tuple((h[2*i]-h[2*i+1])%3 for i in range(4))
        counts[u]=counts.get(u,0)+1
    assert len(counts)==3**4 and set(counts.values())=={3**4}
    print('Z3 centre test:',len(counts),'possible link assignments, each with',3**4,'lifts')

def limits():
    print('spacing  d^2/a^4 for C = 0, 1/2, 1')
    for a in (.4,.2,.1,.05,.025,.0125):
        x=su2(a,0,0)
        vals=[score(mat(su2(0,a,C*a*a),x),mat(x,su2(0,a,0)))/a**4 for C in (0,.5,1)]
        # C=0 exact group commutator at nonzero spacing
        assert abs(vals[0]*a**4-8*sin(a/2)**4)<1.e-12
        print('%7.4f   %11.8f %11.8f %11.8f'%(a,*vals))
    assert max(abs(v-q) for v,q in zip(vals,(.5,.125,0)))<1.e-4

def smooth():
    # A_x = i T1, A_y = i (T2 + x T3). Three active components, M=3.
    def frame(x,y):
        out=[]
        for a,idx,coord in [(1,0,x),(1,1,y),(x,2,y)]:
            for s in (-1,1):
                arg=[0.,0.,0.]
                arg[idx]=-s*8*coord
                weight=1/6+s*a/16
                assert weight>0
                out.append(scale(su2(*arg),sqrt(weight)))
        return out
    x,y=.4,.3
    v=frame(x,y)
    def inner(a,b):
        g=Z
        for p,q in zip(a,b):
            g=add(g,mat(dagger(p),q))
        return g
    assert distance(inner(v,v),I)<1.e-12
    targets=[((0,.5j,0),(.5j,0,0),(0,0,0)),((.5j*x,.5,0),(-.5,-.5j*x,0),(0,0,0))]
    errs=[]
    for j in range(2):
        h=1.e-5
        d1,d2=(h,0) if j==0 else (0,h)
        plus=inner(v,frame(x+d1,y+d2))
        minus=inner(v,frame(x-d1,y-d2))
        errs.append(distance(scale(add(plus,minus,-1),1/(2*h)),targets[j]))
    assert max(errs)<1.e-8
    print('Smooth V* dV, maximum centred-difference error %.3g'%max(errs))

if __name__ == '__main__':
    torus()
    centre()
    smooth()
    limits()
    print('Finite checks passed. None tests a quantum continuum limit or a mass gap.')

