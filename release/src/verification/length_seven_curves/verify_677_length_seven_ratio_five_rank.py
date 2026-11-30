"""Certify rank at least seven and cusp indivisibility for ratio five."""

from concurrent.futures import ProcessPoolExecutor

from flint import nmod_mat

JET = 4
ROOTS = range(-3, 4)
GRID = [(x, y) for x in range(1, 4) for y in ROOTS] + [(0, y) for y in range(1, 4)]
BASE = (1, 0)
ORDERS = {11: 10494744, 17: 88811768}
POINTS = [(2, 0), (1, 1)]
LIFT_PRIME = 13
LIFT_ORDER = 20803743
LIFT_POINTS = [(2, 0), (1, 1), (1, 2), (1, 3), (2, 1), (2, 2), (2, 3)]
DIFFERENTIALS = [(1, 0), (0, 1), (3, 0), (2, 1), (1, 2), (0, 3)]


def multiply_jet(f, g, p):
    return [sum(f[i]*g[k-i] for i in range(k+1)) % p for k in range(len(f))]


def product_poly(f, g, p, jet=JET):
    """Multiply in the product of truncated local rings."""
    result = []
    for i in range(0, len(f), jet):
        result.extend(multiply_jet(f[i:i+jet], g[i:i+jet], p))
    return result


def power_jet(f, n, p):
    value = [1] + [0]*(len(f)-1)
    for _ in range(n):
        value = multiply_jet(value, f, p)
    return value


def block_product(f, p):
    value = [1] + [0]*(len(f)-1)
    for r in ROOTS:
        value = multiply_jet(value, [(f[0]-r) % p, *f[1:]], p)
    return value


def derivative(y, p):
    result = 1
    for r in ROOTS:
        if r != y:
            result = result*(y-r) % p
    return result


def branches(p, points=GRID, jet=JET, ratio=5):
    c = ratio.numerator * pow(ratio.denominator, -1, p) % p
    results = []
    for x0, y0 in points:
        x = [x0 % p, 1] + [0]*(jet-2)
        y = [y0 % p] + [0]*(jet-1)
        product = block_product(x, p)
        inverse = pow(derivative(y0, p), -1, p)
        for k in range(1, jet):
            y[k] = (c*product[k] - block_product(y, p)[k]) * inverse % p
        assert block_product(y, p) == [c*z % p for z in product]
        results.append((x, y))
    return results


def rows(matrix, count=None):
    if count is None:
        count = matrix.nrows()
    return [[int(matrix[i, j]) for j in range(matrix.ncols())] for i in range(count)]


def perpendicular(vectors, p):
    matrix, nullity = nmod_mat(vectors, p).nullspace()
    return rows(matrix.transpose(), nullity)


def pivot_columns(echelon, rank):
    return [next(j for j in range(echelon.ncols()) if echelon[i, j])
            for i in range(rank)]


class SectionArithmetic:
    """Exact linear algebra over the residue field or its lift modulo p^2."""

    def __init__(self, prime, lift=False):
        self.prime = prime
        self.modulus = prime**2 if lift else prime

    def matrix(self, vectors):
        return nmod_mat(vectors, self.modulus)

    def echelon(self, vectors):
        field_matrix = nmod_mat(vectors, self.prime)
        over_field, rank = field_matrix.rref()
        pivots = pivot_columns(over_field, rank)
        if self.modulus == self.prime:
            return rows(over_field, rank), pivots

        assert rank > 0
        independent = pivot_columns(field_matrix.transpose().rref()[0], rank)
        chosen = [vectors[i] for i in independent]
        block = [[row[j] for j in pivots] for row in chosen]
        start = self.matrix(rows(nmod_mat(block, self.prime).inv()))
        inverse = 2*start - start*self.matrix(block)*start
        normal = rows(inverse*self.matrix(chosen))
        coefficients = self.matrix([[row[j] for j in pivots] for row in vectors])
        assert coefficients*self.matrix(normal) == self.matrix(vectors)
        return normal, pivots

    def kernel(self, vectors):
        if self.modulus == self.prime:
            return perpendicular(vectors, self.prime)
        echelon, pivots = self.echelon(vectors)
        width = len(vectors[0])
        kernel = []
        for j in range(width):
            if j in pivots:
                continue
            solution = [0]*width
            solution[j] = 1
            for i, pivot in enumerate(pivots):
                solution[pivot] = -echelon[i][j] % self.modulus
            kernel.append(solution)
        return kernel

    def conditions(self, domain, multipliers, target):
        """Return linear conditions for products to lie in the target."""
        dual = self.matrix(self.kernel(target)).transpose()
        conditions = []
        for multiplier in multipliers:
            products = [product_poly(f, multiplier, self.modulus) for f in domain]
            equations = self.matrix(products) * dual
            conditions.extend(rows(equations.transpose()))
        return conditions

    def section_weights(self, section_basis, residue):
        """Solve for weights with the specified evaluation vector modulo p."""
        field_matrix = nmod_mat(section_basis, self.prime)
        echelon, rank = field_matrix.rref()
        assert rank == len(section_basis)
        pivots = pivot_columns(echelon, rank)
        block = nmod_mat([[row[j] for j in pivots] for row in section_basis], self.prime)
        coordinates = rows(nmod_mat([[residue[j] for j in pivots]], self.prime)*block.inv())
        assert nmod_mat(coordinates, self.prime)*field_matrix == nmod_mat([residue], self.prime)
        return coordinates


