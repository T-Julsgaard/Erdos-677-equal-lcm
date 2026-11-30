"""Find fixed-point-free Frobenius powers on J[2], J[3] and P[3] at all 22 ratios.

For each ratio and module, search good primes for a Frobenius element whose
characteristic polynomial modulo ell is squarefree and has a power of prime
order r >= 7 without a nonzero fixed vector.
"""

from concurrent.futures import ProcessPoolExecutor
from fractions import Fraction
from math import gcd, isqrt

from flint import nmod_poly

from verify_677_length_seven_cusp_contact import RATIOS
from verify_677_length_seven_ratio_five_division import eigenvalue_order
from verify_677_length_seven_ratio_five_trace import (
    frobenius_coefficients, good_model, point_counts, prym_frobenius,
)

PRIMES = [p for p in range(11, 400, 2) if all(p % d for d in range(3, isqrt(p)+1, 2))]


def prime_factors(n):
    factors, d = [], 2
    while d*d <= n:
        if n % d == 0:
            factors.append(d)
            while n % d == 0:
                n //= d
        d += 1
    if n > 1:
        factors.append(n)
    return factors


def fixed_point_free_prime(coefficients, ell):
    """Return a prime r >= 7 such that a power of Frobenius has order r and no fixed vector."""
    polynomial = nmod_poly(coefficients, ell)
    if polynomial.gcd(polynomial.derivative()).degree() > 0:
        return None
    orders = [eigenvalue_order(factor, ell) for factor, _ in polynomial.factor()[1]]
    total = 1
    for order in orders:
        total = total*order//gcd(total, order)
    for r in prime_factors(total):
        if r < 7:
            continue
        top = 1
        while total % (top*r) == 0:
            top *= r
        # F^(total/r) has eigenvalue lambda^(total/r); it is 1 exactly when the
        # r-part of the order of lambda is smaller than that of total.
        if all(order % top == 0 for order in orders):
            return r
    return None


def quotient_coefficients(prime, ratio):
    counts = point_counts(prime, ratio)
    traces = [prime**j+1-count for j, count in enumerate(counts, 1)]
    return frobenius_coefficients(prime, traces)[::-1]


def witnesses(ratio):
    found = {}
    for prime in PRIMES:
        if len(found) == 3:
            break
        if ratio.numerator*ratio.denominator % prime == 0 or not good_model(prime, ratio):
            continue
        if ("J", 2) not in found or ("J", 3) not in found:
            quotient = quotient_coefficients(prime, ratio)
            for ell in (2, 3):
                if ("J", ell) not in found:
                    r = fixed_point_free_prime(quotient, ell)
                    if r:
                        found[("J", ell)] = (prime, r)
        if ("P", 3) not in found:
            _, prym = prym_frobenius(prime, ratio)
            r = fixed_point_free_prime(prym[::-1], 3)
            if r:
                found[("P", 3)] = (prime, r)
    return ratio, found


if __name__ == "__main__":
    assert len(RATIOS) == 22
    with ProcessPoolExecutor(max_workers=8) as pool:
        for ratio, found in pool.map(witnesses, RATIOS):
            assert len(found) == 3, (ratio, found)
            text = ", ".join(f"{name}[{ell}] at p={p} (order {r})"
                             for (name, ell), (p, r) in sorted(found.items()))
            print(f"{ratio}: {text}", flush=True)
    print("Every ratio has fixed-point-free elements of prime order at least 7 on J[2], J[3] and P[3].")
