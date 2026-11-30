"""Rule out proper-power product ratios using finite, exact searches."""

import argparse
from fractions import Fraction
from itertools import product
from math import isqrt, lcm, prod

import sys as _sys
from pathlib import Path as _Path
_V = _Path(__file__).resolve().parents[1]
_sys.path[:0] = [str(_V), str(_V / 'length_seven_curves'), str(_V / 'length_seven_search')]
from search_677_centered import centered_candidates
from verify_677_all_edges import entry_product, multiply


def power_ratios(length):
    """Return (a, b) -> (e, v, u), where a=v**e and b=u**e with e | length."""
    differences = {}
    for prime in range(2, length):
        if any(prime % divisor == 0 for divisor in range(2, isqrt(prime) + 1)):
            continue
        powers = [prime]
        while powers[-1] * prime < length:
            powers.append(powers[-1] * prime)
        exponents = {
            sum((start + length) // power - start // power - 1 for power in powers)
            for start in range(powers[-1])
        }
        differences[prime] = {later - earlier for earlier in exponents for later in exponents}

    ratios = {}
    for exponent in range(2, length + 1):
        if length % exponent:
            continue
        local_roots = [
            [Fraction(prime)**(difference // exponent) for difference in values
             if difference % exponent == 0]
            for prime, values in differences.items()
        ]
        for factors in product(*local_roots):
            root = prod(factors)
            if root > 1:
                v, u = root.denominator, root.numerator
                ratios[v**exponent, u**exponent] = (exponent, v, u)
    return ratios


def derivative(coefficients):
    return [degree * value for degree, value in enumerate(coefficients) if degree]


def approximation_bounds(length, degree):
    """Bound the error by C/x and ensure a monotone ratio above a threshold."""
    f = entry_product(length, 1)
    reversed_f = f[::-1]
    series = [Fraction(1)]
    for j in range(1, degree + 1):
        # length*f_rev*series' = degree*f_rev'*series.
        coefficient = sum(
            ((length + degree) * i - length * j) * reversed_f[i] * series[j - i]
            for i in range(1, j + 1)
        ) / (length * j)
        series.append(coefficient)
    denominator = lcm(*(coefficient.denominator for coefficient in series))
    g = [int(denominator * coefficient) for coefficient in reversed(series)]

    # Bound the absolute series at z=1/radius_inverse by 2**(length-1).
    # For x >= 2*radius_inverse the remaining error is at most C/x.
    radius_inverse = 2 * (length - 1)
    error_constant = denominator * 2**length * radius_inverse**(degree + 1)

    # For x above this bound, g(x) >= denominator*x**degree/2.
    positivity_bound = (2 * sum(map(abs, g[:-1])) + denominator - 1) // denominator
    size = length + degree
    slope = [degree * left - length * right for left, right in zip(
        multiply(derivative(f), g, size), multiply(f, derivative(g), size)
    )]
    while slope and not slope[-1]:
        slope.pop()
    if not slope:
        raise ValueError("The ratio f**degree/g**length must be nonconstant")
    sign_bound = 1 + sum(map(abs, slope[:-1])) // abs(slope[-1])
    return max(2 * radius_inverse, positivity_bound, sign_bound), error_constant


def verify_length(length):
    ratios = power_ratios(length)
    if not ratios:
        return []
    bounds = {
        length // exponent: approximation_bounds(length, length // exponent)
        for exponent in {root[0] for root in ratios.values()}
    }
    verified = []
    for (a, b), (exponent, v, u) in sorted(ratios.items()):
        threshold, error_constant = bounds[length // exponent]
        rounding_bound = 1 + (u + v) * error_constant
        # The large-start proof applies as soon as n+1 reaches the threshold.
        last_start = max(threshold, rounding_bound) - 2
        offset = length + 1
        for x, y in centered_candidates(length, a, b, 2 * last_start + offset):
            if (x - offset) % 2 or (y - offset) % 2:
                continue
            n, m = (x - offset) // 2, (y - offset) // 2
            if m - n < length:
                continue
            if a * prod(range(m + 1, m + length + 1)) == b * prod(range(n + 1, n + length + 1)):
                raise ValueError(f"Disjoint product solution at length {length}, ratio {b}/{a}: {n}, {m}")
        verified.append((Fraction(b, a), last_start))
    return verified


def main():
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("--max-length", type=int, default=30, help="last length to check (default: 30)")
    args = parser.parse_args()
    if args.max_length < 5:
        parser.error("max-length must be at least five")

    count = 0
    for length in range(5, args.max_length + 1):
        verified = verify_length(length)
        if verified:
            ratios = ", ".join(str(ratio) for ratio, _ in verified)
            last_start = max(bound for _, bound in verified)
            print(f"Length {length}: excluded {ratios} (earlier-start bound {last_start}).", flush=True)
        count += len(verified)
    print(f"Excluded all {count} proper-power cases for lengths 5 through {args.max_length}.")


if __name__ == "__main__":
    main()
