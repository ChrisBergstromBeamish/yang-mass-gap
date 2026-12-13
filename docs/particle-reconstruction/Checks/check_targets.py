"""Run with Python 3. Inputs from Antusch, Hinze and Saad, arXiv:2510.01312v2,
Table 2, first column (1 TeV). CKM convention from PDG 2026, Eq. (12.3).
"""
from cmath import exp
from decimal import Decimal
from math import cos, sin, isclose
from pathlib import Path
import re


# Mantissa, uncertainty in the same units and decimal exponent from the paper.
quarks = [("u", "6.15", ".14", -6), ("c", "3.11", ".05", -3),
          ("t", ".8616", ".0043", 0), ("d", "1.35", ".02", -5),
          ("s", "2.68", ".03", -4), ("b", "1.401", ".009", -2)]
angles = [(.22704, .00082), (.04275, .00042), (.00377, .00008), (1.139, .023)]


def rotation(i, j, theta, phase=0):
    mat = [[int(row == col) for col in range(3)] for row in range(3)]
    mat[i][i] = mat[j][j] = cos(theta)
    mat[i][j] = sin(theta) * exp(-1j * phase)
    mat[j][i] = -mat[i][j].conjugate()
    return mat


def product(a, b):
    return [[sum(x*y for x, y in zip(row, col)) for col in zip(*b)] for row in a]


def adjoint(a):
    return [[entry.conjugate() for entry in col] for col in zip(*a)]


def ckm(t12, t23, t13, delta):
    return product(rotation(1, 2, t23),
                   product(rotation(0, 2, t13, delta), rotation(0, 1, t12)))


def quartet(v):
    return (v[0][0]*v[1][1]*(v[0][1]*v[1][0]).conjugate()).imag


def check_html(html, v):
    def cells(table_id):
        table = html.split('id="' + table_id + '"', 1)[1].split("</table>", 1)[0]
        return re.findall(r"<td>(.*?)</td>", table, re.S)

    def pair(text):
        return tuple(Decimal(x.replace(",", "")) for x in text.split(" ± "))

    values = cells("quark-inputs")
    assert len(values) == 4*len(quarks)
    for i, (name, y, error, exponent) in enumerate(quarks):
        raw, scaled, charge, winding = values[4*i:4*i+4]
        raw = raw.replace(" × 10<sup>", "e").replace("</sup>", "").replace("−", "-")
        assert Decimal(raw) == Decimal(y).scaleb(exponent), name
        assert pair(scaled) == tuple(Decimal(z).scaleb(exponent+6) for z in (y, error))
        assert (charge, winding) == (("+⅔", "+2") if i < 3 else ("−⅓", "−1"))
    assert [tuple(map(float, pair(t))) for t in cells("ckm-inputs")] == angles
    assert cells("ckm-moduli") == [f"{abs(z):.6f}" for row in v for z in row]
    assert f"{quartet(v)*1e5:.4f} × 10<sup>−5</sup>" in html


if __name__ == "__main__":
    for name, y, error, exponent in quarks:
        x, dx = (Decimal(t).scaleb(exponent+6) for t in (y, error))
        print(name, "scaled coupling and uncertainty", x, dx)
    a, b, c, d = (x for x, sigma in angles)
    V = ckm(a, b, c, d)
    for test in (product(V, adjoint(V)), product(adjoint(V), V)):
        assert max(abs(x-(i == j)) for i, row in enumerate(test)
                   for j, x in enumerate(row)) < 1e-14
    J = quartet(V)
    formula = cos(a)*cos(b)*cos(c)**2*sin(a)*sin(b)*sin(c)*sin(d)
    assert isclose(J, formula, rel_tol=1e-13)
    assert isclose(quartet(ckm(a, b, c, -d)), -J, rel_tol=1e-13)
    assert abs(J - 3.23e-5) < .08e-5
    print("CKM moduli")
    for row in V:
        print(*(f"{abs(z):.6f}" for z in row))
    print("J from central angles", J)
    path = Path(__file__).resolve().parent.parent / "Six-Quarks.html" if "__file__" in globals() else Path("Six-Quarks.html")
    if not path.exists():
        path = Path("Six-Quarks.html")
    if path.exists():
        check_html(path.read_text(encoding="utf-8"), V)
        print("All three tables and the reported central-angle invariant agree.")
