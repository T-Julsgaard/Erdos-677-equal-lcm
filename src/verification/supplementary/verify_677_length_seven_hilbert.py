"""Check the small torsion fields and the fixed-h Hilbert modular fibers."""

from flint import fmpq, fmpq_poly, fmpz_poly, nmod_poly

import sys as _sys
from pathlib import Path as _Path
_V = _Path(__file__).resolve().parents[1]
_sys.path[:0] = [str(_V), str(_V / 'length_seven_curves'), str(_V / 'length_seven_search')]
from verify_677_length_seven_ratio_five_division import eigenvalue_order, frobenius
from verify_677_length_seven_ratio_five_trace import prym_frobenius


def check_fifth_torsion():
    _, quotient = frobenius(11, 5)
    _, coefficients = prym_frobenius(19)
    prym = nmod_poly(coefficients[::-1], 5)
    for polynomial, degree, order in ((quotient, 6, 7812), (prym, 9, 1953124)):
        factors = polynomial.factor()[1]
        assert len(factors) == 2 and order % 31 == 0
        assert all(power == 1 and factor.degree() == degree
                   and eigenvalue_order(factor, 5) == order for factor, power in factors)


def fiber_coefficients(h):
    return [6250*h*h-108*h, -1350*h, -4500*h, -27, -324, -972]


def check_hilbert_fibers():
    # The Sylvester determinant has degree at most 4*2 + 5*1 in h.
    for h in range(14):
        quintic = fmpz_poly(fiber_coefficients(h))
        expected = -13881976577114112*h**3*(3125*h-2)**2*(3125*h-27)**3
        assert quintic.resultant(quintic.derivative()) == expected

    for numerator in (2, 27):
        quintic = fmpq_poly(fiber_coefficients(fmpq(numerator, 3125)))
        factors = quintic.factor()[1]
        assert sorted((factor.degree(), power) for factor, power in factors) == [(1, 2), (3, 1)]


if __name__ == "__main__":
    check_fifth_torsion()
    print("The quotient and Prym each have an order-31 action with no fixed 5-torsion.")
    check_hilbert_fibers()
    print("Every nonzero fixed-h fiber has genus two or one after normalization.")
