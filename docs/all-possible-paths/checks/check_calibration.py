"""Independent, finite OG-D08 and OG-D01 diagnostics. Standard Python 3.10+.
No physical inputs or occupations inferred. Run beside check_geometry.py.
"""
from contextlib import redirect_stdout
from io import StringIO
from dataclasses import replace
from itertools import product
from fractions import Fraction as F
from math import pi, sqrt, cos, isclose
from cmath import exp
with redirect_stdout(StringIO()):
    import check_geometry as g

if not __debug__:
    raise RuntimeError("Enable Python assertions.")
C = 299792458
arcs = {'P':(3,0,0), 'X':(1,-1,0), 'Y':(1,0,1), 'Z':(0,1,1), 'T':(1,1,-1)}
def slide(q,a,b,d,s):
    z = exp(2j*pi*s/3)
    t = exp(2j*pi*s*b/3)
    u = exp(2j*pi*s*d/3)
    return replace(q, z=q.z*z**a, S=g.mult(q.S,g.diag(t,t**-1)),
                   U=g.mult(q.U,g.diag(u,u,u**-2)))
def speed2(q,a,b,d,radii):
    # Multiply out the right tangents and pull them back at the actual base point.
    # X = (x,y,z,Ct) is fixed on the curve. The full state still has these arguments.
    e,s,c = radii
    p = 2j*pi/3
    dz = q.z*p*a
    ds = g.mult(q.S,g.diag(p*b,-p*b))
    dc = g.mult(q.U,g.diag(p*d,p*d,-2*p*d))
    v = (0.,0.,0.,0.)
    def components(M,dM):
        A = g.mult(g.adj(M),dM)
        return [2*sum((x.conjugate()*y).real for row,col in zip(B,A)
                      for x,y in zip(row,col)) for B in g.su(len(M))]
    spin,color = components(q.S,ds),components(q.U,dc)
    assert len(v)+1+len(spin)+len(color)==16
    assert all(g.close(x) for x in spin[:-1]+color[:-1])
    return e*e*abs(q.z.conjugate()*dz)**2 + s*s*sum(x*x for x in spin) + c*c*sum(x*x for x in color)

# The primary diagnostic uses g.P and g.B inside the bounded K region in the source.
# No integration on a time slice or factorization of their joint profile.
assert all(p.valid() for p in (g.P,g.B))
for q,r in [(g.P,g.B),(g.B,g.P)]:
    for a,b,d in arcs.values():
        end = slide(q,a,b,d,1)
        assert end.valid() and q.X==end.X and g.close(g.dist(end,g.right(q,a,b)))
        assert (d-a-b)%3==0
        for i,j in g.H:
            for k,l in g.H:
                # Check the correlated profile under both independent changes of chart.
                for n in (-1,2):
                    f = g.joint(q,r,n,'triplet')
                    assert g.close(g.joint(g.right(end,i,j),g.right(r,k,l),n,'triplet'),f)
        for p in (q,slide(q,a,b,d,0.287),end):
            assert p.valid()
            for i,j in g.H:
                same = g.right(p,i,j)
                for E,S,V in [(1.,1.,1.),(2.,.51,.083),(3/(2*pi),3*sqrt(3)/(4*pi),sqrt(6)/(2*pi))]:
                    target = ((2*pi*E*a)**2+(4*pi*S*b)**2+(4*pi*sqrt(3)*V*d)**2)/9
                    assert isclose(speed2(same,a,b,d,(E,S,V)),target,rel_tol=2e-13)
for a,b,d in [(1,0,0),(0,1,0),(1,1,0)]:
    assert all(not g.close(g.dist(slide(g.P,a,b,d,1),g.right(g.P,i,j))) for i,j in g.H)
print('PASS  K finite domain. All 16 tangent components evaluated. Both slots, both links, 9 x 9 representatives, five arcs and three failed returns.')

# Exact rational squares. The two coefficient matrices have determinants 1 and -2.
def invert(p,x,y,z=None):
    if p is None:
        p = 9*(x+y-z)/F(2)
    s,v = 9*x-p,9*y-p
    if min(p,s,v)<=0:
        raise ValueError('Zero or negative squared period.')
    return p,s,v
