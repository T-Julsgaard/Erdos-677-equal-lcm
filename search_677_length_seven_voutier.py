"""Voutier exponents for length-seven ratios after seventh-power rescaling.

For each of the 22 ratios r and k=1,2,3, search rationals A/B in r^k Q^(x7)
close to 1 and evaluate Voutier's Theorem 2.1 for (A/B)^(m/7) with n=7,
log D_7 = 1.638 (Table 1) and N_{d,7} from the 7-adic valuation of A-B.
Prints the three smallest exponents kappa per ratio; the irrationality
exponent is kappa+1. Theorem 2.1 applies only when E>1.
Voutier, arXiv:2111.01044, Theorems 2.1-2.2 and Table 1.
"""
from fractions import Fraction as Fr
from math import log, gcd, isqrt
import itertools
LOGD = 1.638   # log D_{1,7}, C=1e26 (option 1); also try 1.716
def ratios():
    out = []
    for i in range(-2, 3):
        for j in (-1, 0, 1):
            for l in (-1, 0, 1):
                r = Fr(2)**i * Fr(3)**j * Fr(5)**l
                if r > 1: out.append(r)
    return sorted(out)
def kappa(A, B, logD):
    if A < B: A, B = B, A
    diff = A - B
    v7 = 0
    while diff % 7 == 0 and v7 < 2: diff //= 7; v7 += 1
    logN = log(7)*min(v7, 7/6)
    d = A - B
    lS = 2*log(A**0.5 + B**0.5) if A < 10**300 else log(4*A)
    logE = logN - logD - (2*log(d) - lS)
    logQ = logD - logN + lS
    if logE <= 0: return None
    return logQ/logE
def cf(x, terms=60):
    # x is Fraction approx; returns convergents
    p0, q0, p1, q1 = 0, 1, 1, 0
    out = []
    for _ in range(terms):
        a = x.numerator // x.denominator
        p0, q0, p1, q1 = p1, q1, a*p1+p0, a*q1+q0
        out.append((p1, q1))
        x = x - a
        if x == 0: break
        x = 1/x
    return out
def root7(r, digits=200):
    # high-precision rational approx of r^(1/7) via integer root
    scale = 10**digits
    n = r.numerator * scale**7 // r.denominator
    lo, hi = 0, 1
    while hi**7 <= n: hi *= 2
    while hi - lo > 1:
        mid = (lo+hi)//2
        if mid**7 <= n: lo = mid
        else: hi = mid
    return Fr(lo, scale)
best = {}
for r in ratios():
    results = []
    for k in (1, 2, 3):
        base = r**k
        rho = root7(1/base)
        cands = set()
        for (p, q) in cf(rho, 80):
            for dp in (-1, 0, 1):
                cands.add((p+dp, q))
        for q in range(1, 3000):
            p = round(float(rho)*q)
            for dp in (-1, 0, 1):
                cands.add((p+dp, q))
        for p, q in cands:
            if p <= 0 or q <= 0: continue
            t = base * Fr(p, q)**7
            A, B = t.numerator, t.denominator
            if A == B: continue
            kap = kappa(A, B, LOGD)
            if kap is not None:
                results.append((kap, k, p, q, A, B))
    results.sort()
    best[r] = results[:3]
    shown = [(round(x[0], 3), 'k=%d' % x[1], 'A/B=%d/%d' % (x[4], x[5]) if x[4] < 10**12 else 'A~10^%d' % len(str(x[4]))) for x in results[:1]]
    print(r, shown if shown else 'no admissible rescaling', flush=True)
