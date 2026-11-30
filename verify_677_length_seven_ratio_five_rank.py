"""Certify two independent divisor classes on the ratio-five quotient."""

from concurrent.futures import ProcessPoolExecutor

from flint import nmod_mat

JET = 4
ROOTS = range(-3, 4)
GRID = [(x, y) for x in range(1, 4) for y in ROOTS] + [(0, y) for y in range(1, 4)]
BASE = (1, 0)
ORDERS = {11: 10494744, 17: 88811768}
POINTS = [(2, 0), (1, 1)]


def multiply_jet(f, g, p):
    return [sum(f[i]*g[k-i] for i in range(k+1)) % p for k in range(JET)]


def product_poly(f, g, p):
    """Multiply in the product of truncated local rings."""
    result = []
    for i in range(0, len(f), JET):
        result.extend(multiply_jet(f[i:i+JET], g[i:i+JET], p))
    return result


def power_jet(f, n, p):
    value = [1, 0, 0, 0]
    for _ in range(n):
        value = multiply_jet(value, f, p)
    return value


def block_product(f, p):
    value = [1, 0, 0, 0]
    for r in ROOTS:
        value = multiply_jet(value, [(f[0]-r) % p, *f[1:]], p)
    return value


def derivative(y, p):
    result = 1
    for r in ROOTS:
        if r != y:
            result = result*(y-r) % p
    return result


def branches(p):
    results = []
    for x0, y0 in GRID:
        x = [x0 % p, 1, 0, 0]
        y = [y0 % p, 0, 0, 0]
        product = block_product(x, p)
        inverse = pow(derivative(y0, p), -1, p)
        for k in range(1, JET):
            y[k] = (5*product[k] - block_product(y, p)[k]) * inverse % p
        assert block_product(y, p) == [5*z % p for z in product]
        results.append((x, y))
    return results


def rows(matrix, count=None):
    if count is None:
        count = matrix.nrows()
    return [[int(matrix[i, j]) for j in range(matrix.ncols())] for i in range(count)]


def basis(vectors, p):
    matrix, rank = nmod_mat(vectors, p).rref()
    return rows(matrix, rank)


def perpendicular(vectors, p):
    matrix, nullity = nmod_mat(vectors, p).nullspace()
    return rows(matrix.transpose(), nullity)


def multiplication_conditions(domain, multipliers, target, p):
    """Return linear conditions for a combination of domain vectors."""
    dual = nmod_mat(perpendicular(target, p), p).transpose()
    conditions = []
    for multiplier in multipliers:
        products = [product_poly(f, multiplier, p) for f in domain]
        equations = nmod_mat(products, p) * dual
        conditions.extend(rows(equations.transpose()))
    return conditions


class Jacobian:
    """Represent [D-D0] by L(2D0-D) for effective D of degree 14."""

    def __init__(self, p):
        self.p=p
        local_branches = branches(p)
        assert len(local_branches)*JET > 84
        monomials = [(degree-j, j) for degree in range(0, 7, 2) for j in range(degree+1)]
        monomials.extend((degree-j, j) for degree in range(8, 13, 2) for j in range(7))
        self.l3 = []
        for i, j in monomials:
            vector = []
            for x, y in local_branches:
                vector.extend(multiply_jet(power_jet(x, i, p), power_jet(y, j, p), p))
            self.l3.append(vector)
        self.identity = self.l3[:9]
        self.l2 = self.l3[:23]
        assert len(self.l3) == 37 and nmod_mat(self.l3, p).rank() == 37

    def divisor(self, point):
        p = self.p
        orders = {grid_point: 2 for grid_point in GRID if grid_point[0] == 1}
        orders[BASE] -= 1
        orders[point] = orders.get(point, 0) + 1
        slots = [i*JET+k for i, grid_point in enumerate(GRID)
                 for k in range(orders.get(grid_point, 0))]
        assert len(slots) == 14
        matrix = nmod_mat([[g[i] for g in self.l2] for i in slots], p)
        null, nullity = matrix.nullspace()
        assert nullity == 9
        return rows(nmod_mat(rows(null.transpose(), nullity), p) * nmod_mat(self.l2, p))

    def flip(self, left, right):
        """Return the negative of the sum using multiplication and division of sections."""
        p = self.p
        product_space = basis([product_poly(f, g, p) for f in left for g in right], p)
        assert len(product_space) == 23
        conditions = multiplication_conditions(self.l3, self.identity, product_space, p)
        common = perpendicular(basis(conditions, p), p)
        assert len(common) == 9
        section = rows(nmod_mat(common[:1], p) * nmod_mat(self.l3, p))[0]
        multiplied_l3 = [product_poly(section, g, p) for g in self.l3]
        conditions = multiplication_conditions(self.l2, product_space, multiplied_l3, p)
        kernel = perpendicular(basis(conditions, p), p)
        assert len(kernel) == 9
        return rows(nmod_mat(kernel, p) * nmod_mat(self.l2, p))

    def is_zero(self, value):
        p = self.p
        conditions = multiplication_conditions(self.identity, self.identity, value, p)
        rank = nmod_mat(conditions, p).rank()
        assert rank in (8,9)
        return rank == 8

    def neg(self, value):
        return self.flip(value, self.identity)

    def add(self, left, right):
        return self.neg(self.flip(left, right))

    def times(self, scalar, value):
        result = self.identity
        while scalar:
            if scalar % 2:
                result = self.add(result, value)
            scalar //= 2
            if scalar:
                value = self.add(value, value)
        return result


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


if __name__ == "__main__":
    with ProcessPoolExecutor(max_workers=2) as pool:
        orders = list(pool.map(projected_orders, ORDERS))
    assert orders == [[4, 8], [2, 1]], orders
    print("Prime 11: 2-primary orders 4 and 8")
    print("Prime 17: 2-primary orders 2 and 1")
