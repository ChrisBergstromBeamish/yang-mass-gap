"""Run with Python 3. All masses in GeV and partial widths in MeV.

Inputs from the PDG 2026 Physical Constants and Gauge & Higgs Bosons tables.
The tree-level parameters do not include precision electroweak corrections.
"""
from math import isclose, pi, sqrt
from pathlib import Path


def close(a, b):
    return isclose(abs(a - b), 0., abs_tol=1e-10)


def matmul(a, b):
    return [[sum(u*v for u, v in zip(row, col))
             for col in zip(*b)] for row in a]


def adjoint(a):
    return [[v.conjugate() for v in col] for col in zip(*a)]


def colour_test():
    generators = []
    for i, j in ((0, 1), (0, 2), (1, 2)):
        for entry in (0.5, -0.5j):
            t = [[0]*3 for _ in range(3)]
            t[i][j], t[j][i] = entry, entry.conjugate()
            generators.append(t)
    for diag in ((0.5, -0.5, 0), (0.5/sqrt(3), 0.5/sqrt(3), -1/sqrt(3))):
        generators.append([[x*(i == j) for j in range(3)]
                           for i, x in enumerate(diag)])
    for i, t in enumerate(generators):
        for j, u in enumerate(generators):
            tu = matmul(t, u)
            assert close(sum(tu[a][a] for a in range(3)), (i == j)/2)
    # Verify the completeness identity entry by entry on all nine matrix units.
    for i in range(3):
        for j in range(3):
            for k in range(3):
                for l in range(3):
                    actual = sum(t[i][k]*t[l][j] for t in generators)
                    expected = (k == l)*(i == j)/2 - (i == k)*(l == j)/6
                    assert close(actual, expected)
    cf = 3/2 - 1/6
    ca = 2*cf + 2/6
    assert close(cf, 4/3) and close(ca, 3) and close(ca/cf, 9/4)


def invisible_test():
    # Rotate one active and one sterile state, with all four states light.
    u = [[1, 0, 0, 0], [0, 1, 0, 0],
         [0, 0, .6, .8j], [0, 0, .8j, .6]]
    active = u[:3]
    c = matmul(adjoint(active), active)
    cc = matmul(c, c)
    assert all(close(c[i][j], cc[i][j]) for i in range(4) for j in range(4))
    diagonal = sum(abs(c[i][i])**2 for i in range(4))
    inclusive = sum(abs(x)**2 for row in c for x in row)
    assert diagonal < 3 and close(inclusive, 3)


def electroweak_test():
    gf, mw, mz, mh, alpha_s = 1.1663785e-5, 80.3625, 91.1879, 125.13, .1180
    v = (sqrt(2)*gf)**(-.5)
    g, gp = 2*mw/v, 2*sqrt(mz**2 - mw**2)/v
    quartic = mh**2/(2*v**2)
    sw, cw = gp/sqrt(g**2 + gp**2), g/sqrt(g**2 + gp**2)
    e, gs = g*sw, sqrt(4*pi*alpha_s)
    assert close(g*sw, gp*cw) and close(cw, mw/mz)
    assert close(2*quartic*v*v, mh**2) and close(g**2*v**2/4, mw**2)
    mass = [[a*b*v**2/4 for b in (g, -gp)] for a in (g, -gp)]
    for state, value in (((sw, cw), 0), ((cw, -sw), mz**2)):
        for row, component in zip(mass, state):
            assert close(sum(x*y for x, y in zip(row, state)), value*component)
    for t3, y in ((.5, -.5), (-.5, -.5), (0, -1), (-.5, .5), (.5, 1/6)):
        q = t3 + y
        assert close(g*t3*sw + gp*y*cw, e*q)
        assert close(g*t3*cw - gp*y*sw, (g/cw)*(t3 - sw**2*q))
    assert 4*2 + 4 == 2 + 3*3 + 1 == 12
    base = 1000*gf*mz**3/(6*sqrt(2)*pi)
    gv, ga = -.5 + 2*sw**2, -.5
    leptonic = base*(gv**2 + ga**2)
    asymmetry = 2*gv*ga/(gv**2 + ga**2)
    neutrino = base/2
    # An independent normalization check using the chiral Z vertex g/(2 c_W).
    assert close(neutrino, 1000*(g/(2*cw))**2*mz/(24*pi))
    assert 3*neutrino < 499.3 < 4*neutrino
    entries = [f'{v:.4f}', f'{g:.5f}', f'{gp:.5f}', f'{quartic:.5f}',
               f'{sw**2:.5f}', f'{e:.5f}', f'{gs:.3f}', f'{neutrino:.2f}',
               f'{3*neutrino:.2f}', f'{4*neutrino:.2f}', f'{leptonic:.2f}',
               f'{gv:.5f}'.replace('-', '−'), f'{asymmetry:.4f}']
    source = Path(__file__).with_name('fields.html')
    if source.exists():
        page = source.read_text(encoding='utf-8')
        for number in entries:
            assert number in page, number
    print('v, g, g-prime, quartic, sin^2(theta), e, g_s', *entries[:7])
    print('Widths for 1, 3, 4 neutrinos and one charged species', *entries[7:11])
    print('Electron vector coupling and asymmetry', *entries[11:])


if __name__ == '__main__':
    colour_test()
    invisible_test()
    electroweak_test()
