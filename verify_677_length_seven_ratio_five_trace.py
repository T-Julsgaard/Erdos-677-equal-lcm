"""Recover the ratio-five quotient's point counts using Harvey's trace formula."""

from math import comb

from flint import nmod_mat, nmod_poly

TERMS = {(7, 0): 1, (0, 0): -5, (5, 1): -14, (0, 1): 70,
         (3, 2): 49, (0, 2): -245, (1, 3): -36, (0, 3): 180}
CRITICAL = [-619173642240000, 0, 5276639821824, 0, -8131898880, 0, 823543]
CUSPS = [-5, 0, 0, 0, 0, 0, 0, 1]
ORDERS = {11: 10494744, 13: 20803743, 17: 88811768, 19: 120323308,
          53: 38461617989}


def traces(prime, precision):
    """Compute the six trace sums with tau=1 in Harvey's formula."""
    modulus = prime**precision
    sums = [1]*6                    # The d=0 matrix is (1).
    for d in range(1, precision+1):
        exponent = (prime-1)*d
        width = 7*exponent+1
        polynomial = nmod_poly([0], modulus)
        for (i, j), coefficient in TERMS.items():
            polynomial[i+width*j] = coefficient
        power = polynomial**exponent
        lattice = [(i, j) for j in range(3*d+1) for i in range(7*d-2*j+1)]
        entries = []
        for i, j in lattice:
            for u, v in lattice:
                x, y = prime*i-u, prime*j-v
                entries.append(int(power[x+width*y]) if 0 <= x < width
                               and 0 <= y <= 3*exponent else 0)
        size = len(lattice)
        matrix = nmod_mat(size, size, entries, modulus)
        running = matrix
        for r in range(6):
            trace = sum(int(running[i, i]) for i in range(size))
            sums[r] = (sums[r] + (-1)**d*comb(precision, d)*trace) % modulus
            if r < 5:
                running = running*matrix
    return sums


def point_counts(prime):
    critical = nmod_poly(CRITICAL, prime)
    scaled = nmod_poly([a*pow(5, i, prime) for i, a in enumerate(CRITICAL)], prime)
    assert critical.gcd(scaled).degree() == 0
    precision = 4 if prime > 24 else 5
    modulus = prime**precision
    assert precision <= prime-1 and modulus > 24*prime**3
    factors = nmod_poly(CUSPS, prime).factor()[1]
    counts = []
    for r, trace in enumerate(traces(prime, precision), 1):
        q = prime**r
        cusps = sum(factor.degree() for factor, _ in factors if r % factor.degree() == 0)
        residue = (q-1)**2*trace + 7 + cusps
        deviation = (residue-q-1+modulus//2) % modulus - modulus//2
        assert deviation**2 <= 144*q
        counts.append(q+1+deviation)
    return counts


def jacobian_order(prime, counts):
    power_sums = [prime**r+1-count for r, count in enumerate(counts, 1)]
    coefficients = [1]
    for j in range(1, 7):
        numerator = -sum(coefficients[j-i]*power_sums[i-1] for i in range(1, j+1))
        assert numerator % j == 0
        coefficients.append(numerator//j)
    coefficients += [coefficients[12-i]*prime**(i-6) for i in range(7, 13)]
    return sum(coefficients)


if __name__ == "__main__":
    for prime, expected in ORDERS.items():
        counts = point_counts(prime)
        assert jacobian_order(prime, counts) == expected
        print(f"p={prime}: counts {counts}, Jacobian order {expected}", flush=True)
