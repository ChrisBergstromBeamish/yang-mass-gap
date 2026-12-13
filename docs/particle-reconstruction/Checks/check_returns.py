"""Article 4.6. Joint selector, integer arithmetic in units of 1/36.
Python 3.10+, assertions enabled. Analytic estimates cover the full spectrum.
"""
from collections import Counter
from fractions import Fraction as F
from itertools import product

def dim(u):
    a,b = u
    return (a+1)*(b+1)*(a+b+2)//2

def c3(u):
    a,b = u
    return a*a+a*b+b*b+3*(a+b)

def tensor(u,bar=False):
    a,b=u
    if bar:
        yield from ((y,x) for x,y in tensor((b,a)))
    else:
        yield a+1,b
        if a: yield a-1,b+1
        if b: yield a,b-1

def adjoint(u):
    # 8 = 3 x 3bar minus 1. Exchange of both Dynkin labels only
    # conjugates the product and does not change dimensions or Casimirs.
    r=Counter(w for v in tensor(u) for w in tensor(v,True))
    r[u]-=1
    assert min(r.values())>=0
    assert sum(dim(w)*m for w,m in r.items())==8*dim(u)
    return list(r.elements())

def components(u,field):
    if field=='F':
        return [('scalar',0,u)]
    return [('axis',0,u),('electric',0,u),('minus',2,u),('plus',-2,u)]+[
       ('vertical',0,v) for v in adjoint(u)]

def values(field,J,t,u,v,n):
    # J denotes twice j. u and v give colour labels up to conjugacy.
    return (3*(J*(J+2)-3),4*t*t+2*c3(v)-(12 if field=='F' else 4),
            8*n*(n+3)+4*c3(u))

def angles(u,n):
    # Restrict the left representation to the mixed colour/electric circle.
    # GL(3) top row (a+b,b,0). Interlacing U(2) labels determine the
    # third occupation. Each U(2) row has i-j+1 states.
    a,b=u
    h=Counter()
    for i in range(b,a+b+1):
        for j in range(b+1):
            m=F(n+a+2*b,3)-(a+2*b-i-j)
            assert m.denominator==1
            h[int(m)]+=i-j+1
    return h

all_colours=list(product(range(9),repeat=2))
for u in all_colours:
    for n in range(-12,13):
        if (n+u[0]-u[1])%3: continue
        spec=angles(u,n)
        assert sum(spec.values())==dim(u)
        total=sum(2*m*(m+1)*freq for m,freq in spec.items())
        assert F(total,dim(u))==F(2*n*(n+3)+c3(u),9)
        assert min(spec)==(n-2*u[0]-u[1])//3
        assert max(spec)==(n+u[0]+2*u[1])//3

ker=Counter()
least={'F':10**6,'beta':10**6}
count=0
for field in ('F','beta'):
  for u in all_colours:
    tau=u[0]-u[1]
    for name,p,v in components(u,field):
      assert (v[0]-v[1]-tau)%3==0
      for J in range(1,12,2):
       for k in range(-J,J+1,2):
        t=k+p
        if (t+tau-int(field=='beta'))%3: continue
        for n in range(-12,13):
            if (n+tau)%3: continue
            count+=1
            costs=values(field,J,t,u,v,n)
            assert min(costs)>=0
            score=sum(costs)
            if score:
                least[field]=min(least[field],score)
                assert score>=8
            else:
                assert J==1 and name!='vertical'
                ker[field,u,n]+=dim(v)
assert ker=={('F',(1,0),-1):3, ('F',(0,1),-2):3,
             ('beta',(0,0),-3):3, ('beta',(0,0),0):3}
assert least['beta']==8
assert values('beta',1,-1,(0,1),(0,1),-2)==(0,8,0)
assert values('beta',1,1,(0,0),(1,1),-3)==(0,18,0)
assert values('beta',1,1,(1,1),(0,0),-3)==(0,0,36)
assert values('F',3,-1,(1,0),(1,0),-1)==(36,0,0)
assert values('F',1,-1,(1,0),(1,0),2)==(0,0,96)
assert values('F',1,-1,(1,0),(1,0),-4)==(0,0,48)
assert values('F',1,1,(2,0),(2,0),-2)==(0,12,24)
assert [(m,p) for m in range(4) for p in range(4-m) if 3-m+p==0]==[(3,0)]
print('Allowed sample blocks:',count)
print('Surviving copies by field, representation and lower weight:',ker)
print('Sample minimum positive cost by field:',{k:F(v,36) for k,v in least.items()})
print('Charge orientations and all harmonic tests passed.')
