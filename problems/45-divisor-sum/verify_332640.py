"""Verify local colouring results for the first undecided integer."""

from argparse import ArgumentParser
from math import comb

from verify_divisors import greedy_red, proper_divisors


TARGET = 332_640
TARGET_BIT = 1 << TARGET
MASK = 2 * TARGET_BIT - 1
MAXIMUM_TOTAL = 778_099


def subset_sums(divisors):
    """Record all subset sums up to and including TARGET in a bitset."""
    sums = 1
    for divisor in divisors:
        sums |= (sums << divisor) & MASK
    return sums


def verify_largest_111(divisors, greedy):
    prefix = divisors[:111]
    red = [d for d in prefix if d in greedy]
    blue = [d for d in prefix if d not in greedy]
    if (subset_sums(red) | subset_sums(blue)) & TARGET_BIT:
        raise ValueError("The claimed prefix colouring has a monochromatic sum")
    return prefix[-1], red


def find_heavy_class(divisors, minimum):
    """Find a class of the stated weight with no target sum, or exhaust the search."""
    pending = [(d, 1 << (TARGET - d)) for d in divisors]
    pair_bits = {}
    for d in divisors:
        for e in divisors:
            if e < d:
                byte, bit = divmod(TARGET - d - e, 8)
                pair_bits[d, e] = (byte, 1 << bit)

    def search(sums, chosen, total, available, available_weight):
        if total >= minimum:
            return chosen
        slack = total + available_weight - minimum
        if slack < 0:
            return None

        # A pair whose complement is reachable cannot both be taken. Disjoint
        # pairs each cost at least the smaller divisor in omitted weight.
        if len(chosen) >= 9 and len(available) > 4:
            preview = available[:40]
            encoded = sums.to_bytes((TARGET + 7) // 8, "little")
            paired = set()
            for i, (d, _) in enumerate(preview):
                if d in paired:
                    continue
                for e, _ in preview[i + 1:]:
                    byte, bit = pair_bits[d, e]
                    if e not in paired and encoded[byte] & bit:
                        slack -= e
                        if slack < 0:
                            return None
                        paired.update((d, e))
                        break

        d, _ = available[0]
        rest = available[1:]
        extended = (sums | sums << d) & MASK
        eligible = [(e, bit) for e, bit in rest if not extended & bit]
        eligible_weight = sum(e for e, _ in eligible)
        if total + d + eligible_weight >= minimum:
            result = search(extended, (*chosen, d), total + d, eligible, eligible_weight)
            if result is not None:
                return result
        if total + available_weight - d >= minimum:
            return search(sums, chosen, total, rest, available_weight - d)
        return None

    return search(1, (), 0, pending, sum(divisors))


def verify_maximum_total(divisors, greedy):
    if sum(greedy) != MAXIMUM_TOTAL or subset_sums(greedy) & TARGET_BIT:
        raise ValueError("The greedy class does not attain the claimed maximum")
    if find_heavy_class(divisors, MAXIMUM_TOTAL + 1) is not None:
        raise ValueError("Found a divisor class above the claimed maximum")
    return sum(divisors) - MAXIMUM_TOTAL


def forced_conflict(red_sums, blue_sums, uncoloured):
    """Check whether the exact subset-sum forcing rule derives a conflict."""
    while uncoloured:
        remaining = []
        for d, complement_bit in uncoloured:
            if red_sums & complement_bit:
                if blue_sums & complement_bit:
                    return True
                blue_sums |= (blue_sums << d) & MASK
            elif blue_sums & complement_bit:
                red_sums |= (red_sums << d) & MASK
            else:
                remaining.append((d, complement_bit))
        if len(remaining) == len(uncoloured):
            break
        uncoloured = remaining
    return False


def verify_distance(divisors, greedy, prefix_size, radius):
    """Check every prefix up to this Hamming distance from the greedy one."""
    prefix = [(d, d in greedy) for d in divisors[:prefix_size]]
    tail = [(d, 1 << (TARGET - d)) for d in divisors[prefix_size:]]

    def count_ruled_out(i, red_sums, blue_sums, flips_left):
        if (red_sums | blue_sums) & TARGET_BIT:
            remaining = len(prefix) - i
            return sum(comb(remaining, j) for j in range(min(remaining, flips_left) + 1))
        if i == len(prefix):
            return int(forced_conflict(red_sums, blue_sums, tail))
        d, is_red = prefix[i]
        with_red = red_sums | (red_sums << d) & MASK
        with_blue = blue_sums | (blue_sums << d) & MASK
        if is_red:
            same = (with_red, blue_sums)
            flipped = (red_sums, with_blue)
        else:
            same = (red_sums, with_blue)
            flipped = (with_red, blue_sums)
        ruled_out = count_ruled_out(i + 1, *same, flips_left)
        if flips_left:
            ruled_out += count_ruled_out(i + 1, *flipped, flips_left - 1)
        return ruled_out

    # Fix the largest divisor to red by exchanging the colour names if needed.
    if not prefix[0][1]:
        raise ValueError("The greedy colour of the largest divisor must be red")
    checked = sum(comb(prefix_size - 1, j) for j in range(radius + 1))
    excluded = count_ruled_out(1, 1 | (1 << prefix[0][0]), 1, radius)
    return excluded, checked


def main():
    parser = ArgumentParser(description=__doc__)
    parser.add_argument("--prefix", type=int, default=70)
    parser.add_argument("--radius", type=int, default=4)
    args = parser.parse_args()
    divisors = proper_divisors(TARGET)
    if not 0 <= args.radius < args.prefix <= len(divisors):
        parser.error("require 0 <= radius < prefix <= number of proper divisors")
    greedy = set(greedy_red(TARGET, divisors))
    least, red = verify_largest_111(divisors, greedy)
    print(f"Avoiding colouring on the largest 111 divisors (all d >= {least})")
    print("Red divisors:", ", ".join(map(str, red)), flush=True)
    minimum_colour_total = verify_maximum_total(divisors, greedy)
    print(f"Maximum total without a target sum is {MAXIMUM_TOTAL:,}. "
          f"An avoiding colouring needs each total to be at least {minimum_colour_total:,}.",
          flush=True)
    excluded, checked = verify_distance(divisors, greedy, args.prefix, args.radius)
    print(f"Rule out {excluded:,} of {checked:,} colourings within distance {args.radius} "
          f"on the largest {args.prefix} divisors")
    if excluded != checked:
        raise SystemExit(1)


if __name__ == "__main__":
    main()
