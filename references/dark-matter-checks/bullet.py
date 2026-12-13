"""Reproduce the Bullet Cluster arithmetic and test the illustrative map.

Run with Python 3. Standard library only. No catalogues are fitted.
Bradač et al. (2006), https://arxiv.org/pdf/astro-ph/0608408, pp. 6-8, 10.
Clowe et al. (2006), https://arxiv.org/pdf/astro-ph/0608407, pp. 3-4.
"""
from math import exp, fsum, hypot, isclose, pi, sqrt, tanh


def close(actual, expected, tol=1e-8):
    if not isclose(actual, expected, rel_tol=tol, abs_tol=tol):
        raise AssertionError((actual, expected))


def observations():
    # Table 2. Coordinates in arcminutes relative to the subcluster BCG.
    scale = 260.0  # kpc per arcminute, as used in Bradač et al., p. 6
    gx, gy = -0.73, 0.10
    lx, ly = -0.05, 0.00
    dx, dy = 0.10, 0.07
    gas_distance = scale * hypot(gx, gy)
    peak_offset = scale * hypot(gx - lx, gy - ly)
    print(f"BCG to gas {gas_distance:.2f} kpc, gas to lens peak {peak_offset:.2f} kpc")
    print(f"Lens x,y = ({scale*lx:.0f} +/- {scale*dx:.0f}, "
          f"{scale*ly:.0f} +/- {scale*dy:.1f}) kpc")
    close(round(gas_distance, 1), 191.6)
    close(round(peak_offset, 1), 178.7)
    close(scale*dx, 26)
    close(scale*dy, 18.2)
    # Table 3. Same 80 kpc radius at both centres. Units of 10^12 solar masses.
    total_a, total_b = 43.0, 21.0
    gas_a, gas_b = 1.8, 4.2
    total_delta = total_a - total_b
    gas_delta = gas_a - gas_b
    non_gas = total_delta - gas_delta
    # L2 triangle inequality, conditional on interpreting each as an rms error.
    sd_ceiling = sum((2.0, 2.0, 0.2, 0.4))
    close(non_gas, 24.4)
    close(sd_ceiling, 4.6)
    print(f"Contrasts (10^12 solar masses): total {total_delta:g}, gas {gas_delta:g}, "
          f"non-gas {non_gas:g}, rms ceiling from quoted errors {sd_ceiling:g}")
    # Clowe et al. Table 2 and section 3. Larger 100 kpc aperture.
    stellar_scale = 0.58 * (3.0 / 2.0)
    close(stellar_scale, 0.87)
    print(f"Stellar estimate at M/L = 3: {stellar_scale:.2f} x 10^12 solar masses")


D = 192.0  # Rounded BCG to gas displacement, kpc.


def snapshot(lag=0.0, blur=0.0, include=True):
    """Find every resolved local maximum and select the highest.

    The graph independently maximises sample heights with local refinement.
    All three circular projected components have the same one-axis rms size.
    """
    terms = [(0.02, 0.0), (0.10, D)]
    if include:
        terms.append((0.88, lag))
    mass = sum(w for w, _ in terms)
    s2 = 60.0**2 + blur**2
    mean = sum(w * centre for w, centre in terms) / mass

    def profile(x, order=0):
        # order 1 is the derivative times s^2. All other factors cancel.
        return fsum(w * (centre - x)**order * exp(-(centre - x)**2 / (2*s2))
                    for w, centre in terms) / mass

    peaks = []
    for i in range(int(2*D)):
        left, right = i/2, (i+1)/2
        if profile(left, 1) >= 0 >= profile(right, 1):
            for _ in range(55):
                mid = (left+right)/2
                if profile(mid, 1) > 0:
                    left = mid
                else:
                    right = mid
            peaks.append((left+right)/2)
    peak = max(peaks, key=profile)
    close(profile(peak, 1), 0)
    contrast = (profile(0) - profile(D)) / (profile(0) + profile(D))
    if lag == 0 or not include:
        a, b = (0.90 if include else 0.02), 0.10
        close(contrast, (a-b)/(a+b) * tanh(D*D/(4*s2)))
    # Independently integrate the x marginal. After y integration the
    # common normalization is 1 / sqrt(2*pi*s2). Use a 1 kpc step.
    margin = int(10 * sqrt(s2)) + 1
    rows = [(x, profile(x)/sqrt(2*pi*s2))
            for x in range(-margin, int(D) + margin + 1)]
    close(fsum(v for _, v in rows), 1)
    close(fsum(x*v for x, v in rows), mean)
    print(f"X {str(include):5}  lag {lag:3g}  blur {blur:3g}  peak {peak:7.3f}  "
          f"centroid {mean:7.3f}  contrast {contrast:+.4f}")
    return peak, mean, contrast


def waves():
    h = 6.62607015e-34  # J s
    c = 299792458.0  # m/s
    eV = 1.602176634e-19  # J
    kpc = 3.085677581491367e19  # m
    mass = 1e-22 * eV / c**2
    fringe = h / (mass * 3e6) / kpc
    transmission = exp(-2*pi**2*(0.10/fringe)**2)
    close(round(fringe, 5), 0.04015)
    close(transmission * 1e54, 6.728679456)
    print(f"Fringe spacing {fringe:.6f} kpc, transmission at 0.10 kpc {transmission:.4g}")


if __name__ == "__main__":
    observations()
    for lag, blur, include, peak, centroid in [
        (0, 0, True, 0.13, 19.2),
        (0, 120, True, 8.00, 19.2),
        (0, 180, True, 12.78, 19.2),
        (60, 0, True, 60.53, 72.0),
        (192, 0, True, 191.98, 188.16),
        (0, 0, False, 191.77, 160.0),
    ]:
        p, m, _ = snapshot(lag, blur, include)
        close(round(p, 2), peak)
        close(m, centroid)
    waves()
