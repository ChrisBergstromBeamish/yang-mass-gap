"""Reproduce the lepton targets with Python 3, using only the standard library.
If the article is in the parent directory, check every entry in both scale tables.
"""
from math import isclose, pi, sqrt
from pathlib import Path
import re

# Exact SI definitions. All numerical energies below are in eV unless labelled.
c, h, eV = 299792458, 6.62607015e-34, 1.602176634e-19
charged_MeV = [("e", .51099895069, 1.6e-10),
               ("mu", 105.6583755, 2.3e-6), ("tau", 1776.93, .09)]
# NuFIT 6.1 (2025), IC24 with Super-Kamiokande atmospheric data.
solar, normal31, inverted32 = 7.537e-5, 2.511e-3, -2.483e-3


def scales(E):
    """Return cycles/s, rad/s, ordinary m and reduced m. E must be positive."""
    if E <= 0:
        raise ValueError("No rest frame for a massless particle")
    f = E * eV / h
    omega = 2 * pi * f
    wavelength, reduced = c / f, c / omega
    mass_kg = E * eV / c**2
    assert isclose(wavelength * mass_kg * c, h, rel_tol=1e-14)
    assert isclose(reduced * 2 * pi, wavelength, rel_tol=1e-14)
    return f, omega, wavelength, reduced


def neutral(order, x):
    """Return rest energies (1,2,3) and the effective beta energy."""
    assert x >= 0 and order in ("NO", "IO")
    if order == "NO":
        offset, s13sq = (0, solar, normal31), .02248
    else:
        offset, s13sq = (-inverted32 - solar, -inverted32, 0), .02262
    E = [sqrt(x*x + a) for a in offset]
    d = [a*a for a in E]
    assert isclose(d[1] - d[0], solar, rel_tol=1e-11)
    assert isclose(d[2] - d[0 if order == "NO" else 1],
                   normal31 if order == "NO" else inverted32, rel_tol=1e-11)
    s12sq = .3088
    weights = ((1-s12sq)*(1-s13sq), s12sq*(1-s13sq), s13sq)
    assert isclose(sum(weights), 1)
    beta = sqrt(sum(p * a for p, a in zip(weights, d)))
    return E, beta


def check_table(html, table_id, expected):
    table = html.split('<table id="' + table_id + '">')[1].split('</table>')[0]
    cells = re.findall(r'<td>(.*?)</td>', table, re.S)
    cells = [s.replace(' × 10<sup>', 'e').replace('</sup>', '').replace('−', '-')
             for s in cells]
    assert len(cells) == len(expected), (table_id, len(cells))
    for cell, value in zip(cells, expected):
        mantissa, _, exponent = cell.partition('e')
        unit = 10.0 ** (int(exponent or 0) - len(mantissa.partition('.')[2]))
        assert abs(float(cell) - value) <= 0.500001 * unit, (cell, value)


if __name__ == "__main__":
    charged_cells, neutral_cells = [], []
    print("Charged: f (Hz), omega (rad/s), lambda (m), reduced lambda (m), relative uncertainty")
    for lepton, mass, error in charged_MeV:
        row = scales(mass * 1e6)
        print(lepton, *row, error / mass)
        charged_cells.extend(row)
    print("Squared frequency gaps (Hz^2):", [a*(eV/h)**2 for a in (solar,normal31,inverted32)])
    for order in ("NO", "IO"):
        _, beta0 = neutral(order, 0)
        for x in (0, .010, sqrt(.45**2-beta0**2)):
            E, beta = neutral(order, x)
            assert isclose(beta**2, beta0**2 + x**2, rel_tol=1e-13)
            print(order, "lightest, triplet, sum, beta (eV):", x, E, sum(E), beta)
            if x == .010:
                for energy in E:
                    f, omega, wave, reduced = scales(energy)
                    row = (energy*1e3, f/1e12, omega/1e12, wave*1e6, reduced*1e6)
                    print("meV, THz, 10^12 rad/s, um, um:", *row)
                    neutral_cells.extend(row)
        assert isclose(beta, .45)
    path = (Path(__file__).parent.parent/"Lepton-Frequencies-and-Lengths.html") if "__file__" in globals() else Path("data.html")
    if path.is_file():
        html = path.read_text(encoding="utf-8")
        check_table(html, "charged-scales", charged_cells)
        check_table(html, "neutral-scales", neutral_cells)
        print("All 42 scale-table entries agree to their displayed precision.")