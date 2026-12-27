"""Finite checks for geometry versus a required physical return.
Use Python 3.10+ with assertions enabled. All prescribed cases use the
bounded two-slot state in check_geometry. No particle-selection law is used.
"""
from dataclasses import replace
from itertools import product
from io import StringIO
from contextlib import redirect_stdout
with redirect_stdout(StringIO()):
    import check_geometry as g

def equivalent(a,b):
    return any(g.close(g.dist(g.right(a,i,j),b)) for i,j in g.H)

def trial(a,b,n):
    return g.joint(a,b,n,'triplet')

def check_links():
    for spectator_turn in g.H:
        a,b=g.P,g.right(g.B,*spectator_turn)
        electric=replace(a,z=a.z*g.w)
        colour=replace(a,U=g.scale(a.U,g.w))
        spin=replace(a,S=g.mult(a.S,g.diag(g.w,1/g.w)))
        assert all(p.valid() and not equivalent(a,p) for p in [electric,colour,spin])
        assert equivalent(a,g.right(a,1,0)) and equivalent(a,g.right(a,0,1))
        for n in (-1,2):
            y=trial(a,b,n)
            assert abs(y)>g.eps
            # Fractions of paths evaluated separately are not quotient returns.
            ue,us,uc=[trial(p,b,n)/y for p in (electric,spin,colour)]
            assert g.close(ue,1/g.w) and g.close(us,1/g.w) and g.close(uc,g.w)
            assert g.close(ue*uc,1) and g.close(us*uc,1)
            assert all(g.close(trial(g.right(a,*pair),b,n),y) for pair in g.H)
            assert not g.close(trial(g.right(a,1,0),b,-n),trial(a,b,-n))
    print('Both quark labels pass the two linked identifications in every tested spectator representative.')
    print('An isolated third-turn in charge, spin or color here is not a closed path of the quotient.')

def check_trips():
    # Hypothetical transport factors on specified physical trips, separate
    # from the charge and color thirds above. The two maps commute here.
    profile=g.joint(g.P,g.B,-1,'triplet')
    assert abs(profile)>g.eps
    def passes(uv,trips):
        return all(g.close(profile*(uv[0]**a)*(uv[1]**b),profile) for a,b in trips)
    together=[(i,i) for i in range(1,7)]
    separate=[(1,0),(0,1)]
    for uv in product([1,-1,1j,-1j,g.w,1/g.w],repeat=2):
        assert passes(uv,together)==g.close(uv[0]*uv[1],1)
        assert passes(uv,separate)==all(g.close(u,1) for u in uv)
        if passes(uv,separate):assert passes(uv,together)
    for uv in [(-1,-1),(g.w,1/g.w),(1j,-1j)]:
        assert passes(uv,together)
        assert not passes(uv,together+[(1,0)])
        assert not passes(uv,together+[(0,1)])
    print('For 36 phase pairs, separate success implies joint success. The converse fails.')
    print('A combined return cannot bypass an independently required return.')
    print('These are conditional tests. The reconstruction must justify the physical trips.')

if __name__=='__main__':
    check_links()
    check_trips()

