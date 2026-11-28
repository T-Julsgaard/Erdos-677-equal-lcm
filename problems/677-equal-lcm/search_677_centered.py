"""Check Erdős #677 up to a bound on the earlier block's start."""

import argparse
from math import gcd, lcm

from search_677 import block_lcm, defect


def defect_ratios(defects):
    """List reduced ratios b/a > 1 of two values in the defect period."""
    values = sorted(set(defects))
    ratios = set()
    for index, earlier in enumerate(values):
        for later in values[index + 1:]:
            common = gcd(earlier, later)
            ratios.add((earlier // common, later // common))
    return sorted(ratios)


def scaled_root(length, a, b, scale):
    """Compute floor(scale * (b/a)**(1/length)) by integer comparisons."""
    target = b * scale**length // a
    if not target:
        return 0

    # Integer Newton iteration starts above the root and cannot go below
    # its floor. It decreases until the current value is that floor.
    root = 1 << ((target.bit_length() + length - 1) // length)
    while True:
        updated = ((length - 1) * root + target // root**(length - 1)) // length
        if updated >= root:
            return root
        root = updated


def convergents(numerator, denominator):
    """Yield the continued-fraction convergents of a positive rational."""
    previous_p, p = 0, 1
    previous_q, q = 1, 0
    while denominator:
        term, remainder = divmod(numerator, denominator)
        previous_p, p = p, term * p + previous_p
        previous_q, q = q, term * q + previous_q
        yield p, q
        numerator, denominator = denominator, remainder


def centered_candidates(length, a, b, max_center):
    """Enumerate a superset of positive centers X,Y of product solutions."""
    scale = 4 * max_center**2
    root = scaled_root(length, a, b, scale)
    square_sum = sum(offset**2 for offset in range(length - 1, 0, -2))
    error_constant = (root // scale + 1) * square_sum
    fractions = iter(convergents(root, scale))
    p, q = next(fractions)
    previous_q, inverse_sign = 0, -1
    following = next(fractions, None)

    lower = 1
    while lower <= max_center:
        upper = min(2 * lower - 1, max_center)
        while following is not None and following[1] <= lower:
            previous_q = q
            inverse_sign = -inverse_sign
            p, q = following
            following = next(fractions, None)

        first = max(lower, length + 1)
        lower *= 2
        if first > upper:
            continue

        # For a solution, p*X - q*Y lies strictly between the linear lower
        # bound and the convex upper bound, whose extrema occur at endpoints.
        lower_error = p * scale - q * (root + 1)
        upper_error = p * scale - q * root
        bound = error_constant
        if first**2 >= 2 * square_sum:
            bound = (2 * error_constant + length - 1) // length
        cross_min = min(lower_error * first, lower_error * upper) // scale + 1
        cross_max = max(
            (upper_error * endpoint**2 + q * bound * scale - 1) // (scale * endpoint)
            for endpoint in (first, upper)
        )
        # Adjacent convergents have determinant alternating between -1 and 1.
        inverse = inverse_sign * previous_q
        for cross in range(cross_min, cross_max + 1):
            x0 = first + (inverse * cross - first) % q
            if x0 > upper:
                continue
            y = (p * x0 - cross) // q
            for x in range(x0, upper + 1, q):
                yield x, y
                y += p


def collisions_at_ratio(length, max_start, min_gap, defects, a, b):
    """Yield collisions at a specified reduced product ratio b/a."""
    period = len(defects)
    center_offset = length + 1
    max_center = 2 * max_start + center_offset
    for x, y in centered_candidates(length, a, b, max_center):
        if (x - center_offset) % 2 or (y - center_offset) % 2:
            continue
        n = (x - center_offset) // 2
        m = (y - center_offset) // 2
        if m - n < min_gap:
            continue
        if b * defects[n % period] != a * defects[m % period]:
            continue
        common = block_lcm(n, length)
        if common == block_lcm(m, length):
            yield n, m, common


def collisions(length, max_start, min_gap=None):
    if min_gap is None:
        min_gap = length
    period = lcm(*range(1, length))
    defects = [defect(start, length) for start in range(period)]
    for a, b in defect_ratios(defects):
        yield from collisions_at_ratio(length, max_start, min_gap, defects, a, b)


def main():
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument(
        "--max-start", type=int, default=10**100,
        help="earlier start n, inclusive (default: 10^100)",
    )
    parser.add_argument(
        "--max-length", type=int, default=12,
        help="check lengths 5 through this value (default: 12)",
    )
    args = parser.parse_args()
    if args.max_start < 0 or args.max_length < 5:
        parser.error("max-start must be nonnegative and max-length must be at least five")

    print(f"Checking earlier starts n <= {args.max_start}.", flush=True)
    for length in range(5, args.max_length + 1):
        collision = next(collisions(length, args.max_start), None)
        if collision is not None:
            print(f"Length {length} collision (n, m, LCM): {collision}")
            return 1
        print(f"Length {length} has no collision in this range.", flush=True)
    return 0


if __name__ == "__main__":
    raise SystemExit(main())