class Jacobian:
    """Represent [D-D0] by L(2D0-D) for effective D of degree 14."""

    def __init__(self, prime, lift=False, ratio=5):
        self.arithmetic = SectionArithmetic(prime, lift)
        self.prime = prime
        modulus = self.arithmetic.modulus
        self.local_branches = branches(modulus, ratio=ratio)
        assert len(self.local_branches)*JET > 84
        monomials = [(degree-j, j) for degree in range(0, 7, 2) for j in range(degree+1)]
        monomials.extend((degree-j, j) for degree in range(8, 13, 2) for j in range(7))
        self.l3 = []
        for i, j in monomials:
            vector = []
            for x, y in self.local_branches:
                vector.extend(multiply_jet(power_jet(x, i, modulus),
                                           power_jet(y, j, modulus), modulus))
            self.l3.append(vector)
        self.identity = self.l3[:9]
        self.l2 = self.l3[:23]
        assert len(self.l3) == 37 and nmod_mat(self.l3, prime).rank() == 37

    def divisor(self, point=None, *, cusp_slope=None):
        arithmetic = self.arithmetic
        assert (point is None) != (cusp_slope is None)
        orders = {grid_point: 2 for grid_point in GRID if grid_point[0] == 1}
        orders[BASE] -= 1
        if point is not None and point != (0, 0):
            orders[point] = orders.get(point, 0) + 1
        slots = [i*JET+k for i, grid_point in enumerate(GRID)
                 for k in range(orders.get(grid_point, 0))]
        equations = [[g[i] for g in self.l2] for i in slots]
        if point == (0, 0):
            equations.append([1]+[0]*(len(self.l2)-1))
        if cusp_slope is not None:
            # The seven degree-eight coefficients give (s^4*g)|_{s=0}.
            equations.append([0]*(len(self.l2)-7)
                             + [pow(cusp_slope, j, arithmetic.modulus) for j in range(7)])
        assert len(equations) == 14
        kernel = arithmetic.kernel(equations)
        assert len(kernel) == 9
        return rows(arithmetic.matrix(kernel)*arithmetic.matrix(self.l2))

    def flip_sections(self, left, right):
        arithmetic = self.arithmetic
        modulus = arithmetic.modulus
        products = [product_poly(f, g, modulus) for f in left for g in right]
        product_space, _ = arithmetic.echelon(products)
        assert len(product_space) == 23
        common = arithmetic.kernel(arithmetic.conditions(self.l3, self.identity, product_space))
        assert len(common) == 9
        return product_space, common

    def finish_flip(self, product_space, section):
        arithmetic = self.arithmetic
        modulus = arithmetic.modulus
        multiplied_l3 = [product_poly(section, g, modulus) for g in self.l3]
        kernel = arithmetic.kernel(arithmetic.conditions(self.l2, product_space, multiplied_l3))
        assert len(kernel) == 9
        return rows(arithmetic.matrix(kernel)*arithmetic.matrix(self.l2))

    def flip(self, left, right, section_residue=None):
        """Return the negative of the sum using multiplication and division of sections."""
        arithmetic = self.arithmetic
        product_space, common = self.flip_sections(left, right)
        section_basis = rows(arithmetic.matrix(common)*arithmetic.matrix(self.l3))
        if section_residue is None:
            section = section_basis[0]
        else:
            weights = arithmetic.section_weights(section_basis, section_residue)
            section = rows(arithmetic.matrix(weights)*arithmetic.matrix(section_basis))[0]
        return self.finish_flip(product_space, section)

    def is_zero(self, value):
        assert self.prime == self.arithmetic.modulus
        conditions = self.arithmetic.conditions(self.identity, self.identity, value)
        rank = self.arithmetic.matrix(conditions).rank()
        assert rank in (8,9)
        return rank == 8

    def neg(self, value):
        return self.flip(value, self.zero())

    def zero(self):
        return self.identity

    def add(self, left, right):
        return self.neg(self.flip(left, right))

    def times(self, scalar, value):
        result = self.zero()
        while scalar:
            if scalar % 2:
                result = self.add(result, value)
            scalar //= 2
            if scalar:
                value = self.add(value, value)
        return result

    def trivializing_section(self, value):
        field = SectionArithmetic(self.prime)
        constraints = field.conditions(self.identity, self.identity, value)
        coefficients = field.kernel(constraints)
        assert len(coefficients) == 1
        return rows(field.matrix(coefficients)*field.matrix(self.identity))[0]

    def reference_section(self, modulus):
        """Evaluate (x^2 - 1)^2, whose divisor is 2E - 2H."""
        section = []
        for x, _ in self.local_branches:
            x_squared = power_jet(x, 2, modulus)
            x_squared[0] = (x_squared[0]-1) % modulus
            section.extend(power_jet(x_squared, 2, modulus))
        return section

    def tangent(self, value):
        """Pair a class reducing to zero with the six regular differentials."""
        p = self.prime
        assert self.arithmetic.modulus == p*p
        field = SectionArithmetic(p)
        trivialization = self.trivializing_section(value)
        h = self.reference_section(p)
        representative = self.flip(value, self.identity, product_poly(trivialization, h, p))
        expected = [product_poly(h, f, p) for f in self.identity]
        assert field.echelon(representative) == field.echelon(expected)
        return self.pair_deformation(representative, DIFFERENTIALS)

    def pair_deformation(self, representative, differentials):
        p = self.prime
        result = [0]*len(differentials)
        for index, ((x0, y0), (x, y)) in enumerate(zip(GRID, self.local_branches)):
            if x0 != 1:
                continue
            start = index*JET
            local_sections = [row[start:start+JET] for row in representative]
            a, b = quadratic_deformation(local_sections, p)
            f_prime = derivative(y0, p)
            derivative_change = (42*y0**5 - 280*y0**3 + 294*y0)*y[1]
            reciprocal = [pow(f_prime, -1, p),
                          -derivative_change*pow(f_prime, -2, p) % p, 0, 0]
            for k, (i, j) in enumerate(differentials):
                monomial = multiply_jet(power_jet(x, i, p), power_jet(y, j, p), p)
                constant, linear, *_ = multiply_jet(monomial, reciprocal, p)
                result[k] = (result[k] + a*constant + b*linear) % p
        return result


