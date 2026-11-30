"""Certify torsion bounds and cusp indivisibility for length-seven covers."""

from concurrent.futures import ProcessPoolExecutor
from fractions import Fraction
from math import gcd

import sys as _sys
from pathlib import Path as _Path
_sys.path.insert(0, str(_Path(__file__).resolve().parents[1]))
from search_677 import defect
from search_677_centered import defect_ratios
from verify_677_length_seven_ratio_five_rank import cusp_class_is_indivisible
from verify_677_length_seven_ratio_five_trace import good_model, jacobian_order, point_counts

TORSION_PRIMES = (11, 13, 17, 19, 23, 29)

CUSP_PRIMES = {
    19: "6/5 5/4 4/3 3 10/3 4 5 6 20/3 15 60",
    23: "5/3 15/2",
    31: "12/5 10",
    47: "5/2 12",
    67: "3/2",
    79: "2 15/4",
    101: "20",
    151: "30",
}


def verify_case(task):
    ratio, cusp_prime = task
    orders = {}
    bound = 0
    for prime in TORSION_PRIMES:
        if good_model(prime, ratio):
            orders[prime] = jacobian_order(prime, point_counts(prime, ratio))
            bound = gcd(bound, orders[prime])
            if bound == 1:
                break
    assert bound == 1, (ratio, orders)
    if cusp_prime not in orders:
        orders[cusp_prime] = jacobian_order(cusp_prime, point_counts(cusp_prime, ratio))
    assert cusp_class_is_indivisible(cusp_prime, orders[cusp_prime], ratio), (ratio, cusp_prime)
    return orders, cusp_prime


if __name__ == "__main__":
    ratios = sorted(Fraction(b, a) for a, b in defect_ratios([defect(start, 7) for start in range(60)]))
    cusp_primes = {Fraction(ratio): prime for prime, group in CUSP_PRIMES.items() for ratio in group.split()}
    assert len(ratios) == 22 and set(cusp_primes) == set(ratios)
    assert sum(len(group.split()) for group in CUSP_PRIMES.values()) == len(ratios)
    tasks = [(ratio, cusp_primes[ratio]) for ratio in ratios]
    with ProcessPoolExecutor(max_workers=6) as pool:
        for ratio, (orders, prime) in zip(ratios, pool.map(verify_case, tasks)):
            print(f"{ratio}: reduction orders {orders}, rational torsion trivial, "
                  f"cusp class not divisible by 7 at {prime}", flush=True)
