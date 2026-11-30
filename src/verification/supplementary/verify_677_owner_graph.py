"""Check the owner-graph exclusions or compute a general earlier-start bound."""

import argparse
from decimal import Decimal
from itertools import combinations
from math import factorial, gcd, lcm

import sys as _sys
from pathlib import Path as _Path
_V = _Path(__file__).resolve().parents[1]
_sys.path[:0] = [str(_V), str(_V / 'length_seven_curves'), str(_V / 'length_seven_search')]
from search_677 import defect
from search_677_centered import defect_ratios
from verify_677_transport import EARLIER_START_LIMIT


def rational_power_period(length, numerator_times_denominator):
    """Find the smallest r > 0 for which (b/a)**(r/k) is rational."""
    common = length
    remaining = numerator_times_denominator
    divisor = 2
    while divisor * divisor <= remaining:
        exponent = 0
        while remaining % divisor == 0:
            remaining //= divisor
            exponent += 1
        common = gcd(common, exponent)
        divisor += 1
    if remaining > 1:
        return length
    return length // common


def small_power_cutoff(length, max_defect, max_a):
    """Bound the maximal prime powers that the graph proof can discard."""
    equal_size = (
        max_a**(length - 1) * length
        * (3**(length - 1) + 1)**(length - 1) * 10**12
    )
    unequal_size = max_a**length * 10**(13 + 7 * (length - 1))
    coefficient = max(equal_size, unequal_size, 6 * 10**8)
    cutoff, modulus = 0, 1
    while True:
        next_modulus = lcm(modulus, cutoff + 1)
        residual = max_defect * next_modulus
        if coefficient * residual**length > EARLIER_START_LIMIT:
            return cutoff
        cutoff += 1
        modulus = next_modulus


def check(length):
    period = lcm(*range(1, length))
    defects = {defect(start, length) for start in range(period)}
    ratios = defect_ratios(defects)
    possible_sizes = set()
    for a, b in ratios:
        power_period = rational_power_period(length, a * b)
        if power_period <= 2 or b >= a * 3**length:
            raise ValueError(f"Unexpected leading root for length {length}, ratio {b}/{a}")
        possible_sizes.update(range(power_period, length, power_period))

    offsets = tuple(range(1 - length, length, 2))
    square_sum = sum(offset**2 for offset in offsets)
    for size in sorted(possible_sizes):
        for subset in combinations(offsets, size):
            if sum(subset) == 0 and length * sum(offset**2 for offset in subset) == size * square_sum:
                raise ValueError(f"Length {length} has an admissible proper component {subset}")

    cutoff = small_power_cutoff(length, max(defects), max(a for a, _ in ratios))
    return sorted(possible_sizes), cutoff


def general_start_bound(length, cutoff):
    residual = factorial(length - 1) * lcm(*range(1, cutoff + 1))
    error = (4 * length)**(2 * length)
    return max(
        2 * length**4,
        2**(length + 2) * residual,
        4 * residual * length * (length + 1)**length,
        4 * length * error * (4 * length**length)**(length - 1) * residual**(2 * length),
        residual**(2 * length) * length * (length**(length - 1) + 1)**(length - 1) * error,
        1 + factorial(2 * length) * (2 * residual * (length + 1)**length)**(2 * length),
    )


def main():
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument(
        "--bound", nargs=2, type=int, metavar=("LENGTH", "CUTOFF"),
        help="compute the general earlier-start threshold for a fixed length and cutoff",
    )
    args = parser.parse_args()
    if args.bound is not None:
        length, cutoff = args.bound
        if length < 5 or cutoff < 0:
            parser.error("length must be at least five and cutoff must be nonnegative")
        print(Decimal(general_start_bound(length, cutoff)))
        return

    print("Length | Proper sizes with rational leading ratio | Discard powers at most | Minimum owner pairs")
    for length in range(5, 13):
        sizes, cutoff = check(length)
        print(f"{length:>6} | {str(sizes):>39} | {cutoff:>22} | {2 * length:>19}")


if __name__ == "__main__":
    main()
