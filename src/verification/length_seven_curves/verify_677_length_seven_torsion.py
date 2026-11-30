"""Certify genus-six residual images and small-prime irreducibility at length seven."""

from concurrent.futures import ProcessPoolExecutor
from fractions import Fraction
from math import isqrt

from flint import fmpz, fmpz_poly, nmod_poly

from verify_677_length_seven_cusp_contact import RATIOS
from verify_677_length_seven_ratio_five_division import check_transvection_closure, eigenvalue_order
from verify_677_length_seven_ratio_five_trace import (
    CRITICAL, frobenius_coefficients, good_model, point_counts,
)

# In increasing ratio order, give the node prime, order-65 prime, and even-theta prime.
WITNESSES = [
    (433, 151, 17), (2417, 61, 11), (89939, 43, 97), (37, 101, 11),
    (12163, 67, 47), (347, 23, 17), (38122968287019313, 43, 53),
    (948344094493, 53, 11), (72912517, 101, 11), (991146924439453, 23, 11),
    (37, 23, 17), (2869913239, 43, 11), (2730239, 109, 41),
    (266881409796803, 211, 53), (137, 53, 11), (137, 79, 31),
    (64290647779, 43, 41), (61, 23, 97), (1583, 199, 11), (37, 151, 29),
    (126091601761147213, 43, 11), (137, 67, 17),
]


def check_node(ratio, prime):
    a, b = ratio.denominator, ratio.numerator
    critical = CRITICAL[::2]
    rescaled = [value*b**(2*i)*a**(6-2*i) for i, value in enumerate(critical)]
    assert fmpz(prime).is_prime() and prime > 7 and a*b % prime
    resultant = fmpz_poly(critical).resultant(fmpz_poly(rescaled))
    assert resultant % prime == 0 and resultant % (prime*prime) != 0
    left = nmod_poly(critical, prime)
    right = nmod_poly(rescaled, prime)
    assert left.degree() == right.degree() == 3 and left[0]
    assert left.gcd(left.derivative()).degree() == 0 and left.gcd(right).degree() == 1


def reduction_model(prime, ratio):
    value = ratio.numerator*pow(ratio.denominator, -1, prime) % prime
    inverse = pow(value, -1, prime)
    return prime, min(value, -value % prime, inverse, -inverse % prime)


def frobenius_profile(model):
    prime, ratio = model
    counts = point_counts(prime, Fraction(ratio))
    traces = [prime**j+1-count for j, count in enumerate(counts, 1)]
    return frobenius_coefficients(prime, traces)[::-1]


def invariant_dimensions(coefficients, ell):
    factors = nmod_poly(coefficients, ell).factor()[1]
    dimensions = {0}
    for factor, exponent in factors:
        dimensions = {i+j*factor.degree() for i in dimensions for j in range(exponent+1)}
    return dimensions


if __name__ == "__main__":
    assert len(WITNESSES) == len(RATIOS) == 22
    primes = [p for p in range(11, 74, 2) if all(p%d for d in range(3, isqrt(p)+1, 2))]
    models = {}
    required = set()
    for ratio, (node, order_prime, even_prime) in zip(RATIOS, WITNESSES):
        check_node(ratio, node)
        models[ratio] = [reduction_model(prime, ratio) for prime in primes if good_model(prime, ratio)]
        for prime in (order_prime, even_prime):
            assert good_model(prime, ratio)
            required.add(reduction_model(prime, ratio))
        required.update(models[ratio])
    tasks = sorted(required)
    with ProcessPoolExecutor(max_workers=8) as pool:
        coefficients = dict(zip(tasks, pool.map(frobenius_profile, tasks)))

    for index, (ratio, (node, order_prime, even_prime)) in enumerate(zip(RATIOS, WITNESSES)):
        order_polynomial = nmod_poly(coefficients[reduction_model(order_prime, ratio)], 2)
        assert order_polynomial.factor()[1] == [(order_polynomial, 1)]
        assert eigenvalue_order(order_polynomial, 2) == 65
        if index == 0:
            check_transvection_closure(order_polynomial)

        even_polynomial = nmod_poly(coefficients[reduction_model(even_prime, ratio)], 2)
        factors = even_polynomial.factor()[1]
        assert even_polynomial(1) and all(power == 1 for _, power in factors)
        self_reciprocal = sum(factor == nmod_poly(factor.coeffs()[::-1], 2) for factor, _ in factors)
        assert self_reciprocal % 2 == 0
        for ell in (3, 5, 7):
            possible = set(range(1, 12))
            for model in models[ratio]:
                possible.intersection_update(invariant_dimensions(coefficients[model], ell))
                if not possible:
                    break
            assert not possible, (ratio, ell, possible)
        print(f"{ratio}: node at {node}, mod-2 witnesses {order_prime} and {even_prime}, "
              "irreducible at 3, 5 and 7", flush=True)