def quadratic_deformation(sections, p):
    """Recover a,b in the local equation z^2 + p*(a*z+b)."""
    f0, f1, f2, f3 = next(section for section in sections if section[2] % p)
    assert f0 % p == 0 and f1 % p == 0
    inverse = pow(f2, -1, p)
    b = (f0//p)*inverse % p
    a = (f1//p - b*f3)*inverse % p
    for c0, c1, c2, c3 in sections:
        assert (c0 - p*b*c2) % (p*p) == 0
        assert (c1 - p*(a*c2 + b*c3)) % (p*p) == 0
    return a, b


def projected_orders(prime):
    jacobian = Jacobian(prime)
    orders = []
    for point in POINTS:
        value = jacobian.divisor(point)
        assert not jacobian.is_zero(value)
        assert jacobian.is_zero(jacobian.add(value, jacobian.neg(value)))
        projection = jacobian.times(ORDERS[prime]//8, value)
        for exponent in range(4):
            if jacobian.is_zero(projection):
                orders.append(2**exponent)
                break
            projection = jacobian.add(projection, projection)
        else:
            raise AssertionError("Wrong group order")
    return orders


def lifted_tangent(point):
    jacobian = Jacobian(LIFT_PRIME, lift=True)
    return jacobian.tangent(jacobian.times(LIFT_ORDER, jacobian.divisor(point)))


def check_rank_seven(tangents):
    matrix = nmod_mat(tangents, LIFT_PRIME).transpose()
    relation, nullity = matrix.nullspace()
    assert nullity == 1
    coefficients = tuple(int(relation[i, 0]) for i in range(len(LIFT_POINTS)))
    assert coefficients == (7, 5, 5, 8, 9, 1, 1)

    jacobian = Jacobian(11)
    value = jacobian.identity
    for coefficient, point in zip(coefficients, LIFT_POINTS):
        value = jacobian.add(value, jacobian.times(coefficient, jacobian.divisor(point)))
    assert ORDERS[11] % LIFT_PRIME == 0
    projection = jacobian.times(ORDERS[11]//LIFT_PRIME, value)
    assert not jacobian.is_zero(projection)
    assert jacobian.is_zero(jacobian.times(LIFT_PRIME, projection))
    print("Seven independent classes: rank six in the formal group at 13,"
          " with its kernel detected by reduction at 11")


def cusp_class(jacobian):
    # The fiber at x^2 = 1 is linearly equivalent to the cusp divisor.
    value = jacobian.identity
    for y in ROOTS:
        if y != BASE[1]:
            value = jacobian.add(value, jacobian.divisor((1, y)))
    return value


def cusp_class_is_indivisible(prime, order, ratio=5):
    jacobian = Jacobian(prime, ratio=ratio)
    assert order % 7 == 0
    value = cusp_class(jacobian)
    projection = jacobian.times(order//7, value)
    assert jacobian.is_zero(jacobian.times(7, projection))
    return not jacobian.is_zero(projection)


def check_cusp_class():
    assert cusp_class_is_indivisible(19, 120323308)
    print("Cusp class: nonzero reduction modulo 7 at prime 19")


if __name__ == "__main__":
    with ProcessPoolExecutor(max_workers=len(LIFT_POINTS)) as pool:
        orders = list(pool.map(projected_orders, ORDERS))
        tangents = list(pool.map(lifted_tangent, LIFT_POINTS))
    assert orders == [[4, 8], [2, 1]], orders
    print("Prime 11: 2-primary orders 4 and 8")
    print("Prime 17: 2-primary orders 2 and 1")
    check_rank_seven(tangents)
    check_cusp_class()
