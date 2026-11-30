"""Rule out cusp torsion when its reduction bound exceeds four."""

from flint import fmpz, nmod_mat, nmod_poly


# (a, b, torsion bound, good prime splitting all seven cusps)
CASES = [(1, 10, 16, 211), (1, 12, 64, 29), (3, 4, 16, 71), (2, 15, 416, 379)]
CRITICAL_VALUES = [-619173642240000, 0, 5276639821824, 0, -8131898880, 0, 823543]


def equation(a, b, t, s):
    return (a*t**7-b) - 14*(a*t**5-b)*s + 49*(a*t**3-b)*s**2 - 36*(a*t-b)*s**3


def cusp_series(a, b, p, slope, precision):
    """Compute t(s) for s = 1/x^2 to the specified precision."""
    s = nmod_poly([0, 1], p)
    t = nmod_poly([slope], p)
    known = 1
    while known < precision:
        known = min(2*known, precision)
        derivative = 7*a*t**6 - 70*a*t**4*s + 147*a*t**2*s**2 - 36*a*s**3
        correction = equation(a, b, t, s).truncate(known)*derivative.inverse_series_trunc(known)
        t = (t-correction).truncate(known)
    assert not equation(a, b, t, s).truncate(precision)
    return t


def verify(a, b, divisor_order, p):
    assert fmpz(p).is_prime() and (7*a*b) % p != 0
    ratio = b*pow(a, -1, p) % p
    critical = nmod_poly(CRITICAL_VALUES, p)
    scaled = nmod_poly([value*pow(ratio, j, p)
                        for j, value in enumerate(CRITICAL_VALUES)], p)
    assert critical.gcd(scaled).degree() == 0
    cusps = [slope for slope in range(1, p) if pow(slope, 7, p) == ratio]
    assert len(cusps) == 7

    m = divisor_order
    monomials = [(m-k, j) for k in range(m+1) for j in range(min(2*k, 6)+1)]
    constraints = []
    # Permit a pole of order m at the first cusp. Demand a zero of order
    # m at the second cusp and regularity at the other five cusps.
    for index, slope in enumerate(cusps[1:]):
        precision = 2*m if index == 0 else m
        t = cusp_series(a, b, p, slope, precision)
        powers = []
        for j in range(7):
            coefficients = list(map(int, (t**j).truncate(precision).coeffs()))
            powers.append(coefficients + [0]*(precision-len(coefficients)))
        for exponent in range(precision):
            constraints.append([powers[j][exponent-shift] if exponent >= shift else 0
                                for shift, j in monomials])

    assert len(monomials) == 7*m-5
    assert nmod_mat(constraints, p).rank() == len(monomials)
    print(f"Ratio {b}/{a}: no principal {m}-fold cusp difference at {p}")


if __name__ == "__main__":
    for case in CASES:
        verify(*case)
