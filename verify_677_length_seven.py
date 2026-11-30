"""Extend the exact length-seven search using the links at offsets -2 and 2."""

import argparse
from concurrent.futures import ProcessPoolExecutor
from itertools import repeat
from math import gcd

from search_677 import defect
from search_677_centered import defect_ratios, scaled_root
from verify_677_all_edges import all_edges_threshold, find_collision


LENGTH = 7
LINK_CUTOFF = 100
COMMON_DIVISOR = (LINK_CUTOFF + 1)**4
ERROR_NUMERATOR = 40


def largest_partial_quotient(numerator, denominator):
    """Read the exact Euclidean quotients, batching common prefixes."""
    largest = 0
    while denominator:
        shift = max(0, denominator.bit_length() - 64)
        if shift:
            top_numerator = numerator >> shift
            top_denominator = denominator >> shift
            # The true fraction lies strictly between these two endpoints.
            lo_n, lo_d = top_numerator, top_denominator + 1
            hi_n, hi_d = top_numerator + 1, top_denominator
            a, b, c, d = 1, 0, 0, 1
            while lo_d and hi_d:
                lo_quotient, lo_remainder = divmod(lo_n, lo_d)
                hi_quotient, hi_remainder = divmod(hi_n, hi_d)
                if lo_quotient != hi_quotient:
                    break
                largest = max(largest, lo_quotient)
                a, b, c, d = c, d, a - lo_quotient*c, b - lo_quotient*d
                lo_n, lo_d = lo_d, lo_remainder
                hi_n, hi_d = hi_d, hi_remainder
            if a != 1 or b != 0 or c != 0 or d != 1:
                numerator, denominator = a*numerator + b*denominator, c*numerator + d*denominator
                continue
        quotient, remainder = divmod(numerator, denominator)
        largest = max(largest, quotient)
        numerator, denominator = denominator, remainder
    return largest


def check_ratio(ratio, max_center, use_flint):
    a, b = ratio
    # This scale makes the dyadic error smaller than 1/(G*q)^2 for
    # q <= (max_center^2 - 4)/G, where G is the common divisor bound.
    scale = 1 << (4*max_center.bit_length())
    if use_flint:
        from flint import fmpz

        numerator = int((fmpz(b*b) * fmpz(scale)**LENGTH // (a*a)).root(LENGTH))
    else:
        numerator = scaled_root(LENGTH, a*a, b*b, scale)

    if scale // gcd(numerator, scale) <= (max_center**2 - 4) // COMMON_DIVISOR:
        raise AssertionError(f"Dyadic denominator is too small at ratio {b}/{a}")
    largest = largest_partial_quotient(numerator, scale)
    # Every earlier convergent has error greater than 1/((largest+2)*q^2).
    if (largest + 2)*(ERROR_NUMERATOR + 1) > COMMON_DIVISOR**2:
        raise AssertionError(f"Unresolved partial quotient {largest} at ratio {b}/{a}")
    return ratio, largest


def main():
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("--exponent", type=int, default=65536)
    parser.add_argument("--workers", type=int, default=1)
    parser.add_argument("--flint", action="store_true", help="use python-flint for integer roots")
    args = parser.parse_args()
    if args.exponent < 16 or args.workers < 1:
        parser.error("require exponent >= 16 and workers >= 1")

    link_bound = all_edges_threshold(LENGTH, LINK_CUTOFF, 1, args.workers)
    witness = find_collision(LENGTH, link_bound, args.workers)
    if witness is not None:
        raise AssertionError(f"Collision (earlier start, later start, LCM): {witness}")
    print(f"Replayed the 49-link certificate through n < 2^{link_bound.bit_length()}.", flush=True)

    max_center = (1 << args.exponent) + 4
    ratios = defect_ratios([defect(start, LENGTH) for start in range(60)])
    if args.workers == 1:
        results = [check_ratio(ratio, max_center, args.flint) for ratio in ratios]
    else:
        with ProcessPoolExecutor(max_workers=args.workers) as pool:
            results = list(pool.map(check_ratio, ratios, repeat(max_center), repeat(args.flint)))
    ratio, largest = max(results, key=lambda result: result[1])
    print(f"Largest partial quotient across {len(results)} dyadics: {largest} at ratio {ratio[1]}/{ratio[0]}.")
    print(f"No length-seven collision through n = 2^{args.exponent}, with unrestricted m.")


if __name__ == "__main__":
    main()
