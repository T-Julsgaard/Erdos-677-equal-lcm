"""Verify the transport and common-LCM prime-count bounds in RESEARCH.md."""

from math import factorial, gcd, lcm

import sys as _sys
from pathlib import Path as _Path
_V = _Path(__file__).resolve().parents[1]
_sys.path[:0] = [str(_V), str(_V / 'length_seven_curves'), str(_V / 'length_seven_search')]
from search_677 import SCALE, defect, scaled_slope
from verify_677_two_prime import largest_prime_power_parts, start_multiplier


EARLIER_START_LIMIT = 10**370  # Checked by search_677_centered.py.


def offset_start_multiplier(length, a, b, earlier_defect):
    """Bound n by this multiplier times s**length for an offset cover."""
    u_bound = 1
    while a * (u_bound + 1)**length < b:
        u_bound += 1
    radius = u_bound * (length - 1)
    root_distance = 2 * u_bound**length + (u_bound + 2)**length
    gap_multiplier = (
        5 * length * radius * (a * earlier_defect)**length
        * u_bound**length * root_distance**(length - 1)
    )
    slope = scaled_slope(length, a, b)
    numerator = max(8 * length * radius, gap_multiplier) * (slope + 1)
    return (numerator + SCALE - 1) // SCALE


def check(length):
    period = lcm(*range(1, length))
    defects = sorted({defect(start, length) for start in range(period)})
    charge = largest_prime_power_parts(factorial(length - 1), 2)
    forced_diagonal_limit = 0
    offset_multiplier = 0
    for index, earlier in enumerate(defects):
        for later in defects[index + 1:]:
            shared_defect = gcd(earlier, later)
            a, b = earlier // shared_defect, later // shared_defect
            ignored_part = shared_defect * period
            two_site_bound = start_multiplier(length, a, b) * (charge * ignored_part**2)**length
            forced_diagonal_limit = max(forced_diagonal_limit, two_site_bound)
            offset_multiplier = max(
                offset_multiplier, offset_start_multiplier(length, a, b, earlier)
            )
    if max(forced_diagonal_limit, offset_multiplier) > EARLIER_START_LIMIT:
        raise ValueError(f"Earlier-start certificate does not cover length {length}")

    cofactor_exponent = 0
    while offset_multiplier * 10**(length * (cofactor_exponent + 1)) <= EARLIER_START_LIMIT:
        cofactor_exponent += 1
    return cofactor_exponent


def check_cubic_limit():
    """Check the irrational coefficient of the length-nine norm limit."""
    length = 9
    period = lcm(*range(1, length))
    defects = {defect(start, length) for start in range(period)}
    if sorted(e for e in defects if 8 * e in defects) != [144, 720, 1008, 5040]:
        raise ValueError("Unexpected defects for the cubic ratio")

    def multiply(left, right):
        result = [0, 0, 0]
        for i, x in enumerate(left):
            for j, y in enumerate(right):
                # Reduce modulo alpha**3 - 2 and 7.
                power = i + j
                result[power % 3] += x * y * (2 if power >= 3 else 1)
        return tuple(value % 7 for value in result)

    theta = (1, 1, 1)
    w = (-161, -99, 180)
    eta3 = (0, 10, -5)
    for tau in range(7):
        term = multiply(w, (3 * (tau + 60), -90, -45))
        a3 = tuple(99 * x + y for x, y in zip(eta3, term))
        b3 = tuple(180 * x - y for x, y in zip(eta3, term))
        square_a = multiply(a3, a3)
        cross = multiply((0, 1, 0), multiply(a3, b3))
        square_b = multiply((0, 0, 1), multiply(b3, b3))
        quadratic = tuple(x - y + z for x, y, z in zip(square_a, cross, square_b))
        outer = multiply(theta, (9801, -17820, 32400))
        coeff = multiply(outer, quadratic)[2]
        if coeff != (6 + 5 * tau**2) % 7 or coeff == 0:
            raise ValueError(f"Could not certify the norm limit at tau = {tau} mod 7")


def main():
    print("Length | Minimum occupied offsets | Minimum distinct LCM primes | Offset cofactor cutoff")
    for length in range(5, 13):
        exponent = check(length)
        print(f"{length:>6} | {length + 1:>24} | {length + 3:>27} | 10^{exponent}")
    check_cubic_limit()
    print("Length 9 and product ratio 8 require at least 11 shifts and 13 distinct LCM primes.")


if __name__ == "__main__":
    main()
