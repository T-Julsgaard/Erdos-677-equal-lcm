"""Certify the sharp cusp-contact bound for arbitrary rational functions."""

from concurrent.futures import ProcessPoolExecutor
from fractions import Fraction
from itertools import chain, product

from flint import nmod_mat, nmod_mpoly_ctx, nmod_poly

from verify_677_length_seven_cusp_contact import RATIOS, candidate_cases, cusp_powers
from verify_677_length_seven_ratio_five_trace import good_model


def residue_values(factor, prime, normalise):
    """List elements whose Frobenius orbit has at least half the factor degree."""
    degree = factor.degree()
    if normalise:
        vectors = chain.from_iterable(
            ((0,)*index + (1,) + tail for tail in product(range(prime), repeat=degree-index-1))
            for index in range(1, degree)
        )
    else:
        vectors = product(range(prime), repeat=degree)
    for coefficients in vectors:
        value = nmod_poly(list(coefficients), prime)
        conjugate = pow(value, prime, factor)
        length = 1
        while conjugate != value:
            conjugate = pow(conjugate, prime, factor)
            length += 1
        if 2*length >= degree:
            yield value


def rule_out_degree(matrix, exponents, prime, ratio, maximum_degree):
    """Test a reduced interpolation pair by the finite zeros of its numerator."""
    kernel, nullity = matrix.transpose().nullspace()
    assert nullity > 0
    context = nmod_mpoly_ctx.get(("x", "y"), prime)
    x, y = context.gens()
    monomials = [x**i*y**j for i, j in exponents]
    size = len(monomials)
    g = sum((int(kernel[i, 0])*monomial for i, monomial in enumerate(monomials)), context.constant(0))
    h = sum((int(kernel[size+i, 0])*monomial for i, monomial in enumerate(monomials)), context.constant(0))
    assert g and h
    model = y*(y*y-1)*(y*y-4)*(y*y-9) - ratio*x*(x*x-1)*(x*x-4)*(x*x-9)

    def norm(section):
        result = model.resultant(section, "y")
        coefficients = result.to_dict()
        assert result and all(j == 0 for _, j in coefficients)
        return nmod_poly([int(coefficients.get((i, 0), 0))
                          for i in range(result.degrees()[0]+1)], prime)

    denominator = norm(h)
    for value in range(prime):
        section = g-value*h
        if section:
            numerator = norm(section)
            zero_bound = numerator.degree()-numerator.gcd(denominator).degree()
            if zero_bound > 2*maximum_degree:
                return zero_bound
    raise AssertionError((prime, ratio, maximum_degree, g, h))


def check_model(parameters):
    prime, ratio = parameters
    largest_degrees = {}
    for degree, order, pole_order in candidate_cases():
        largest_degrees[order, pole_order] = degree
    modulus, cusp = cusp_powers(Fraction(ratio), max(order for order, _ in largest_degrees), prime)

    factors = sorted(modulus.factor()[1], key=lambda entry: entry[0].degree())
    assert all(power == 1 for _, power in factors)
    rational, *nonrational = [factor for factor, _ in factors]
    assert rational.degree() == 1 and all(factor.degree() >= 3 for factor in nonrational)
    root = -int(rational[0]) % prime
    finite = modulus // rational
    tables = []
    for index, factor in enumerate(nonrational):
        complement = finite // factor
        common, inverse, _ = complement.xgcd(factor)
        assert common == 1
        idempotent = complement*(inverse % factor)
        tables.append([value*idempotent % finite
                       for value in residue_values(factor, prime, normalise=index == 0)])

    def vector(poly):
        return tuple(int(poly[i]) for i in range(6))

    evaluations = {}
    systems = []
    zero = nmod_poly([], prime)
    for (order, pole_order), degree in sorted(largest_degrees.items()):
        exponents = [(2*weight-j, j) for weight in range(pole_order+1)
                     for j in range(min(2*weight, 6)+1)]
        columns = []
        for i, j in exponents:
            shift = pole_order-(i+j)//2
            columns.append([cusp[j][index-shift] if index >= shift else zero
                            for index in range(order)])
        finite_columns = []
        for column in columns:
            finite_column = []
            for value in column:
                residue = vector(value % finite)
                evaluations.setdefault(residue, len(evaluations))
                finite_column.append(residue)
            finite_columns.append(finite_column)
        left = [list(chain.from_iterable(column))+[0]*order for column in finite_columns]
        indices = [[evaluations[value] for value in column] for column in finite_columns]
        rational_parts = [[-int(value(root)) for value in column] for column in columns]
        required = len(exponents)-degree
        assert required == 7*pole_order-degree-5
        systems.append((degree, required, exponents, left, indices, rational_parts))

    terms = [nmod_poly(list(coefficients), prime) for coefficients in evaluations]
    tested = 0
    degree_checks = []
    for choices in product(*tables):
        beta = sum(choices, zero)
        multiplied = [vector((-beta*value) % finite) for value in terms]
        for degree, required, exponents, left, indices, tails in systems:
            right = [list(chain.from_iterable(multiplied[index] for index in column))+tail
                     for column, tail in zip(indices, tails)]
            matrix = nmod_mat(left+right, prime)
            nullity = matrix.nrows()-matrix.rank()
            if nullity >= required:
                assert nullity == required, (parameters, degree, beta, nullity, required)
                zero_bound = rule_out_degree(matrix, exponents, prime, ratio, degree)
                degree_checks.append((degree, zero_bound))
        tested += 1
    return parameters, tested, len(systems), degree_checks


if __name__ == "__main__":
    models = set()
    assert len(RATIOS) == 22
    for ratio in RATIOS:
        prime = next(prime for prime in (11, 17) if good_model(prime, ratio))
        reduced = ratio.numerator*pow(ratio.denominator, -1, prime) % prime
        inverse = pow(reduced, -1, prime)
        models.add((prime, min(reduced, -reduced % prime, inverse, -inverse % prime)))
    with ProcessPoolExecutor(max_workers=len(models)) as pool:
        for (prime, ratio), tested, systems, checks in pool.map(check_model, sorted(models)):
            print(f"p={prime}, ratio={ratio}: {tested} cusp values, {systems} systems each, "
                  f"exceptional degree exclusions {checks}", flush=True)
