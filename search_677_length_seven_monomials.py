"""Search monomials in the edge-divisible linear forms of a length-seven collision.

Every retained weight W_ij of a collision divides X+i, Y+j, (Y-X)+(j-i) and
(Y+X)+(i+j), with centers X=n+4, Y=m+4 and -3 <= i, j <= 3. A monomial M in
these 40 linear forms with total degree zero tends to a constant kappa along the
real branch of aF(Y)=bF(X). The script builds the lattice of exponent vectors
for which log M is constant to order 1/X^T and reports the smallest heights found
by LLL followed by small combinations of the reduced basis.

The height h is the exponent of X in the reduced denominator of M, assuming
uniform weights W_ij = X^(1/7). A rational kappa with h < T, or an irrational
kappa of degree seven with 7h < T, would give a Liouville contradiction beyond an
effective start. The search is heuristic: it is not an exhaustive minimization.

Run with python-flint installed:
    python -B search_677_length_seven_monomials.py
    python -B search_677_length_seven_monomials.py --irrational
"""

import argparse
import itertools
from fractions import Fraction as Fr
from math import lcm

from flint import fmpz_mat

DEGREE = 7
TANGENTS = False


def dF(x):
    return 7*x**6 - 70*x**4 + 147*x**2 - 36


class Field:
    """Arithmetic in Q[t]/(t^7 - r) on coefficient lists."""

    def __init__(self, r):
        self.r = r

    def mul(self, p, q):
        out = [Fr(0)]*DEGREE
        for i, a in enumerate(p):
            if a:
                for j, b in enumerate(q):
                    if b:
                        k = i+j
                        if k >= DEGREE:
                            out[k-DEGREE] += a*b*self.r
                        else:
                            out[k] += a*b
        return out

    def inv(self, p):
        cols = [self.mul(p, [Fr(int(i == j)) for i in range(DEGREE)]) for j in range(DEGREE)]
        rows = [[cols[j][i] for j in range(DEGREE)] + [Fr(int(i == 0))] for i in range(DEGREE)]
        for c in range(DEGREE):
            pivot = next(r for r in range(c, DEGREE) if rows[r][c])
            rows[c], rows[pivot] = rows[pivot], rows[c]
            rows[c] = [x/rows[c][c] for x in rows[c]]
            for r in range(DEGREE):
                if r != c and rows[r][c]:
                    g = rows[r][c]
                    rows[r] = [x-g*y for x, y in zip(rows[r], rows[c])]
        return [rows[i][DEGREE] for i in range(DEGREE)]


def const(c):
    return [Fr(c)] + [Fr(0)]*(DEGREE-1)


def add(p, q):
    return [a+b for a, b in zip(p, q)]


def scale(c, p):
    return [c*a for a in p]


def expansions(r, order):
    """Return names and the series of log(form/X) for the 40 forms, to u^order."""
    K = Field(r)
    zero = [Fr(0)]*DEGREE

    def smul(P, Q):
        out = [zero[:] for _ in range(order+1)]
        for i in range(order+1):
            for j in range(order+1-i):
                out[i+j] = add(out[i+j], K.mul(P[i], Q[j]))
        return out

    def series(c0, c1=None):
        s = [c0] + [zero[:] for _ in range(order)]
        if c1 is not None and order >= 1:
            s[1] = c1
        return s

    def log_ratio(P):
        """log(P/P[0]) as a series, for P[0] invertible."""
        inverse = K.inv(P[0])
        q = [zero[:]] + [K.mul(inverse, x) for x in P[1:]]
        out = [zero[:] for _ in range(order+1)]
        power = series(const(1))
        for k in range(1, order+1):
            power = smul(power, q)
            out = [add(o, scale(Fr((-1)**(k+1), k), p)) for o, p in zip(out, power)]
        return out

    def septic_over_x7(y):
        """F(Y)/X^7 for Y/X = y, with u = 1/X."""
        out = y
        y2 = smul(y, y)
        for k in (1, 2, 3):
            term = [add(c, const(-k*k)) if i == 2 else c for i, c in enumerate(y2)]
            out = smul(out, term)
        return out

    target = series(const(r))
    for k in (1, 2, 3):
        term = series(const(1))
        if order >= 2:
            term[2] = const(-k*k)
        target = smul(target, term)
    alpha = [Fr(0), Fr(1)] + [Fr(0)]*(DEGREE-2)
    a6 = alpha
    for _ in range(5):
        a6 = K.mul(a6, alpha)
    step = K.inv(scale(Fr(DEGREE), a6))
    y = series(alpha)
    for m in range(1, order+1):
        diff = [add(a, scale(Fr(-1), b)) for a, b in zip(septic_over_x7(y), target)]
        assert not any(any(c) for c in diff[:m])
        y[m] = add(y[m], scale(Fr(-1), K.mul(step, diff[m])))
    assert not any(any(add(a, scale(Fr(-1), b))) for a, b in zip(septic_over_x7(y), target))

    def linear(p, q, e):
        """Series for (p*Y + q*X + e)/X."""
        s = [scale(Fr(p), c) for c in y]
        s[0] = add(s[0], const(q))
        s[1] = add(s[1], const(e))
        return s

    forms = [(('A', i), 0, 1, i) for i in range(-3, 4)]
    forms += [(('B', j), 1, 0, j) for j in range(-3, 4)]
    forms += [(('D', s), 1, -1, s) for s in range(-6, 7)]
    forms += [(('S', s), 1, 1, s) for s in range(-6, 7)]
    if TANGENTS:
        a, b = r.denominator, r.numerator
        for i in range(-3, 4):
            for j in range(-3, 4):
                p, q = a*dF(j), -b*dF(i)
                forms.append((('L', i, j), p, q, p*j + q*i))
    return [f[0] for f in forms], [log_ratio(linear(p, q, e)) for _, p, q, e in forms]


