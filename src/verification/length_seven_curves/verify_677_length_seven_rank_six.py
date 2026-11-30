"""Certify Mordell-Weil rank at least six for the genus-six quotient at all 22 ratios.

At a good prime p, multiplication by N = #J(F_p) maps J(Q) into the kernel of
reduction, and reduction modulo p^2 identifies that kernel modulo p with the
six-dimensional tangent space H^1(D, O_D) over F_p. Rational torsion is trivial
at every ratio, so a primitive integral relation among the grid classes would
give a nonzero F_p-relation among their images. Six images of rank six therefore
prove rank at least six, the genus.
"""

import sys
from concurrent.futures import ProcessPoolExecutor

from flint import nmod_mat

from verify_677_length_seven_cusp_contact import RATIOS
from verify_677_length_seven_ratio_five_rank import Jacobian
from verify_677_length_seven_ratio_five_trace import good_model, jacobian_order, point_counts

POINTS = [(2, 0), (1, 1), (1, 2), (1, 3), (2, 1), (2, 2), (2, 3)]
PRIMES = [11, 13, 17, 19, 23, 29, 31, 37, 41, 43]


def tangent(args):
    prime, order, ratio, point = args
    jacobian = Jacobian(prime, lift=True, ratio=ratio)
    return jacobian.tangent(jacobian.times(order, jacobian.divisor(point)))


def certify(ratio, pool):
    for prime in PRIMES:
        if ratio.numerator*ratio.denominator % prime == 0 or not good_model(prime, ratio):
            continue
        order = jacobian_order(prime, point_counts(prime, ratio))
        tangents = list(pool.map(tangent, [(prime, order, ratio, point) for point in POINTS]))
        rank = nmod_mat(tangents, prime).rank()
        if rank == 6:
            return prime, order
    return None


if __name__ == "__main__":
    selected = [r for r in RATIOS if not sys.argv[1:] or str(r) in sys.argv[1:]]
    with ProcessPoolExecutor(max_workers=len(POINTS)) as pool:
        for ratio in selected:
            result = certify(ratio, pool)
            assert result, ratio
            prime, order = result
            print(f"{ratio}: formal images of rank 6 at p={prime}, #J(F_p)={order}", flush=True)
    print("The genus-six quotient Jacobian has rank at least six at every tested ratio.")
