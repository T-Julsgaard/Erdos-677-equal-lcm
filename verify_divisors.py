"""Verify a finite lower bound for Erdős's two-colour divisor-sum problem."""

from math import isqrt, lcm


LIMIT = 1_000_000
# No subset of these distinct denominators has reciprocal sum 1.
# check_unit_fractions verifies this before the sieve uses the list.
DENOMINATORS = (2, 3, 4, 5, 7, 8, 9, 10, 11, 12, 13, 14, 21, 22, 26,
                35, 36, 39, 44, 55, 65, 195)


def subset_sums(values):
    sums = {0}
    for value in values:
        sums |= {total + value for total in sums}
    return sums


def check_no_subset_sum(values, target):
    """A subset splits uniquely into a subset of each half."""
    middle = len(values) // 2
    left = subset_sums(values[:middle])
    right = subset_sums(values[middle:])
    if any(target - total in right for total in left):
        raise ValueError(f"A subset sums to {target}")


def check_unit_fractions():
    scale = lcm(*DENOMINATORS)
    check_no_subset_sum([scale // k for k in DENOMINATORS], scale)


def proper_divisors(n):
    divisors = set()
    for d in range(1, isqrt(n) + 1):
        if n % d == 0:
            divisors.update((d, n // d))
    divisors.remove(n)
    return sorted(divisors, reverse=True)


def greedy_red(n, divisors):
    # Bit j records whether some subset of the red divisors sums to j.
    reachable = 1
    below_target = (1 << n) - 1
    red = []
    for d in divisors:
        if (reachable >> (n - d)) & 1:
            continue
        red.append(d)
        reachable |= (reachable << d) & below_target
    return red


def scan(limit):
    check_unit_fractions()
    red_denominators = set(DENOMINATORS)
    blue_totals = [0] * (limit + 1)
    # Enumerate each proper divisor d of n once as n = k*d with k >= 2.
    for k in range(2, limit + 1):
        if k in red_denominators:
            continue
        for d, n in enumerate(range(k, limit + 1, k), start=1):
            blue_totals[n] += d

    undecided = []
    individual_witnesses = 0
    for n in range(1, limit + 1):
        if blue_totals[n] < n:
            continue
        divisors = proper_divisors(n)
        red = greedy_red(n, divisors)
        if sum(divisors) - sum(red) < n:
            # Recheck the witness independently of the greedy bitset.
            check_no_subset_sum(red, n)
            individual_witnesses += 1
        else:
            undecided.append(n)
    return individual_witnesses, undecided


if __name__ == "__main__":
    individual, remaining = scan(LIMIT)
    print(f"Range: 1 through {LIMIT:,}")
    print(f"Excluded by the shared colouring rule: {LIMIT - individual - len(remaining):,}")
    print(f"Excluded by individually checked colourings: {individual:,}")
    print(f"Undecided ({len(remaining)}):", ", ".join(map(str, remaining)) or "none")
    print(f"Lower bound on n_2: {remaining[0] if remaining else LIMIT + 1:,}")
