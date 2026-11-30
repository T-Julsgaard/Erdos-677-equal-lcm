"""Bound missing edges in the prime-power graph of an equal-LCM pair."""

import argparse
from concurrent.futures import ProcessPoolExecutor
from fractions import Fraction
from itertools import repeat
from math import gcd, lcm

import sys as _sys
from pathlib import Path as _Path
_sys.path.insert(0, str(_Path(__file__).resolve().parents[1]))
from search_677 import defect
from search_677_centered import collisions, collisions_at_ratio, defect_ratios, scaled_root


def multiply(f, g, size):
    """Multiply modulo z**size, with coefficients in ascending order."""
    result = [0] * size
    for i, a in enumerate(f[:size]):
        if a:
            for j, b in enumerate(g[:size - i]):
                result[i + j] += a * b
    return result


def compose_at_series(f, g, size):
    value = [0] * size
    for coefficient in reversed(f):
        value = multiply(value, g, size)
        value[0] += coefficient
    return value


def entry_product(length, slot):
    f = [1]
    for h in range(1, length + 1):
        f = multiply(f, [h - slot, 1], len(f) + 1)
    return f


def kernel_vector(rows, width):
    """Return one nonzero rational vector in the kernel."""
    pivots = []
    for col in range(width):
        top = len(pivots)
        index = next((i for i in range(top, len(rows)) if rows[i][col]), None)
        if index is None:
            continue
        rows[top], rows[index] = rows[index], rows[top]
        pivot = rows[top][col]
        for i in range(top + 1, len(rows)):
            factor = rows[i][col]
            if factor:
                common = gcd(pivot, factor)
                row = [pivot//common*p - factor//common*q
                       for p, q in zip(rows[i], rows[top])]
                content = gcd(*row) or 1
                rows[i] = [entry//content for entry in row]
        pivots.append(col)
    vector = [0] * width
    vector[next(i for i in range(width) if i not in pivots)] = 1
    for col, row in reversed(list(zip(pivots, rows))):
        vector[col] = -Fraction(sum(row[i]*vector[i] for i in range(col + 1, width)), row[col])
    return vector


def auxiliary_polynomial(f, g, ratio, decay):
    """Construct the coefficients of H(z,w) and return its series order."""
    length = len(f) - 1
    order = length * (decay - 1) + length * (length - 1) // 2 + 1
    # In the coordinate z = base*Z the truncated root has integer coefficients.
    base = ratio.denominator * g[1]**2
    powers = [base**j for j in range(order)]
    target = [0] + [ratio.numerator*c*(powers[j]//ratio.denominator)
                    for j, c in enumerate(f[1:], 1)]
    target.extend([0] * (order - len(target)))
    root = [0] * order
    for j in range(1, order):
        remainder = compose_at_series(g, root, j + 1)[j]
        root[j], residual = divmod(target[j] - remainder, g[1])
        assert residual == 0
    assert compose_at_series(g, root, order) == target

    # Columns of (g(w)-g(root))/(w-root) in the variable w, truncated in z.
    quotient = [[0] * order for _ in range(length)]
    quotient[-1][0] = 1
    for j in range(length - 2, -1, -1):
        quotient[j] = multiply(root, quotient[j + 1], order)
        quotient[j][0] += g[j + 1]

    rows = [
        quotient[w_power][:z_power + 1][::-1] + [0] * (order - 1 - z_power)
        for w_power in range(length)
        for z_power in range(order - decay - w_power + 1, order)
    ]
    assert len(rows) < order
    h = kernel_vector(rows, order)
    columns = [
        [Fraction(c, power) for c, power in zip(multiply(h, column, order), powers)]
        for column in quotient
    ]
    scale = lcm(*(c.denominator for column in columns for c in column))
    integer_columns = [[int(scale*c) for c in column] for column in columns]
    content = gcd(*(c for column in integer_columns for c in column))
    assert content > 0
    integer_columns = [[c // content for c in column] for column in integer_columns]
    assert all(
        not c or i + j <= order - decay
        for j, column in enumerate(integer_columns) for i, c in enumerate(column)
    )
    return integer_columns, order


def evaluate(coefficients, value):
    result = 0
    for c in reversed(coefficients):
        result = result * value + c
    return result


def sylvester_determinant(f, g):
    """Evaluate a resultant of fixed degrees by fraction-free elimination."""
    p, q = len(f) - 1, len(g) - 1
    matrix = [
        [0] * j + coefficients[::-1] + [0] * (count - j - 1)
        for coefficients, count in ((f, q), (g, p)) for j in range(count)
    ]
    previous = sign = 1
    for j in range(p + q - 1):
        index = next((i for i in range(j, p + q) if matrix[i][j]), None)
        if index is None:
            return 0
        if index != j:
            matrix[j], matrix[index] = matrix[index], matrix[j]
            sign = -sign
        pivot = matrix[j][j]
        for i in range(j + 1, p + q):
            for col in range(j + 1, p + q):
                numerator = pivot*matrix[i][col] - matrix[i][j]*matrix[j][col]
                matrix[i][col], remainder = divmod(numerator, previous)
                assert remainder == 0
            matrix[i][j] = 0
        previous = pivot
    return sign * matrix[-1][-1]


def exceptional_start_bound(a, b, f, g, columns, order, decay):
    """Bound roots of the resultant after removing its known factor at zero."""
    length = len(f) - 1
    degree = order - length * decay

    def value_at(z):
        p = [a*c for c in g]
        p[0] -= b * evaluate(f, z)
        h = [evaluate(column, z) for column in columns]
        value, remainder = divmod(sylvester_determinant(p, h), z**((length - 1)*order))
        assert remainder == 0
        return value

    values = [value_at(z) for z in range(1, degree + 2)]
    coefficients = [0] * (degree + 1)
    basis = [Fraction(1)]
    for count in range(degree + 1):
        for i, c in enumerate(basis):
            coefficients[i] += c * values[0]
        values = [y - x for x, y in zip(values, values[1:])]
        basis = [c / (count + 1) for c in multiply(basis, [-count - 1, 1], len(basis) + 1)]

    while coefficients and not coefficients[-1]:
        coefficients.pop()
    assert coefficients and all(Fraction(c).denominator == 1 for c in coefficients)
    assert evaluate(coefficients, degree + 2) == value_at(degree + 2)
    leading = abs(coefficients[-1])
    return 1 + max((abs(c) // leading + 1 for c in coefficients[:-1]), default=0)


def edge_threshold(case, length, period, budget, decay):
    a, b, f, g = case
    alpha_ceiling = 1 + scaled_root(length, a, b, 1)
    columns, order = auxiliary_polynomial(f, g, Fraction(b, a), decay)
    size = sum(sum(map(abs, column)) * (length*alpha_ceiling)**j
               for j, column in enumerate(columns))
    local_base = a * g[1]**2 * period
    denominator_bound = (budget*local_base)**order
    height_bound = scaled_root(decay, 1, size*denominator_bound, 1)
    exceptional = exceptional_start_bound(a, b, f, g, columns, order, decay)
    return max(height_bound, exceptional)


def all_edges_threshold(length, cutoff, decay, workers=1):
    period = lcm(*range(1, length))
    defects = [defect(n, length) for n in range(period)]
    budget = max(defects) * lcm(*range(1, cutoff + 1))
    entries = [entry_product(length, i) for i in range(1, length + 1)]
    first_half = entries[:(length + 1)//2]
    later_entries = entries if length % 2 else first_half
    # Both slots may be reflected simultaneously. At even lengths they
    # may also be reflected independently because the sign is positive.
    cases = ((a, b, f, g) for a, b in defect_ratios(defects)
             for f in first_half for g in later_entries)
    if workers == 1:
        return max(edge_threshold(case, length, period, budget, decay) for case in cases)
    with ProcessPoolExecutor(max_workers=workers) as pool:
        return max(pool.map(edge_threshold, cases, repeat(length), repeat(period),
                            repeat(budget), repeat(decay)))


def first_collision_at_ratio(ratio, length, bound, defects):
    return next(collisions_at_ratio(length, bound, length, defects, *ratio), None)


def find_collision(length, bound, workers):
    if workers == 1:
        return next(collisions(length, bound), None)
    period = lcm(*range(1, length))
    defects = [defect(n, length) for n in range(period)]
    with ProcessPoolExecutor(max_workers=workers) as pool:
        results = pool.map(first_collision_at_ratio, defect_ratios(defects),
                           repeat(length), repeat(bound), repeat(defects))
        return next((witness for witness in results if witness is not None), None)


def main():
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("--length", type=int, default=5)
    parser.add_argument("--cutoff", type=int, default=150)
    parser.add_argument("--decay", type=int, default=3)
    parser.add_argument("--workers", type=int, default=1, help="processes for bounds and ratio searches")
    args = parser.parse_args()
    if args.length < 5 or args.cutoff < args.length - 1 or args.decay < 1:
        parser.error("require length >= 5, cutoff >= length - 1 and decay >= 1")
    if args.workers < 1:
        parser.error("require workers >= 1")
    bound = all_edges_threshold(args.length, args.cutoff, args.decay, args.workers)
    print(f"A missing retained edge requires n below 2^{bound.bit_length()}.", flush=True)
    witness = find_collision(args.length, bound, args.workers)
    if witness is not None:
        print(f"Collision (earlier start, later start, LCM): {witness}")
        return 1
    print(f"Any collision at length {args.length} requires all {args.length**2} edges "
          f"using maximal prime powers greater than {args.cutoff}.")
    return 0


if __name__ == "__main__":
    raise SystemExit(main())
