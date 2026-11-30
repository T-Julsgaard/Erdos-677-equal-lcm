"""Verify cofactor cutoffs for the two-prime-power gap exclusion."""

from math import factorial, lcm

import sys as _sys
from pathlib import Path as _Path
_V = _Path(__file__).resolve().parents[1]
_sys.path[:0] = [str(_V), str(_V / 'length_seven_curves'), str(_V / 'length_seven_search')]
from search_677 import SCALE, defect, scaled_slope
from search_677_centered import defect_ratios


EARLIER_START_LIMIT = 10**250  # Verified by search_677_centered.py.


def largest_prime_power_parts(number, limit):
    """Multiply the largest prime-power factors of number, up to limit factors."""
    parts = []
    divisor = 2
    while divisor * divisor <= number:
        power = 1
        while number % divisor == 0:
            number //= divisor
            power *= divisor
        if power > 1:
            parts.append(power)
        divisor += 1
    if number > 1:
        parts.append(number)
    result = 1
    for power in sorted(parts, reverse=True)[:limit]:
        result *= power
    return result


def start_multiplier(length, a, b):
    """Bound n using n+1 < theta*d and the two-site gap inequality."""
    difference = b - a
    slope = scaled_slope(length, a, b)
    upper = difference - a + (difference * (slope + 1) + SCALE - 1) // SCALE
    derivative = length * (
        a * (upper + b)**(length - 1) + b * (upper + a)**(length - 1)
    )
    reflected = a * max(upper, b)**length + b * max(upper, a)**length
    gap_multiplier = difference * (length - 1) * derivative * reflected
    return (gap_multiplier * (slope + 1) + SCALE - 1) // SCALE


def cofactor_cutoff(length, multiplier, charge):
    """Return the largest s certified by the earlier-start check."""
    power = 2 * length
    target = EARLIER_START_LIMIT // (multiplier * charge**length)
    lower, upper = 0, 1
    while upper**power <= target:
        upper *= 2
    while upper - lower > 1:
        middle = (lower + upper) // 2
        if middle**power <= target:
            lower = middle
        else:
            upper = middle
    return lower


def main():
    print("Length | Any two prime bases | Both prime bases at least the length")
    for length in range(5, 13):
        period = lcm(*range(1, length))
        ratios = defect_ratios(defect(start, length) for start in range(period))
        multiplier = max(start_multiplier(length, a, b) for a, b in ratios)
        charge = largest_prime_power_parts(factorial(length - 1), 2)
        any_bases = cofactor_cutoff(length, multiplier, charge)
        large_bases = cofactor_cutoff(length, multiplier, 1)
        print(f"{length:>6} | {any_bases:>19,} | {large_bases:>36,}")


if __name__ == "__main__":
    main()
