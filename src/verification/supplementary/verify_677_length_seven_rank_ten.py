"""Certify rank at least ten for the genus-six quotient Jacobian at all 22 ratios.

Fix a good prime p. Since J(Q) is torsion-free, its rank equals the F_p-dimension
of J(Q)/pJ(Q). Two kinds of F_p-linear maps on J(Q)/pJ(Q) are used:

* the six formal coordinates of #J(F_p)*x modulo p^2 at the prime p, as in
  verify_677_length_seven_rank_six.py;
* for a good prime q with v_p(#J(F_q)) = 1, the map x -> (#J(F_q)/p)*x into the
  cyclic group J(F_q)[p], identified with F_p by a discrete logarithm.

The F_p-rank of the combined images of the grid classes [P - P_{1,0}] is a lower
bound for the rank of J(Q).
"""

import sys
from concurrent.futures import ProcessPoolExecutor

from flint import nmod_mat

import sys as _sys
from pathlib import Path as _Path
_V = _Path(__file__).resolve().parents[1]
_sys.path[:0] = [str(_V), str(_V / 'length_seven_curves'), str(_V / 'length_seven_search')]
from verify_677_length_seven_cusp_contact import RATIOS
from verify_677_length_seven_ratio_five_rank import Jacobian
from verify_677_length_seven_ratio_five_trace import good_model, jacobian_order, point_counts

POINTS = [(2, 0), (1, 1), (1, 2), (1, 3), (2, 1), (2, 2), (2, 3),
          (3, 0), (3, 1), (3, 2), (1, -1), (2, -1), (3, -1)]
FORMAL_PRIMES = [11, 13, 17]
SIDE_PRIMES = [p for p in range(11, 200) if all(p % d for d in range(2, int(p**0.5)+1))]
TARGET = 10


def usable(prime, ratio):
    return ratio.numerator*ratio.denominator % prime != 0 and good_model(prime, ratio)


def formal_rows(args):
    prime, order, ratio = args
    jacobian = Jacobian(prime, lift=True, ratio=ratio)
    columns = [jacobian.tangent(jacobian.times(order, jacobian.divisor(point))) for point in POINTS]
    return [[column[i] for column in columns] for i in range(6)]


def side_row(args):
    """Return the discrete logarithms of the projections to J(F_q)[p], or None."""
    q, order, p, ratio = args
    jacobian = Jacobian(q, ratio=ratio)
    values = [jacobian.times(order//p, jacobian.divisor(point)) for point in POINTS]
    generator = next((v for v in values if not jacobian.is_zero(v)), None)
    if generator is None:
        return [0]*len(POINTS)
    multiples = [jacobian.zero()]
    for _ in range(p-1):
        multiples.append(jacobian.add(multiples[-1], generator))
    assert jacobian.is_zero(jacobian.add(multiples[-1], generator))
    row = []
    for value in values:
        logs = [k for k, multiple in enumerate(multiples)
                if jacobian.is_zero(jacobian.add(value, jacobian.neg(multiple)))]
        assert len(logs) == 1
        row.append(logs[0])
    return row


def certify(ratio, pool):
    for p in FORMAL_PRIMES:
        if not usable(p, ratio):
            continue
        order = jacobian_order(p, point_counts(p, ratio))
        rows = formal_rows((p, order, ratio))
        if nmod_mat(rows, p).rank() < 6:
            continue
        sides = []
        for q in SIDE_PRIMES:
            if q == p or not usable(q, ratio):
                continue
            q_order = jacobian_order(q, point_counts(q, ratio))
            if q_order % p == 0 and q_order % (p*p) != 0:
                sides.append((q, q_order))
            if len(sides) >= 2*(TARGET-6):
                break
        side_rows = pool.map(side_row, [(q, q_order, p, ratio) for q, q_order in sides])
        used = []
        for (q, _), row in zip(sides, side_rows):
            if nmod_mat(rows+[row], p).rank() > nmod_mat(rows, p).rank():
                rows.append(row)
                used.append(q)
            if len(rows) >= TARGET:
                return p, used, nmod_mat(rows, p).rank()
        return p, used, nmod_mat(rows, p).rank()
    return None


if __name__ == "__main__":
    selected = [r for r in RATIOS if not sys.argv[1:] or str(r) in sys.argv[1:]]
    with ProcessPoolExecutor(max_workers=8) as pool:
        for ratio in selected:
            p, used, rank = certify(ratio, pool)
            print(f"{ratio}: rank >= {rank} from formal coordinates at {p} "
                  f"and reductions at {used}", flush=True)
            assert rank >= TARGET, ratio
    print(f"The quotient Jacobian has rank at least {TARGET} at every tested ratio.")
