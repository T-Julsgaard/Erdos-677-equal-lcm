"""Verify bounds on the number of low-degree entries in an Erdős 677 collision."""

import argparse
from decimal import Decimal
from math import comb, factorial, lcm, prod

import sys as _sys
from pathlib import Path as _Path
_V = _Path(__file__).resolve().parents[1]
_sys.path[:0] = [str(_V), str(_V / 'length_seven_curves'), str(_V / 'length_seven_search')]
from search_677 import defect
from search_677_centered import defect_ratios
from verify_677_owner_graph import check as owner_graph_check
from verify_677_owner_graph import general_start_bound


EARLIER_START_LIMIT = 10**700  # Checked by search_677_centered.py.
MAX_CHECKED_DEGREE = 4


def degree_start_bound(length, degree, residual, max_b, theta_cap, *, general=False):
    """Bound the start when one side has too many entries of at most this degree."""
    constraints = comb(degree, 2)
    entries = constraints + 1
    weight_sum = entries * factorial(constraints) * prod(
        comb(degree, ell) * (length - 1)**(ell + power)
        for ell in range(degree - 1)
        for power in range(degree - 1 - ell)
    )
    variable_bound = length if general else 1
    conjugate_bound = length if general else 2
    center_error = length**6 if general else 1100
    limit_size = 2 * weight_sum * (length - 1)**(degree - 1) * (1 + conjugate_bound)**degree
    error_size = (
        2**(degree + 2) * weight_sum * (length - 1)**degree * variable_bound**(degree + 1)
        + limit_size
    )
    gap_bound = max(
        2 * length * variable_bound,
        center_error * degree,
        error_size * (residual * (2 * max_b)**degree)**length * (3 * limit_size)**(length - 1),
    )
    full_height = 2 * max_b * (length + 2)**length
    partial_height = residual * (
        weight_sum * length**degree * (length + 1)**(entries - 1)
        + limit_size * (length + 1)**entries
    )
    elimination_bound = (
        1 + factorial(length + degree) * full_height**degree * partial_height**length
    )
    return max(theta_cap * gap_bound, elimination_bound)


def check(length):
    _, cutoff = owner_graph_check(length)
    period = lcm(*range(1, length))
    defects = {defect(start, length) for start in range(period)}
    ratios = defect_ratios(defects)
    residual = max(defects) * lcm(*range(1, cutoff + 1))
    max_b = max(b for _, b in ratios)
    theta_cap = max((length * b + b - a - 1) // (b - a) for a, b in ratios)
    if any(b >= a * 3**length for a, b in ratios):
        raise ValueError(f"Length {length} has a leading root at least three")

    allocated = 0
    edge_bound = 0
    bound = 0
    for degree in range(2, MAX_CHECKED_DEGREE + 1):
        at_most = comb(degree, 2)
        if at_most < length:
            bound = max(bound, degree_start_bound(length, degree, residual, max_b, theta_cap))
        through_degree = min(at_most, length)
        edge_bound += degree * (through_degree - allocated)
        allocated = through_degree
    if bound > EARLIER_START_LIMIT:
        raise ValueError(f"Earlier-start certificate does not cover length {length}")
    edge_bound += (MAX_CHECKED_DEGREE + 1) * (length - allocated)
    return cutoff, len(str(bound)), edge_bound


def main():
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument(
        "--bound", nargs=2, type=int, metavar=("LENGTH", "CUTOFF"),
        help="compute the general earlier-start threshold for all degree caps",
    )
    args = parser.parse_args()
    if args.bound is not None:
        length, cutoff = args.bound
        if length < 5 or cutoff < 0:
            parser.error("length must be at least five and cutoff must be nonnegative")
        max_b = factorial(length - 1)
        residual = max_b * lcm(*range(1, cutoff + 1))
        degree_bounds = (
            degree_start_bound(length, degree, residual, max_b, length * max_b, general=True)
            for degree in range(2, length)
            if comb(degree, 2) < length
        )
        threshold = max(general_start_bound(length, cutoff), max(degree_bounds))
        print(Decimal(threshold))
        return

    print("Length | Discard powers at most | Digits in start bound | Minimum retained prime bases")
    for length in range(5, 13):
        cutoff, digits, edge_bound = check(length)
        print(f"{length:>6} | {cutoff:>22} | {digits:>21} | {edge_bound:>28}")


if __name__ == "__main__":
    main()
