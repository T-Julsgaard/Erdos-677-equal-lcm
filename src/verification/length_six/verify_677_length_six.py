"""Certify the length-six exclusion using the recorded elliptic curve models."""

import argparse
from dataclasses import dataclass
from fractions import Fraction
import json
from math import isqrt, lcm
from pathlib import Path

import sys as _sys
from pathlib import Path as _Path
_sys.path.insert(0, str(_Path(__file__).resolve().parents[1]))
from search_677 import defect
from search_677_centered import collisions, defect_ratios


COEFFICIENT_BOUND = 10**250
LATTICE_SCALE = 10**1020
WORK_BITS = 3500
UNIT = 1 << WORK_BITS
MODELS = (
    (1, 2, (-1, -65, 261), ((13, -38), (-4, 21), (-1, -18)),
     (6, 12, 17), (-60, -60, -90)),
    (2, 5, (1, -1633, 32963), ((-7, 210), (23, -90), (Fraction(839, 25), Fraction(16338, 125))),
     (24, 60, 83), (-600, -600, -1050)),
    (1, 5, (-1, -408, 6912), ((12, -60), (-18, -90), (-3, -90)),
     (6, 30, 42), (-150, -150, -450)),
    (1, 10, (1, -1633, 97763), ((-13, 342), (14, 279), (-37, -330)),
     (6, 60, 83), (-300, -300, -1650)),
)


