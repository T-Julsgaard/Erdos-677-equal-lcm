"""Check the owner-graph exclusions for lengths five through twelve."""

from itertools import combinations
from math import gcd, lcm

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


def main():
    print("Length | Proper sizes with rational leading ratio | Discard powers at most | Minimum owner pairs")
    for length in range(5, 13):
        sizes, cutoff = check(length)
        print(f"{length:>6} | {str(sizes):>39} | {cutoff:>22} | {2 * length:>19}")


if __name__ == "__main__":
    main()