def kernel_basis(rows, extra_mod7):
    n = len(rows[0])
    integral = []
    for r in rows:
        m = lcm(*[x.denominator for x in r])
        integral.append([int(x*m) for x in r])
    big = 10**40
    basis = [[int(i == j) for j in range(n)] + [big*r[i] for r in integral]
             + [big*extra_mod7[i]] for i in range(n)]
    basis.append([0]*(n+len(integral)) + [7*big if any(extra_mod7) else big])
    reduced = fmpz_mat(basis).lll()
    out = []
    for i in range(reduced.nrows()):
        row = [int(reduced[i, j]) for j in range(reduced.ncols())]
        if any(row[:n]) and not any(row[n:]):
            out.append(row[:n])
    return out


def height(names, v):
    """Fourteen times the reduced denominator exponent, divided by 14."""
    index = {name: k for k, name in enumerate(names)}
    tangents = ('L', 0, 0) in index
    total = Fr(0)
    for i in range(-3, 4):
        for j in range(-3, 4):
            w = (v[index['A', i]] + v[index['B', j]]
                 + v[index['D', j-i]] + v[index['S', i+j]])
            if tangents:
                w += 2*v[index['L', i, j]]
                total += 5*abs(v[index['L', i, j]])
            total += abs(w)
    for s in range(-6, 7):
        total += abs(s)*(abs(v[index['D', s]]) + abs(v[index['S', s]]))
    return total/14


def search(r, order, irrational):
    names, logs = expansions(r, order)
    n = len(names)
    rows = [[logs[k][m][c] for k in range(n)] for m in range(1, order) for c in range(DEGREE)]
    rows.append([Fr(1)]*n)
    if not irrational:
        rows.append([Fr(int(name[0] == 'D')) for name in names])
        rows.append([Fr(int(name[0] == 'S')) for name in names])
        classes = {}
        for k, name in enumerate(names):
            if name[0] == 'L':
                p, q = dF(name[2]), dF(name[1])
                key = Fr(p, q) if abs(name[1]) != abs(name[2]) else 'diagonal'
                classes.setdefault(key, []).append(k)
        for members in classes.values():
            rows.append([Fr(int(k in members)) for k in range(n)])
    sum_b = [int(name[0] == 'B') for name in names] if not irrational else [0]*n
    basis = kernel_basis(rows, sum_b)
    trivial = [-1 if name[0] == 'A' else int(name[0] == 'B') for name in names]
    candidates = set()
    for size in range(1, 4):
        for chosen in itertools.combinations(range(len(basis)), size):
            for coefficients in itertools.product((-2, -1, 1, 2), repeat=size):
                v = tuple(sum(c*basis[k][t] for c, k in zip(coefficients, chosen)) for t in range(n))
                if any(all(v[t] == c*trivial[t] for t in range(n)) for c in range(-12, 13)):
                    continue
                candidates.add(v)
    best = min(candidates, key=lambda v: height(names, v))
    exact_next = any(sum(best[k]*logs[k][order][c] for k in range(n)) for c in range(DEGREE))
    support = {f'{a}{b}': e for (a, b), e in zip(names, best) if e}
    return len(basis), height(names, best), exact_next, support


def main():
    for order in map(int, ARGS.orders.split(',')):
        rank, h, nonzero, support = search(Fr(ARGS.ratio), order, ARGS.irrational)
        print(f"T={order}: kernel rank {rank}, smallest height found {h} = {float(h):.4f}, "
              f"T/h = {float(order/h):.4f}, next coefficient {'nonzero' if nonzero else 'zero'}",
              flush=True)
        print(f"    exponents {support}", flush=True)


if __name__ == "__main__":
    parser = argparse.ArgumentParser()
    parser.add_argument("--ratio", default="5")
    parser.add_argument("--orders", default="2,3,4,5,6")
    parser.add_argument("--irrational", action="store_true",
                        help="allow an irrational limiting constant")
    parser.add_argument("--tangents", action="store_true",
                        help="add the 49 tangent forms divisible by W_ij^2")
    ARGS = parser.parse_args()
    TANGENTS = ARGS.tangents
    main()
