"""Certify sixteen independent directions in the ratio-five grid subgroup."""

from concurrent.futures import ProcessPoolExecutor

from flint import fmpz_poly, nmod_mat, nmod_poly

from verify_677_length_seven_ratio_five_rank import (
    BASE, DIFFERENTIALS, GRID, Jacobian, SectionArithmetic, product_poly, rows,
)
from verify_677_length_seven_ratio_five_trace import CUSPS, ORDERS

PRIME = 13
TORUS_EXPONENT = 168
LOG_DIFFERENTIALS = DIFFERENTIALS + [(5-j, j) for j in range(6)]
POINTS = [(2, 0)] + [(x, y) for x in range(1, 4) for y in range(1, 4)]
POINTS += [(0, y) for y in range(1, 4)]
POINTS += [(x, -y) for x in range(1, 4) for y in range(1, 4)] + [(3, 0)]
UNITS = [[1, 1, 2, 1, -1, -1], [4, 5, -3, -1, -3, 0, 1],
         [31, 8, -10, -15, -8, 2, 7]]


class GeneralizedJacobian(Jacobian):
    """Represent [D-2E] + delta(label), where delta uses cusp values."""

    def __init__(self, prime, lift=False):
        super().__init__(prime, lift)
        self.modulus = self.arithmetic.modulus
        self.cusps = nmod_poly(CUSPS, self.modulus)
        self.residue_cusps = nmod_poly(CUSPS, prime)
        self.factors = [factor for factor, power in self.residue_cusps.factor()[1]
                        if power == 1]
        degrees = {13: [1, 2, 2, 2], 17: [1, 6], 53: [1, 3, 3]}
        assert sorted(factor.degree() for factor in self.factors) == degrees[prime]
        self.one = nmod_poly([1], self.modulus)
        h = self.reference_section(self.modulus)
        self.affine_base = [product_poly(h, f, self.modulus) for f in self.identity]

    def zero(self):
        return self.affine_base, self.one

    def inverse(self, label):
        reduced = nmod_poly(list(map(int, label.coeffs())), self.prime)
        gcd, inverse, _ = reduced.xgcd(self.residue_cusps)
        assert gcd == 1
        if self.modulus == self.prime:
            return inverse
        lifted = nmod_poly(list(map(int, inverse.coeffs())), self.modulus)
        result = (2*lifted - label*lifted**2) % self.cusps
        assert label*result % self.cusps == 1
        return result

    def point(self, point):
        return self.divisor(point), self.one

    def unit_at_cusps(self, sections):
        """Choose coefficients whose leading section value is a cusp unit."""
        residues = [nmod_poly(section[-7:], self.prime) for section in sections]
        weights = [0]*len(sections)
        value = nmod_poly([0], self.prime)
        for i, factor in enumerate(self.factors):
            if value % factor:
                continue
            j = next(j for j, residue in enumerate(residues) if residue % factor)
            scalar = next(c for c in range(1, self.prime)
                          if all((value + c*residues[j]) % f for f in self.factors[:i+1]))
            weights[j] = (weights[j]+scalar) % self.prime
            value += scalar*residues[j]
        return [weights]

    def flip(self, left, right, section_residue=None):
        arithmetic = self.arithmetic
        left_space, left_label = left
        right_space, right_label = right
        product_space, common = self.flip_sections(left_space, right_space)
        common_matrix = arithmetic.matrix(common)
        basis_matrix = common_matrix*arithmetic.matrix(self.l3)
        if section_residue is None:
            weights = self.unit_at_cusps(common)
        else:
            weights = arithmetic.section_weights(rows(basis_matrix), section_residue)
        weight_matrix = arithmetic.matrix(weights)
        coordinates = rows(weight_matrix*common_matrix)[0]
        section = rows(weight_matrix*basis_matrix)[0]
        leading_value = nmod_poly(coordinates[-7:], self.modulus)
        label = self.inverse((left_label*right_label*leading_value) % self.cusps)
        return self.finish_flip(product_space, section), label

    def normalize_negative(self, value):
        """Represent the negative of a class whose ordinary reduction vanishes."""
        p = self.prime
        field = SectionArithmetic(p)
        h = self.reference_section(p)
        h_squared = product_poly(h, h, p)
        trivialization = self.trivializing_section(value[0])
        section = product_poly(trivialization, h_squared, p)
        representative, label = self.flip(value, self.zero(), section)
        assert field.echelon(representative) == field.echelon(self.affine_base)
        return representative, label

    def toric_log(self, label):
        assert self.modulus == PRIME**2
        powered = pow(label, TORUS_EXPONENT, self.cusps)
        coefficients = [int(powered[j])-(j == 0) for j in range(7)]
        assert all(c % PRIME == 0 for c in coefficients)
        logarithm = nmod_poly([c//PRIME for c in coefficients], PRIME)
        # The trace on F_p[t]/(t^7-5) is seven times the constant coefficient.
        # Multiplying by t^(j+1) selects the coefficient of t^(6-j), with t^7=5.
        scale = 35*pow(70, -1, PRIME)
        return [0]*6 + [(scale*int(logarithm[6-j])) % PRIME for j in range(6)]

    def formal_coordinates(self, value):
        representative, label = self.normalize_negative(value)
        deformation = self.pair_deformation(representative, LOG_DIFFERENTIALS)
        return [(TORUS_EXPONENT*a+b) % PRIME for a, b in
                zip(deformation, self.toric_log(label))]

    def finite_torus_projection(self, value):
        p = self.prime
        assert p in (17, 53) and ORDERS[p] % PRIME != 0
        _, label = self.normalize_negative(self.times(ORDERS[p], value))
        linear = next(factor for factor in self.factors if factor.degree() == 1)
        scalar = int((label % linear)[0])
        label *= pow(scalar, -1, p)
        order = p**max(factor.degree() for factor in self.factors)-1
        assert order % PRIME == 0 and order % PRIME**2 != 0
        projected = pow(label, order//PRIME, self.cusps)
        assert pow(projected, PRIME, self.cusps) == 1
        return list(map(int, projected.coeffs()))


def formal_column(point):
    jacobian = GeneralizedJacobian(PRIME, lift=True)
    return jacobian.formal_coordinates(jacobian.times(ORDERS[PRIME], jacobian.point(point)))


def finite_column(task):
    prime, coefficients = task
    jacobian = Jacobian(11) if prime == 11 else GeneralizedJacobian(prime)
    point_class = jacobian.divisor if prime == 11 else jacobian.point
    value = jacobian.zero()
    for coefficient, point in zip(coefficients, POINTS):
        if coefficient:
            value = jacobian.add(value, jacobian.times(coefficient, point_class(point)))
    if prime != 11:
        return jacobian.finite_torus_projection(value)
    assert ORDERS[11] % PRIME == 0 and ORDERS[11] % PRIME**2 != 0
    projection = jacobian.times(ORDERS[11]//PRIME, value)
    assert jacobian.is_zero(jacobian.times(PRIME, projection))
    return projection


def check_formal_coordinates(columns):
    """Check the signs using div(t-1), div(t+1), and the x^2 fibers."""
    jacobian = GeneralizedJacobian(PRIME, lift=True)
    for sign in (1, -1):
        relation = [sum((columns[i, POINTS.index((j, sign*j))]
                         - columns[i, POINTS.index((0, j))]) for j in range(1, 4))
                    for i in range(12)]
        label = nmod_poly([-sign, 1], PRIME**2)
        expected = jacobian.toric_log(pow(jacobian.inverse(label), ORDERS[PRIME], jacobian.cusps))
        assert [int(value) % PRIME for value in relation] == expected
    for x in (2, 3):
        relation = [sum((columns[i, POINTS.index((x, y))] -
                         (columns[i, POINTS.index((1, y))] if y else 0))
                        for y in range(-3, 4)) for i in range(12)]
        assert all(int(value) % PRIME == 0 for value in relation)
    for unit in UNITS:
        assert abs(fmpz_poly(CUSPS).resultant(fmpz_poly(unit))) == 1
    unit_logs = [jacobian.toric_log(nmod_poly(unit, PRIME**2)) for unit in UNITS]
    assert nmod_mat(unit_logs, PRIME).rank() == 3


def check_finite_coordinates(pool, columns):
    relation_matrix, nullity = columns.nullspace()
    assert nullity == 11
    first_basis = nmod_mat([[relation_matrix[i, j] for j in range(4)]
                           for i in range(len(POINTS))], PRIME)
    combinations = nmod_mat([[1, 0, 6, 12], [0, 1, 2, 12],
                             [0, 0, 1, 0], [0, 0, 0, 1]], PRIME)
    relations = (first_basis*combinations).transpose()
    assert columns*relations.transpose() == nmod_mat(12, 4, PRIME)
    coefficient_vectors = rows(relations)
    tasks = [(p, vector) for p in (11, 17, 53)
             for vector in (coefficient_vectors if p != 53 else coefficient_vectors[2:])]
    values = list(pool.map(finite_column, tasks))
    j11 = Jacobian(11)
    assert not j11.is_zero(values[0])
    assert j11.is_zero(j11.add(values[1], j11.neg(j11.times(9, values[0]))))
    assert all(j11.is_zero(value) for value in values[2:4])
    g17 = GeneralizedJacobian(17)
    first, second = (nmod_poly(value, 17) for value in values[4:6])
    assert first != 1 and second == pow(first, 6, g17.cusps)
    assert values[6:8] == [[1], [1]]
    g53 = GeneralizedJacobian(53)
    first, second = (nmod_poly(value, 53) for value in values[8:10])
    assert first != 1 and all(second != pow(first, n, g53.cusps) for n in range(PRIME))
    return values[8:10]


if __name__ == "__main__":
    assert set(POINTS) == set(GRID)-{BASE}
    with ProcessPoolExecutor(max_workers=6) as pool:
        columns = nmod_mat(list(pool.map(formal_column, POINTS)), PRIME).transpose()
        assert columns.rank() == 12
        check_formal_coordinates(columns)
        print("p=13: generalized grid logarithms have rank 12; toric unit logs have rank 3",
              flush=True)
        projections = check_finite_coordinates(pool, columns)
        print(f"p=53: independent toric projections {projections}")
        print("p=11,17,53: four extra independent directions; generalized grid rank >= 16")
