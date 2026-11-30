"""Recover point counts for the length-seven quotient and Prym reductions."""

from fractions import Fraction
from json import loads
from math import comb
from pathlib import Path

from flint import nmod_mat, nmod_poly

CRITICAL = [-619173642240000, 0, 5276639821824, 0, -8131898880, 0, 823543]
CUSPS = [-5, 0, 0, 0, 0, 0, 0, 1]
ORDERS = {11: 10494744, 13: 20803743, 17: 88811768, 19: 120323308,
          53: 38461617989}
TORSION_FROBENIUS = [(71, 2), (19, 3), (29, 7), (43, 7), (53, 7)]


def good_model(prime, ratio):
    if prime <= 7:
        return False
    critical = nmod_poly(CRITICAL, prime)
    c = ratio.numerator * pow(ratio.denominator, -1, prime) % prime
    scaled = nmod_poly([a*pow(c, i, prime) for i, a in enumerate(CRITICAL)], prime)
    return critical.gcd(scaled).degree() == 0


def traces(prime, precision, extensions=6, odd=False, ratio=5):
    """Compute the trace sums, using odd powers of 1/x for the Prym."""
    modulus = prime**precision
    a, b = ratio.denominator, ratio.numerator
    terms = {(7, 0): a, (0, 0): -b, (5, 1): -14*a, (0, 1): 14*b,
             (3, 2): 49*a, (0, 2): -49*b, (1, 3): -36*a, (0, 3): 36*b}
    # At d=0 only the constant monomial occurs, in the even part.
    sums = [int(not odd)]*extensions
    for d in range(1, precision+1):
        exponent = (prime-1)*d
        width = 7*exponent+1
        polynomial = nmod_poly([0], modulus)
        for (i, j), coefficient in terms.items():
            polynomial[i+width*j] = coefficient
        power = polynomial**exponent
        lattice = [(i, j) for j in range(3*d + 1 - odd)
                   for i in range(7*d - 2*j + 1 - odd)]
        entries = []
        for i, j in lattice:
            for u, v in lattice:
                x, y = prime*i-u, prime*j-v + odd*((prime-1)//2)
                entries.append(int(power[x+width*y]) if 0 <= x < width
                               and 0 <= y <= 3*exponent else 0)
        size = len(lattice)
        matrix = nmod_mat(size, size, entries, modulus)
        running = matrix
        for r in range(extensions):
            trace = sum(int(running[i, i]) for i in range(size))
            sums[r] = (sums[r] + (-1)**d*comb(precision, d)*trace) % modulus
            if r < extensions-1:
                running = running*matrix
    return sums


def point_counts(prime, ratio=5):
    assert good_model(prime, ratio)
    precision = 4 if prime > 24 else 5
    modulus = prime**precision
    assert precision <= prime-1 and modulus > 24*prime**3
    factors = nmod_poly([-ratio.numerator, 0, 0, 0, 0, 0, 0, ratio.denominator], prime).factor()[1]
    counts = []
    for r, trace in enumerate(traces(prime, precision, ratio=ratio), 1):
        q = prime**r
        cusps = sum(factor.degree() for factor, _ in factors if r % factor.degree() == 0)
        residue = (q-1)**2*trace + 7 + cusps
        deviation = (residue-q-1+modulus//2) % modulus - modulus//2
        assert deviation**2 <= 144*q
        counts.append(q+1+deviation)
    return counts


def frobenius_coefficients(prime, power_sums):
    genus = len(power_sums)
    coefficients = [1]
    for j in range(1, genus+1):
        numerator = -sum(coefficients[j-i]*power_sums[i-1] for i in range(1, j+1))
        assert numerator % j == 0
        coefficients.append(numerator//j)
    coefficients += [coefficients[2*genus-i]*prime**(i-genus)
                     for i in range(genus+1, 2*genus+1)]
    return coefficients


def jacobian_order(prime, counts):
    power_sums = [prime**r+1-count for r, count in enumerate(counts, 1)]
    return sum(frobenius_coefficients(prime, power_sums))


def prym_frobenius(prime, ratio=5):
    """Recover the degree-eighteen Frobenius polynomial of the Prym."""
    assert good_model(prime, ratio)
    precision = 6
    modulus = prime**precision
    assert modulus**2 > 36**2*prime**9
    power_sums = []
    for r, trace in enumerate(traces(prime, precision, extensions=9, odd=True, ratio=ratio), 1):
        q = prime**r
        # The septic has thirteen points with xy=0, the quotient seven.
        # Their rational cusps have matching counts at every extension.
        residue = -(q-1)**2*trace - 6
        power_sum = (residue+modulus//2) % modulus - modulus//2
        assert power_sum**2 <= 324*q
        power_sums.append(power_sum)
    return power_sums, frobenius_coefficients(prime, power_sums)


if __name__ == "__main__":
    primes = set(ORDERS) | {prime for prime, _ in TORSION_FROBENIUS}
    counts = {prime: point_counts(prime) for prime in sorted(primes)}
    for prime, expected in ORDERS.items():
        assert jacobian_order(prime, counts[prime]) == expected
        print(f"p={prime}: counts {counts[prime]}, Jacobian order {expected}", flush=True)
    for prime, ell in TORSION_FROBENIUS:
        power_sums = [prime**r+1-count for r, count in enumerate(counts[prime], 1)]
        polynomial = nmod_poly(frobenius_coefficients(prime, power_sums)[::-1], ell)
        assert polynomial.degree() == 12 and polynomial.factor()[1] == [(polynomial, 1)]
        if ell == 2:
            assert pow(nmod_poly([0, 1], ell), 13, polynomial) == 1
        print(f"p={prime}, ell={ell}: Frobenius is irreducible on J[{ell}]")
    data = Path(__file__).with_name("length_seven_frobenius_data.gp").read_text(encoding="utf-8")
    profiles = loads(data.partition("length_seven_prym_traces = ")[2].split(";", 1)[0])
    assert len(profiles) == 6
    for prime, a, b, expected, degrees in profiles:
        ratio = Fraction(b, a)
        power_sums, coefficients = prym_frobenius(prime, ratio)
        assert power_sums == expected and sum(degrees) == 18
        print(f"c={ratio}, p={prime}: Prym traces {power_sums}, order {sum(coefficients)}")
