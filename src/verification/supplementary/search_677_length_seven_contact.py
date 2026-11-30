"""Grid-pole functions on the length-seven septic with high contact at the real cusp.

For a row set R, every function with simple poles at grid points (-i, j), i in R,
is g/prod_{i in R}(x+i) with deg g <= |R|. The script finds, modulo the prime
2^61-1, the functions with f(Q) = c*alpha^k (c rational, 1 <= k <= 6) and
f - f(Q) = O(X^-T) at the real cusp Q. With N the number of grid poles, a
collision gives |f(P) - f(Q)| ~ X^-T with denominator about X^(N/7), so an
effective irrationality exponent below 7T/N for alpha^k would bound the start.
Zero patterns are searched by imposing at most CAP evaluation conditions.

    python -B search_677_length_seven_contact.py [ratio] [max order] [max rows]
"""
import sys, itertools
from fractions import Fraction as Fr
import sys as _sys
from pathlib import Path as _Path
_V = _Path(__file__).resolve().parents[1]
_sys.path[:0] = [str(_V), str(_V / 'length_seven_curves'), str(_V / 'length_seven_search')]
from search_677_length_seven_monomials import Field, DEGREE, const, add, scale

P = 2**61 - 1
CAP = 3
ratio = Fr(sys.argv[1]) if len(sys.argv) > 1 else Fr(5)
TMAX = int(sys.argv[2]) if len(sys.argv) > 2 else 10
NMAX = int(sys.argv[3]) if len(sys.argv) > 3 else 4
K = Field(ratio)
a, b = ratio.denominator, ratio.numerator
zero = [Fr(0)]*DEGREE

def smul(A, B, order):
    out = [zero[:] for _ in range(order+1)]
    for i in range(order+1):
        if any(A[i]):
            for j in range(order+1-i):
                out[i+j] = add(out[i+j], K.mul(A[i], B[j]))
    return out

def branch(order):
    alpha = [Fr(0), Fr(1)] + [Fr(0)]*(DEGREE-2)
    y = [alpha] + [zero[:] for _ in range(order)]
    def septic(y):
        out = y
        y2 = smul(y, y, order)
        for k in (1, 2, 3):
            out = smul(out, [add(c, const(-k*k)) if i == 2 else c for i, c in enumerate(y2)], order)
        return out
    target = [const(ratio)] + [zero[:] for _ in range(order)]
    for k in (1, 2, 3):
        t = [const(1)] + [zero[:] for _ in range(order)]
        if order >= 2: t[2] = const(-k*k)
        target = smul(target, t, order)
    a6 = alpha
    for _ in range(5): a6 = K.mul(a6, alpha)
    step = K.inv(scale(Fr(7), a6))
    for m in range(1, order+1):
        diff = [add(p, scale(Fr(-1), q)) for p, q in zip(septic(y), target)]
        y[m] = add(y[m], scale(Fr(-1), K.mul(step, diff[m])))
    return y

ORDER = TMAX + 7
Y = branch(ORDER)
YP = [[const(1)] + [zero[:] for _ in range(ORDER)]]
for _ in range(6): YP.append(smul(YP[-1], Y, ORDER))
ALPHA_POW = [const(1)]
for _ in range(7): ALPHA_POW.append(K.mul(ALPHA_POW[-1], [Fr(0), Fr(1)] + [Fr(0)]*5))

def modp(x): return x.numerator % P * pow(x.denominator % P, -1, P) % P

def rank_null(rows, ncols):
    """Nullspace basis mod P of the row list."""
    m = [r[:] for r in rows]
    piv = []
    r = 0
    for c in range(ncols):
        pr = next((i for i in range(r, len(m)) if m[i][c]), None)
        if pr is None: continue
        m[r], m[pr] = m[pr], m[r]
        inv = pow(m[r][c], -1, P)
        m[r] = [x*inv % P for x in m[r]]
        for i in range(len(m)):
            if i != r and m[i][c]:
                f = m[i][c]
                m[i] = [(x - f*y) % P for x, y in zip(m[i], m[r])]
        piv.append(c); r += 1
        if r == len(m): break
    free = [c for c in range(ncols) if c not in piv]
    basis = []
    for fcol in free:
        v = [0]*ncols; v[fcol] = 1
        for i, pc in enumerate(piv):
            v[pc] = (-m[i][fcol]) % P
        basis.append(v)
    return basis

def search(R, k):
    n = len(R)
    mons = [(ax, by) for d in range(n+1) for by in range(min(d, 6)+1) for ax in [d-by]]
    nun = len(mons) + 1   # last unknown c
    # h/X^n series
    H = [const(1)] + [zero[:] for _ in range(ORDER)]
    for i in R:
        H = smul(H, [const(1), const(i)] + [zero[:] for _ in range(ORDER-1)], ORDER)
    akH = [K.mul(ALPHA_POW[k], c) for c in H]
    def coeff_rows(m):
        cols = []
        for ax, by in mons:
            sh = n - ax - by
            cols.append(YP[by][m-sh] if m >= sh else zero)
        cols.append(scale(Fr(-1), akH[m]))
        return [[modp(cols[u][comp]) for u in range(nun)] for comp in range(DEGREE)]
    points = [(-i, j) for i in R for j in range(-3, 4)]
    evals = [[pow(x, ax, P)*pow(y, by, P) % P if True else 0 for ax, by in mons] + [0] for x, y in points]
    evals = [[v % P for v in row] for row in evals]
    rows, best = [], None
    for T in range(1, TMAX+1):
        rows += coeff_rows(T-1)
        basis = rank_null(rows, nun)
        if not basis or all(v[-1] == 0 for v in basis): break
        s = len(basis)
        # evaluation functionals restricted to the solution space
        fun = [[sum(e[u]*v[u] for u in range(nun)) % P for v in basis] for e in evals]
        cfun = [v[-1] for v in basis]
        # choose up to s-1 points to vanish; count all vanishing
        top = 0
        idx = range(len(points))
        for size in range(min(s-1, CAP), -1, -1):
            for Z in itertools.combinations(idx, size):
                sub = rank_null([fun[z] for z in Z], s) if Z else [[int(i == j) for j in range(s)] for i in range(s)]
                for w in sub[:1] if Z else sub:
                    if sum(cw*ww for cw, ww in zip(cfun, w)) % P == 0: continue
                    zeros = sum(1 for f in fun if sum(fi*wi for fi, wi in zip(f, w)) % P == 0)
                    top = max(top, zeros)
                if len(Z) == s-1 and top >= len(Z): pass
            if top: break
        N = 7*n - top
        if N > 0:
            score = Fr(7*T, N)
            if best is None or score > best[0]:
                best = (score, T, N, s)
    return best



if __name__ == "__main__":
    best = (0, None)
    for n in range(1, NMAX+1):
        for R in itertools.combinations(range(-3, 4), n):
            if R[0] > -R[-1]:
                continue    # (x, y) -> (-x, -y) maps R to -R
            for k in range(1, 7):
                result = search(R, k)
                if result and result[0] > 2:
                    print(f"7T/N = {result[0]} for R = {R}, k = {k}, T = {result[1]}, N = {result[2]}", flush=True)
                if result and result[0] > best[0]:
                    best = (result[0], (R, k) + result[1:3])
    print(f"Largest 7T/N found: {best[0]} = {float(best[0]):.4f} at R, k, T, N = {best[1]}")
