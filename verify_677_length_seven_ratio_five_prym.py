"""Measure the rank of ratio-five grid classes in the nine-dimensional Prym."""

from concurrent.futures import ProcessPoolExecutor
from itertools import product

from flint import nmod_mat

from verify_677_length_seven_ratio_five_rank import (
    ROOTS, Jacobian, SectionArithmetic, branches, derivative, multiply_jet,
    power_jet, product_poly, rows,
)
from verify_677_length_seven_ratio_five_trace import prym_frobenius

PRIME = 11
PRYM_ORDER = 14118188352
TRACES = {11: [-19, -11, -37, -507, 1066, -4691, 9158, 53797, -45244],
          13: [-22, 16, -148, -88, -2802, -7706, 46150, 143744, 192884]}
JET = 5
GRID = list(product(ROOTS, repeat=2))
BASE_FIBERS = range(-2, 3)
POINTS = [(1, y) for y in range(-3, 3)] + [(2, y) for y in range(-3, 0)]
DIFFERENTIALS = [(d-j, j) for d in (0, 2, 4) for j in range(d+1)]


class SepticArithmetic(SectionArithmetic):
    def product(self, left, right):
        return product_poly(left, right, self.modulus, JET)

    def span_products(self, left, right, dimension):
        products = []
        for f in reversed(left):
            products.extend(self.product(f, g) for g in right)
            if len(products) >= dimension and nmod_mat(products, self.prime).rank() == dimension:
                return self.echelon(products)[0]
        raise AssertionError("Products did not span the expected space")

    def quotient_space(self, domain, multipliers, target, dimension):
        dual = self.matrix(self.kernel(target)).transpose()
        conditions = []
        rank = len(domain)-dimension
        for multiplier in multipliers:
            products = self.matrix([self.product(f, multiplier) for f in domain])
            conditions.extend(rows((products*dual).transpose()))
            if nmod_mat(conditions, self.prime).rank() == rank:
                kernel = self.kernel(conditions)
                assert len(kernel) == dimension
                return kernel
        raise AssertionError("Section conditions did not reach the expected rank")


class SepticJacobian(Jacobian):
    """Do section arithmetic on the original smooth septic with D0=5H."""

    def __init__(self, prime, lift=False, ratio=5):
        self.prime = prime
        self.arithmetic = SepticArithmetic(prime, lift)
        modulus = self.arithmetic.modulus
        self.local_branches = branches(modulus, GRID, JET, ratio=ratio)
        degrees = [(d-j, j) for d in range(16) for j in range(min(d, 6)+1)]
        self.l3 = []
        for i, j in degrees:
            vector = []
            for x, y in self.local_branches:
                vector.extend(multiply_jet(power_jet(x, i, modulus), power_jet(y, j, modulus), modulus))
            self.l3.append(vector)
        self.identity = self.l3[:21]
        self.l2 = self.l3[:56]
        self.pencil = [self.l3[0], self.l3[degrees.index((5, 0))]]
        assert len(GRID)*JET > 210
        assert len(self.l3) == 91 and nmod_mat(self.l3, prime).rank() == 91

    def divisor(self, point):
        """Represent [P-iota(P)] using an affine divisor containing iota(P)."""
        x, y = point
        fibers = set(BASE_FIBERS)
        if -x not in fibers:
            fibers.remove(0)
            fibers.add(-x)
        orders = dict.fromkeys(product(fibers, ROOTS), 1)
        orders[-x, -y] -= 1
        orders[point] = orders.get(point, 0) + 1
        slots = [i*JET+k for i, grid_point in enumerate(GRID)
                 for k in range(orders.get(grid_point, 0))]
        assert len(slots) == 35
        arithmetic = self.arithmetic
        kernel = arithmetic.kernel([[g[i] for g in self.l2] for i in slots])
        assert len(kernel) == 21
        return rows(arithmetic.matrix(kernel)*arithmetic.matrix(self.l2))

    def neg(self, value):
        """The involution is negation on the Prym and reverses the grid order."""
        modulus = self.arithmetic.modulus
        return [[row[i+k] if k % 2 == 0 else -row[i+k] % modulus
                 for i in range((len(GRID)-1)*JET, -1, -JET) for k in range(JET)]
                for row in value]

    def flip_sections(self, left, right):
        a = self.arithmetic
        product_space = a.span_products(left, right, 56)
        common = a.quotient_space(self.l3, self.pencil, product_space, 21)
        return product_space, common

    def finish_flip(self, product_space, section):
        a = self.arithmetic
        multiplied = [a.product(section, g) for g in self.l3]
        kernel = a.quotient_space(self.l2, reversed(product_space), multiplied, 21)
        return rows(a.matrix(kernel)*a.matrix(self.l2))

    def tangent(self, value):
        p = self.prime
        field = SepticArithmetic(p)
        kernel = field.quotient_space(self.identity, self.pencil, value, 1)
        trivialization = rows(field.matrix(kernel)*field.matrix(self.identity))[0]
        h = []
        for x, _ in self.local_branches:
            section = [1]+[0]*(JET-1)
            for fiber in BASE_FIBERS:
                section = multiply_jet(section, [(x[0]-fiber) % p, *x[1:]], p)
            h.extend(section)
        representative = self.flip(value, self.identity, field.product(trivialization, h))
        assert field.echelon(representative) == field.echelon([field.product(h, f) for f in self.identity])
        result = [0]*len(DIFFERENTIALS)
        for index, (x, y) in enumerate(GRID):
            if x not in BASE_FIBERS:
                continue
            slot = JET*index
            section = next(f for f in representative if f[slot+1] % p)
            assert section[slot] % p == 0
            offset = section[slot]//p * pow(section[slot+1], -1, p) % p
            assert all((f[slot]-p*offset*f[slot+1]) % (p*p) == 0 for f in representative)
            scalar = offset*pow(derivative(y, p), -1, p) % p
            for k, (i, j) in enumerate(DIFFERENTIALS):
                result[k] = (result[k] + scalar*pow(x, i, p)*pow(y, j, p)) % p
        return result


def formal_column(point):
    jacobian = SepticJacobian(PRIME, lift=True)
    return jacobian.tangent(jacobian.times(PRYM_ORDER, jacobian.divisor(point)))


if __name__ == "__main__":
    for prime, expected in TRACES.items():
        traces, coefficients = prym_frobenius(prime)
        assert traces == expected
        if prime == PRIME:
            assert sum(coefficients) == PRYM_ORDER
        print(f"p={prime}: Prym traces {traces}, group order {sum(coefficients)}", flush=True)
    with ProcessPoolExecutor(max_workers=6) as pool:
        columns = []
        for point, coordinates in zip(POINTS, pool.map(formal_column, POINTS)):
            columns.append(coordinates)
            print(f"{point}: {coordinates}", flush=True)
    assert nmod_mat(columns, PRIME).rank() == 9
    print("The anti-invariant grid classes span the nine formal directions.")
