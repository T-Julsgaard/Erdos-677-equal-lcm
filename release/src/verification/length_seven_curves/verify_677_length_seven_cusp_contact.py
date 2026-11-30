"""Bound the contact per degree of maps with seventh-root cusp values."""

from fractions import Fraction
from itertools import product

from flint import nmod_mat, nmod_poly

PRIME = 101
RATIOS = sorted({Fraction(2)**i * Fraction(3)**j * Fraction(5)**k
                 for i, j, k in product(range(-2, 3), range(-1, 2), range(-1, 2))} - {1})
RATIOS = [ratio for ratio in RATIOS if ratio > 1]


def series_product(left, right, modulus, prime):
    zero = nmod_poly([], prime)
    return [sum((left[i]*right[j-i] for i in range(j+1)), zero) % modulus
            for j in range(len(left))]


def series_powers(series, modulus, prime):
    one = nmod_poly([1], prime)
    zero = nmod_poly([], prime)
    powers = [[one]+[zero]*(len(series)-1)]
    for _ in range(7):
        powers.append(series_product(powers[-1], series, modulus, prime))
    return powers


def cusp_powers(ratio, order, prime=PRIME):
    """Expand powers of t=Y/X in s=1/X^2, starting at alpha."""
    c = ratio.numerator * pow(ratio.denominator, -1, prime) % prime
    modulus = nmod_poly([-c, 0, 0, 0, 0, 0, 0, 1], prime)
    alpha = nmod_poly([0, 1], prime)
    inverse_derivative = pow(7*c, -1, prime)*alpha
    t = [alpha] + [nmod_poly([], prime) for _ in range(order-1)]

    def residual(powers, index):
        value = powers[7][index]
        if index == 0:
            value -= c
        for shift, power, coefficient in ((1, 5, -14), (2, 3, 49), (3, 1, -36)):
            if index >= shift:
                value += coefficient*(powers[power][index-shift] - (c if index == shift else 0))
        return value

    for index in range(1, order):
        powers = series_powers(t[:index+1], modulus, prime)
        t[index] = -inverse_derivative*residual(powers, index) % modulus
    powers = series_powers(t, modulus, prime)
    assert all(not residual(powers, index) for index in range(order))
    return modulus, powers


def interpolation_nullity(modulus, powers, pole_order, contact, exponent):
    """Dimension modulo PRIME of pairs (g,h) with s^k(g-alpha^j h)=0."""
    alpha_power = powers[exponent][0]
    zero = nmod_poly([], PRIME)
    columns = []
    for d in range(pole_order+1):
        shift = pole_order-d
        for j in range(min(2*d, 6)+1):
            columns.append([powers[j][i-shift] if i >= shift else zero for i in range(contact)])
    assert len(columns) == 7*pole_order-5
    columns += [[-alpha_power*c % modulus for c in column] for column in columns]
    flattened = [[int(c[i]) for c in column for i in range(7)] for column in columns]
    return len(columns)-nmod_mat(flattened, PRIME).rank()


def candidate_cases():
    # Degrees <=4 are covered by the unique unramified-at-cusps trigonal pencil.
    # The inequality 7e/d <= 2+17/d gives the maximum degree 21.
    cases = []
    for degree in range(5, 22):
        for contact in range(1, (10+2*degree)//7+2):
            if 35*contact > 14*degree:
                pole_order = (degree+12)//7
                cases.append((degree, contact, pole_order))
    return cases


if __name__ == "__main__":
    cases = candidate_cases()
    assert len(RATIOS) == 22
    stats = {case: 0 for case in cases}
    for ratio in RATIOS:
        modulus, powers = cusp_powers(ratio, max(contact for _, contact, _ in cases))
        for case in cases:
            degree, contact, pole_order = case
            required = 7*pole_order-degree-5
            assert required > 0
            for exponent in range(1, 7):
                actual = interpolation_nullity(modulus, powers, pole_order, contact, exponent)
                stats[case] = max(stats[case], actual)
                assert actual < required, (ratio, exponent, degree, contact, actual, required)
    for (degree, contact, pole_order), maximum in stats.items():
        print(f"Degree {degree}, order {contact}: nullity at most {maximum}, "
              f"required {7*pole_order-degree-5} in L({pole_order}H)^2")
    print(f"All {len(cases)*6*len(RATIOS)} interpolation tests excluded.")
