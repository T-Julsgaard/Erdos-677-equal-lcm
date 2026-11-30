"""Certify Prym rank at least nine, hence septic rank at least fifteen, at all 22 ratios.

At a good prime p, multiplication by #A(F_p) maps each anti-invariant grid class
[P - iota(P)] into the formal kernel of the nine-dimensional Prym A. Reduction
modulo p^2 gives nine formal coordinates over F_p, paired against the nine
anti-invariant differentials. The map kills torsion, because the formal group
is torsion-free for p > 2. A primitive integral relation among the classes
would therefore give a nonzero F_p-relation among their images. Nine images of
rank nine prove rank A(Q) >= 9. With rank Jac(D)(Q) >= 6 from
verify_677_length_seven_rank_six.py, and Jac(C) isogenous to Jac(D) x A, the
septic Jacobian has rank at least fifteen, its genus.
"""

import sys
from concurrent.futures import ProcessPoolExecutor

from flint import nmod_mat

from verify_677_length_seven_cusp_contact import RATIOS
from verify_677_length_seven_ratio_five_prym import POINTS, SepticJacobian
from verify_677_length_seven_ratio_five_trace import good_model, prym_frobenius

PRIMES = [11, 13, 17, 19, 23, 29, 31]


def formal_column(args):
    prime, order, ratio, point = args
    jacobian = SepticJacobian(prime, lift=True, ratio=ratio)
    return jacobian.tangent(jacobian.times(order, jacobian.divisor(point)))


def certify(ratio, pool):
    for prime in PRIMES:
        if ratio.numerator*ratio.denominator % prime == 0 or not good_model(prime, ratio):
            continue
        _, coefficients = prym_frobenius(prime, ratio)
        order = sum(coefficients)
        columns = list(pool.map(formal_column, [(prime, order, ratio, point) for point in POINTS]))
        if nmod_mat(columns, prime).rank() == 9:
            return prime, order
    return None


if __name__ == "__main__":
    selected = [r for r in RATIOS if not sys.argv[1:] or str(r) in sys.argv[1:]]
    with ProcessPoolExecutor(max_workers=len(POINTS)) as pool:
        for ratio in selected:
            result = certify(ratio, pool)
            assert result, ratio
            prime, order = result
            print(f"{ratio}: Prym formal images of rank 9 at p={prime}, #A(F_p)={order}", flush=True)
    print("The Prym has rank at least nine at every tested ratio.")