for p,s,v in product((F(1,100),F(9),F(17),F(27),F(72),F(10**8)),repeat=3):
    x,y,z = (p+s)/9,(p+v)/9,(s+v)/9
    assert invert(p,x,y)==invert(None,x,y,z)==(p,s,v)
    assert (p+s+v)/9==x+y-p/9==(x+y+z)/2
    assert z==x+y-2*p/9
    for f in (F(1,7),F(3)):
        # Scaling actual lengths by f preserves every normalized datum.
        assert tuple(w*f*f for w in (p,s,v))==invert(None,x*f*f,y*f*f,z*f*f)
        assert (x*f*f)/(p*f*f)==x/p and (y*f*f)/(p*f*f)==y/p
for bad in [(F(9,100),F(1,100),1),(9,4,1),(16,1,4),(None,9,16,25),
            (None,9,25,16),(None,25,9,16),(None,1,1,4),(0,1,1)]:
    try:
        invert(*bad)
    except ValueError:
        continue
    raise AssertionError(bad)
assert invert(9,4,9)==(9,27,72)
assert invert(None,5,13,16)==(9,36,108)
print('PASS  216 exact triples. Two inversions, reserved Z and T, two rescalings and eight rejected boundaries.')
print('PASS  Illustrations only. Unequal P=3 X=2 Y=3 gives Z^2=11 T^2=12. Equal P=3 gives X^2=5 Y^2=13 Z^2=16 T^2=17.')

# D1 free scalar modes. Each is a two-slot function with the same bounded spectator.
# Spin j=1, kappa=0. The color factor is a traceless adjoint component.
def scalar_modes(q,r):
    corr = (1+q.X[0]*r.X[1]/10+r.z**3/20)*exp(-1j*q.X[3])
    return (corr*q.z**3,corr*(abs(q.S[0][0])**2-abs(q.S[0][1])**2),
            corr*(abs(q.U[0][0])**2-1/3),corr*q.z**-1*q.S[0][1]*q.U[0][0])
q = replace(g.P,S=g.scale(((2,1),(-1,2)),1/sqrt(5)))
assert q.valid() and min(map(abs,scalar_modes(q,g.B)))>0.01
for i,j in g.H:
    for k,l in g.H:
        assert all(g.close(x,y) for x,y in zip(scalar_modes(q,g.B),scalar_modes(g.right(q,i,j),g.right(g.B,k,l))))
for e,s,c in product((F(1,10),F(1),F(20)),repeat=3):
    A2,B2,D2 = 9*C*C/e**2,2*C*C/s**2,3*C*C/c**2
    assert (9*C*C/A2,2*C*C/B2,3*C*C/D2)==(e**2,s**2,c**2)
    assert A2/9+3*B2/8+4*D2/9==C**2*(1/e**2+F(3,4)/s**2+F(4,3)/c**2)
print('PASS  Both returns on four scalar profiles and 27 free D1 rest checks. No frequency assigned to an observed particle.')

# Two columns with the same free D1 frequency and electric winding. This circuit has
# a longer color path than the short Y used above. The two tests have different aims.
h=1/sqrt(2)
start=replace(g.P,U=((h,0,h),(0,1,0),(-h,0,h)))
def standing(p,r,n):
    common=(1+0.12*p.X[1]*r.X[0]+0.04*r.z**3)*exp(-1j*p.X[3])
    return common*p.z**n*p.S[0][1]*(p.U[0][0]+p.U[0][2])
for n,nodes in [(-1,{12,36}),(2,{6,18,30,42})]:
    assert g.ok(n,-1,1) and not g.ok(-n,-1,1)
    assert g.close(g.dist(slide(start,1,0,2*n,1),g.right(start,1,0)))
    for t in (-.3,0,.2):
        q=replace(start,X=start.X[:3]+(t,))
        assert q.valid() and abs(standing(q,g.B,n))>0.01
        for k in range(48):
            p=slide(q,1,0,2*n,k/48)
            assert p.valid()
            pred=standing(q,g.B,n)*cos(2*pi*n*k/48)
            assert g.close(pred)==(k in nodes)
            for i,j in g.H:
                for u,v in g.H:
                    assert g.close(standing(g.right(p,i,j),g.right(g.B,u,v),n),pred)
            identity=replace(q,U=g.diag(1,1,1))
            assert abs(standing(slide(identity,1,0,2*n,k/48),g.B,n))>0.01
print('PASS  OG-D01 example. 11,664 comparisons per winding and identity-start control. No selection rule inferred.')
print('OPEN  OG-D08. Physical radii and both ratios to be determined. No experimental records used.')