@dataclass(frozen=True)
class Interval:
    """Closed interval with integer endpoints in units of 1/UNIT."""

    low: int
    high: int

    @classmethod
    def exact(cls, value):
        value = Fraction(value) * UNIT
        return cls(value.numerator // value.denominator, -(-value.numerator // value.denominator))

    def __add__(self, other):
        return Interval(self.low + other.low, self.high + other.high)

    def __neg__(self):
        return Interval(-self.high, -self.low)

    def __sub__(self, other):
        return self + (-other)

    def __mul__(self, other):
        products = [a*b for a in (self.low, self.high) for b in (other.low, other.high)]
        return Interval(min(products) // UNIT, -(-max(products) // UNIT))

    def __truediv__(self, other):
        assert other.low > 0
        quotients = [(a*UNIT, b) for a in (self.low, self.high) for b in (other.low, other.high)]
        return Interval(min(a // b for a, b in quotients), max(-(-a // b) for a, b in quotients))

    def sqrt(self):
        assert self.low >= 0
        upper = self.high * UNIT
        return Interval(isqrt(self.low * UNIT), isqrt(upper - 1) + 1 if upper else 0)

    def divide_integer(self, divisor):
        assert divisor > 0
        return Interval(self.low // divisor, -(-self.high // divisor))

    def scaled_floor(self, scale):
        lower = self.low * scale // UNIT
        assert lower == self.high * scale // UNIT, "Insufficient interval precision"
        return lower


ZERO = Interval.exact(0)
ONE = Interval.exact(1)
TWO = Interval.exact(2)


def isolate_root(polynomial, low, high):
    """Bracket a unique real root on the working grid by exact sign tests."""
    assert polynomial(low) < 0 < polynomial(high)
    while high - low > 1:
        mid = (low + high) // 2
        if polynomial(mid) < 0:
            low = mid
        else:
            high = mid
    return Interval(low, high)


def carlson_rf(x, y, z):
    """Enclose the symmetric integral by duplication and monotonicity."""
    for _ in range(WORK_BITS // 2):
        low = min(x.low, y.low, z.low)
        high = max(x.high, y.high, z.high)
        if low > 0 and high - low < 1 << 24:
            break
        sx, sy, sz = x.sqrt(), y.sqrt(), z.sqrt()
        shift = sx*sy + sy*sz + sz*sx
        x, y, z = ((value + shift).divide_integer(4) for value in (x, y, z))
    bounds = Interval(min(x.low, y.low, z.low), max(x.high, y.high, z.high))
    return ONE / bounds.sqrt()


def polynomial_at(coefficients, value):
    total = ZERO
    for coefficient in coefficients:
        total = total*value + Interval.exact(coefficient)
    return total


def rational_height(value):
    value = Fraction(value)
    return max(abs(value.numerator), value.denominator)


def rounded_logs(model):
    """Return the scaled floors of the three basis logs and the infinity log."""
    a, b, (a2, a4, a6), basis, infinity_x, infinity_y = model
    discriminant = a2*a2*a4*a4 - 4*a4**3 - 4*a2**3*a6 - 27*a6*a6 + 18*a2*a4*a6
    assert discriminant < 0
    j = Fraction((16*(a2*a2 - 3*a4))**3, 16*discriminant)
    g2 = -4*(a4 - Fraction(a2*a2, 3))
    g3 = -4*(a6 - Fraction(a2*a4, 3) + Fraction(2*a2**3, 27))
    assert abs(j) < 5000
    assert max(rational_height(j), rational_height(g2)*rational_height(g3)) < 10**12
    assert all(rational_height(x) < 1000 for x, _ in basis)
    assert all(c % a**power == 0 for power, c in zip((2, 1, 0), infinity_x))
    assert sum(abs(c)*3**power for power, c in zip((2, 1, 0), infinity_x)) < 1000
    real_root = isolate_root(
        lambda x: ((x + a2*UNIT)*x + a4*UNIT**2)*x + a6*UNIT**3,
        -100*UNIT, 100*UNIT,
    )
    conjugate_real = (-Interval.exact(a2) - real_root).divide_integer(2)
    d = real_root - conjugate_real
    imag_squared = Interval.exact(a4) - TWO*real_root*conjugate_real - conjugate_real*conjugate_real
    assert imag_squared.low > UNIT and -200*UNIT < d.low <= d.high < 200*UNIT
    radius = (d*d + imag_squared).sqrt()
    parameter = (ONE - d/radius).divide_integer(2)
    complementary_parameter = ONE - parameter
    complete = carlson_rf(ZERO, complementary_parameter, ONE)

    rho = isolate_root(lambda x: a*x**3 - b*UNIT**3, UNIT, 3*UNIT)
    assert polynomial_at(infinity_y, rho).high < 0
    xs_and_signs = [(Interval.exact(x), y < 0) for x, y in basis]
    xs_and_signs.append((polynomial_at(infinity_x, rho), True))
    floors = []
    for x, positive_log in xs_and_signs:
        tangent_squared = (x - real_root)/radius
        assert tangent_squared.low > 0
        sine = TWO*tangent_squared.sqrt()/(ONE + tangent_squared)
        cosine = (ONE - tangent_squared)/(ONE + tangent_squared)
        assert cosine.high < 0 or cosine.low > 0
        incomplete = sine*carlson_rf(cosine*cosine, ONE - parameter*sine*sine, ONE)
        tail = incomplete if cosine.high < 0 else TWO*complete - incomplete
        normalized = tail/(Interval.exact(4)*complete)
        floors.append((normalized if positive_log else -normalized).scaled_floor(LATTICE_SCALE))
    return floors


def check_david_inequalities():
    """Check the arithmetic in the application of David's Theorem 2.1.

    The bounds e < 2719/1000, e > 27/10 and pi < 22/7 replace e and pi.
    """
    e_upper, e_lower, pi_upper = Fraction(2719, 1000), Fraction(27, 10), Fraction(22, 7)
    k, log_v = 5, 300
    degree_bound = 3 * 128**10
    # Im(tau) < log(|j| + 1193)/(2 pi) < 2, since |j| < 5000 and 12 < 4 pi.
    assert 5000 + 1193 < e_lower**12
    # (sqrt(3 pi) |u| / (|omega_1| sqrt(Im tau)))^2 < 1/16 with |u| <= omega/128,
    # omega < 6 |omega_1| and Im(tau) >= sqrt(3)/2 > 3/4.
    assert 3 * pi_upper * 36 / (128**2 * Fraction(3, 4)) < Fraction(1, 16)
    # Condition (2): e h < 272 with h < 100; condition (3): canonical heights.
    assert e_upper * 100 < 272 < log_v
    assert (1000 * 2**20)**5 < e_lower**136 and Fraction(68, 128**2) < 1
    # Condition (4) with E = e: the right side exceeds 4 e sqrt(300).
    assert 16 * log_v > 1
    # David's constant for k = 5 is below 1.2 * 10^150, compared in tenth powers.
    exponent_tenths = 10 * (2*k*k + 9*k) + 123
    assert (29 * 10**(6*k + 5))**10 * 4**(20*k*k) * (k + 1)**exponent_tenths < 12**10 * 10**1490
    # D < 10^22, D^12 < 10^264, prod log V_i < 10^15 and log(D E) < 53.
    assert degree_bound < 10**22 and log_v**k < 10**15
    assert degree_bound * e_upper < e_lower**52
    assert Fraction(12, 10) * 10**150 * 10**264 * 10**15 <= 10**439
    # If M >= 10^250 then t = log M > 300, so log B <= t + log 5 and
    # log B + 53 < 2 t, while log log B + 153 <= log(t + 2) + 153 < t.
    assert 10**250 > e_upper**300 and 5 < e_lower**2 and 2 + 53 < 300
    assert 302 < e_lower**6 and 6 + 153 < 300
    # At M = 10^250, where t < 1000, M^2/500 exceeds 2 * 10^439 * t^7.
    assert 10**250 < e_lower**1000
    assert 10**500 > 500 * 2 * 10**439 * 1000**7
    # Lemma: -log(L/128) > (M^2/200 - 11) log 2 >= M^2/500 once M >= 100.
    log2_lower = Fraction(69, 100)
    assert log2_lower * (Fraction(100**2, 200) - 11) >= Fraction(100**2, 500)
    assert log2_lower / 200 > Fraction(1, 500)


def check_separation(logs, multiplier):
    """A dual vector bounds the distance from the target to the whole lattice."""
    c = LATTICE_SCALE
    half = c // 2
    vector = [(-multiplier*entry + half) % c - half for entry in logs[:3]] + [multiplier]
    residue = (multiplier*logs[3]) % c
    residue = min(residue, c - residue)
    assert residue**2 > (6*COEFFICIENT_BOUND)**2 * sum(d*d for d in vector)


def main():
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("--lattices", action="store_true", help="print dual lattice bases for Magma")
    args = parser.parse_args()
    multipliers = {}
    if not args.lattices:
        check_david_inequalities()
        print("Checked the arithmetic of David's lower bound.", flush=True)
        multipliers = json.loads(Path(__file__).with_name("length_six_dual_vectors.json").read_text())
    for model in MODELS:
        a, b = model[:2]
        logs = rounded_logs(model)
        if args.lattices:
            c = LATTICE_SCALE
            rows = [[c, 0, 0, 0], [0, c, 0, 0], [0, 0, c, 0], [-n for n in logs[:3]] + [1]]
            flat = [str(entry) for row in rows for entry in row]
            print(f'M := Matrix(Integers(),4,4,[{",".join(flat)}]);')
            print(f'printf "MULTIPLIER {a} {b} %o\\n",LLL(M)[1,4];')
        else:
            check_separation(logs, int(multipliers[f"{b}/{a}"]))
            print(f"Certified lattice separation for ratio {b}/{a}.", flush=True)

    if not args.lattices:
        length = 6
        period = lcm(*range(1, length))
        assert defect_ratios([defect(n, length) for n in range(period)]) == sorted(
            (model[0], model[1]) for model in MODELS
        )
        # The separation implies U < 7*LATTICE_SCALE, and U = (n+1)(n+6).
        max_start = 3 * 10**510
        assert max_start**2 > 7*LATTICE_SCALE
        assert next(collisions(length, max_start), None) is None
        print("No disjoint length-six blocks have equal LCMs.")


if __name__ == "__main__":
    main()
