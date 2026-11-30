"""Verify the rank lower bound for the surviving length-five elliptic cover."""

from fractions import Fraction
from math import isqrt


def cubic(s):
    """Coefficients of 27 times the cubic with parameter sqrt(-5) = s."""
    return (-4 + 16 * s, -56 + 8 * s, 32 - 20 * s, 27)


def evaluate(coefficients, x, prime):
    value = 0
    for coefficient in reversed(coefficients):
        value = (value * x + coefficient) % prime
    return value


def check_simple_root(coefficients, root, prime):
    assert evaluate(coefficients, root, prime) == 0
    derivative = tuple(i * coefficients[i] for i in range(1, len(coefficients)))
    assert evaluate(derivative, root, prime) != 0


def main():
    prime, s, r = 41, 35, 35
    assert (s * s + 5) % prime == 0
    check_simple_root(cubic(s), r, prime)
    # The conjugate cubic is irreducible over the residue field. This
    # certifies irreducibility over K and, by conjugation, of the first
    # cubic over Q(sqrt(-5)).
    assert all(evaluate(cubic(-s), x, prime) != 0 for x in range(prime))

    t = Fraction(18, 17)
    f = 25 * (3 * t**3 - 4)**2 - 16 * (3 * t**5 - 4) * (3 * t - 4)
    assert f > 0
    assert isqrt(f.numerator)**2 == f.numerator
    assert isqrt(f.denominator)**2 == f.denominator

    prime, s, r, beta = 29, 13, 14, 17
    assert (s * s + 5) % prime == 0
    check_simple_root(cubic(s), r, prime)
    h = cubic(-s)
    check_simple_root(h, beta, prime)
    t = t.numerator * pow(t.denominator, -1, prime) % prime

    # For this point gamma = (t-r)h(t), up to a square. The
    # 2-descent class is h(t)h(r)(beta-t)/(beta-r). Using
    # coefficients of 27*h instead multiplies it by a square.
    residue = evaluate(h, t, prime) * evaluate(h, r, prime)
    residue = residue * (beta - t) * pow(beta - r, -1, prime) % prime
    assert residue == 26
    assert pow(residue, (prime - 1) // 2, prime) == prime - 1
    print("Verified that the surviving length-five cover has rank at least one.")


if __name__ == "__main__":
    main()
