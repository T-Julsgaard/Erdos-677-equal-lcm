"""Classify all rational line and conic sections supported on the septic grid."""

from fractions import Fraction
from itertools import combinations, combinations_with_replacement, product
from math import gcd, lcm

from flint import fmpq, fmpq_mat, fmpq_poly, nmod_poly

import sys as _sys
from pathlib import Path as _Path
_V = _Path(__file__).resolve().parents[1]
_sys.path[:0] = [str(_V), str(_V / 'length_seven_curves'), str(_V / 'length_seven_search')]
from verify_677_length_seven_cusp_contact import RATIOS
from verify_677_length_seven_ratio_five_trace import good_model

OFFSETS = range(-3, 4)
CELLS = list(product(OFFSETS, repeat=2))
MONOMIALS = [(0, 0), (1, 0), (0, 1), (2, 0), (1, 1), (0, 2)]
ORDER = 14

IRREDUCIBLE_CONICS = {
    Fraction(3, 2): {(-7, 0, 0, 1, -1, 1)},
    Fraction(2): {(-7, 0, 0, 1, 1, 1)},
    Fraction(3): {(-7, 0, 0, 1, -1, 1), (-8, 0, 0, 2, 1, 1)},
}
ADDITIONAL_LINES = {Fraction(4, 3), Fraction(5, 2), Fraction(6)}


def derivative(x):
    return 7*x**6-70*x**4+147*x**2-36


def dot(form, row):
    a, b, c, d, e, f = form
    u, v, w, x, y, z = row
    return a*u+b*v+c*w+d*x+e*y+f*z


def primitive(coefficients):
    coefficients = list(map(Fraction, coefficients))
    denominator = lcm(*(value.denominator for value in coefficients))
    integers = tuple(int(value*denominator) for value in coefficients)
    scale = gcd(*integers)
    if next(value for value in reversed(integers) if value) < 0:
        scale = -scale
    return tuple(value//scale for value in integers)


def grid_jets(ratio, x, y, order, poly, scalar):
    """Taylor coefficients of 1, x, y, x^2, xy, y^2 in the parameter x-x0."""
    def block(variable, precision):
        value = variable
        square = (variable**2).truncate(precision)
        for shift in (1, 4, 9):
            value = (value*(square-shift)).truncate(precision)
        return value

    x_series = poly([x, 1])
    y_coefficients = [y]
    target = block(x_series, order)*scalar(ratio)
    step = scalar(Fraction(1, derivative(y)))
    for index in range(1, order):
        residual = target[index]-block(poly(y_coefficients), index+1)[index]
        y_coefficients.append(step*residual)
    y_series = poly(y_coefficients)
    assert block(y_series, order) == target
    terms = [poly([1]), x_series, y_series, x_series**2, x_series*y_series, y_series**2]
    return [tuple(term[i] for term in terms) for i in range(order)]


def rational_jets(ratio, order=ORDER):
    return [grid_jets(ratio, x, y, order, fmpq_poly,
                      lambda value: fmpq(value.numerator, value.denominator))
            for x, y in CELLS]


def supported_lines(ratio, jets):
    candidates = {(k, 1, 0) for k in OFFSETS}
    candidates.update((k, 0, 1) for k in OFFSETS)
    for (x, y), (xx, yy) in combinations(CELLS, 2):
        candidates.add(primitive((xx*y-x*yy, yy-y, x-xx)))
    for x, y in CELLS:
        slope = ratio*Fraction(derivative(x), derivative(y))
        candidates.add(primitive((slope*x-y, -slope, 1)))
    return {line for line in candidates
            if sum(next(i for i, row in enumerate(point) if dot(line+(0,)*3, row)) for point in jets) == 7}


def product_of_lines(left, right):
    terms = [0]*6
    for (i, j), a in zip(MONOMIALS, left):
        for (u, v), b in zip(MONOMIALS, right):
            terms[MONOMIALS.index((i+u, j+v))] += a*b
    return primitive(terms)


def conic_residues(prime):
    values = [(1, x, y, x*x, x*y, y*y) for x, y in CELLS]
    for i in range(6):
        for tail in product(range(prime), repeat=5-i):
            form = (0,)*i+(1,)+tail
            if any(form[3:]):
                grid = [index for index, value in enumerate(values) if not dot(form, value) % prime]
                if grid:
                    yield form, grid


def incidence_patterns(ratio, prime, candidates):
    def reduce(value):
        return value.numerator*pow(value.denominator, -1, prime) % prime
    jets = [grid_jets(ratio, x, y, ORDER, lambda values: nmod_poly(values, prime), reduce)
            for x, y in CELLS]
    jets = [[tuple(map(int, row)) for row in point[1:]] for point in jets]
    patterns = set()
    for form, grid in candidates:
        pattern = []
        total = 0
        for point in grid:
            order = next((i for i, row in enumerate(jets[point], 1)
                          if dot(form, row) % prime), ORDER)
            total += order
            if total > ORDER:
                break
            pattern.append((point, order))
        if total == ORDER:
            patterns.add(tuple(pattern))
    return patterns


def rational_conics(patterns, jets):
    conics = set()
    for pattern in patterns:
        rows = [row for index, order in pattern for row in jets[index][:order]]
        reduced, rank = fmpq_mat(rows).rref()
        if rank == 6:
            continue
        assert rank == 5
        pivots = [next(j for j in range(6) if reduced[i, j]) for i in range(5)]
        free, = set(range(6))-set(pivots)
        vector = [Fraction(0)]*6
        vector[free] = 1
        for i, j in enumerate(pivots):
            value = -reduced[i, free]
            vector[j] = Fraction(int(value.numerator), int(value.denominator))
        conics.add(primitive(vector))
    return conics


def main():
    assert len(RATIOS) == 22
    by_prime = {prime: [] for prime in (11, 13, 17)}
    for ratio in RATIOS:
        prime = next(prime for prime in by_prime if good_model(prime, ratio))
        by_prime[prime].append(ratio)
    for prime, ratios in by_prime.items():
        candidates = list(conic_residues(prime))
        for ratio in ratios:
            jets = rational_jets(ratio)
            lines = supported_lines(ratio, jets)
            expected = {(k, 1, 0) for k in OFFSETS} | {(k, 0, 1) for k in OFFSETS}
            expected.update(((0, 1, 1), (0, -1, 1)))
            if ratio in ADDITIONAL_LINES:
                expected.update(((-1, 1, 1), (1, 1, 1)))
            assert lines == expected
            products = {product_of_lines(left, right)
                        for left, right in combinations_with_replacement(lines, 2)}
            conics = rational_conics(incidence_patterns(ratio, prime, candidates), jets)
            extras = IRREDUCIBLE_CONICS.get(ratio, set())
            assert conics == products | extras, (ratio, conics-products)
            for a, b, c, d, e, f in extras:
                assert 4*a*d*f-a*e*e-b*b*f+b*c*e-c*c*d
            print(f"{ratio}: {len(lines)} lines and {len(extras)} irreducible conics", flush=True)


if __name__ == "__main__":
    main()
