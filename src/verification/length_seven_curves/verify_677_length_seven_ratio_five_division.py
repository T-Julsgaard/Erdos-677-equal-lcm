"""Certify the Galois and division-cover calculations at ratio five."""

from flint import fmpz, fmpz_poly, nmod_poly

from verify_677_length_seven_ratio_five_rank import Jacobian, cusp_class
from verify_677_length_seven_ratio_five_trace import (
    CRITICAL, CUSPS, frobenius_coefficients, point_counts, prym_frobenius,
)


def frobenius(prime, ell):
    counts = point_counts(prime)
    traces = [prime**r+1-count for r, count in enumerate(counts, 1)]
    coefficients = frobenius_coefficients(prime, traces)
    return sum(coefficients), nmod_poly(coefficients[::-1], ell)


def eigenvalue_order(factor, ell):
    x = nmod_poly([0, 1], ell)
    order = ell**factor.degree()-1
    for prime, _ in fmpz(order).factor():
        prime = int(prime)
        while order % prime == 0 and pow(x, order//prime, factor) == 1:
            order //= prime
    return order


def check_node():
    prime = 2730239
    assert fmpz(prime).is_prime()
    critical = nmod_poly(CRITICAL, prime)
    scaled = nmod_poly([a*pow(5, i, prime) for i, a in enumerate(CRITICAL)], prime)
    assert critical.gcd(critical.derivative()).degree() == 0
    assert critical.gcd(scaled).degree() == 2
    septic = fmpz_poly([0, -36, 0, 49, 0, -14, 0, 1])
    x, y = 1021005, 1685585
    assert septic.derivative()(x) % prime == septic.derivative()(y) % prime == 0
    difference = septic(y)-5*septic(x)
    assert difference % prime == 0 and difference % (prime*prime) != 0
    assert (x, y) != ((-x) % prime, (-y) % prime)


class BinaryField:
    """Use twelve-bit integers for the Frobenius field at 109."""

    def __init__(self, polynomial):
        self.polynomial = sum(int(c) << i for i, c in enumerate(polynomial.coeffs()))

    def multiply_by_x(self, value):
        shifted = value << 1
        return shifted ^ self.polynomial if shifted >> 12 else shifted

    def multiply(self, left, right):
        value = 0
        while right:
            if right & 1:
                value ^= left
            right >>= 1
            left = self.multiply_by_x(left)
        return value

    def power(self, value, exponent):
        result = 1
        while exponent:
            if exponent & 1:
                result = self.multiply(result, value)
            value = self.multiply(value, value)
            exponent >>= 1
        return result

    def trace(self, value, degree):
        result = 0
        for _ in range(degree):
            result ^= value
            value = self.multiply(value, value)
        assert result in (0, 1)
        return result

    def pairing_masks(self):
        basis = [1 << i for i in range(12)]
        conjugates = [self.power(y, 64) for y in basis]
        basis_masks = [sum(self.trace(self.multiply(x, y), 12) << j
                           for j, y in enumerate(conjugates)) for x in basis]
        masks = [0]*4096
        for value in range(1, 4096):
            low_bit = value & -value
            masks[value] = masks[value ^ low_bit] ^ basis_masks[low_bit.bit_length()-1]
        return masks


def check_transvection_closure(polynomial):
    """Close all 65-cycles under the symplectic transvection rule."""
    field = BinaryField(polynomial)
    pairing = field.pairing_masks()
    remaining = set(range(1, 4096))
    orbit_counts = [0, 0]
    while remaining:
        first = min(remaining)
        orbit = [first]
        for _ in range(64):
            orbit.append(field.multiply_by_x(orbit[-1]))
        assert len(set(orbit)) == 65 and field.multiply_by_x(orbit[-1]) == first
        remaining.difference_update(orbit)
        value = field.trace(field.power(first, 65), 6)
        target = 2080 if value else 4095
        orbit_counts[value] += 1
        reached = set(orbit)
        for i, left in enumerate(orbit):
            for right in orbit[:i]:
                if (pairing[left] & right).bit_count() % 2 and (total := left ^ right) not in reached:
                    reached.add(total)
                    orbit.append(total)
            if len(reached) == target:
                break
        assert len(reached) == target
    assert orbit_counts == [31, 32]


def check_cusp_field(prime, ell, slope, order, ratio=5):
    assert ratio.denominator*pow(slope, 7, prime) % prime == ratio.numerator % prime
    assert order % ell == 0
    jacobian = Jacobian(prime, ratio=ratio)
    point = jacobian.divisor(cusp_slope=slope)
    boundary = jacobian.add(cusp_class(jacobian), jacobian.neg(point))
    projected = jacobian.times(order//ell, boundary)
    assert not jacobian.is_zero(projected)
    assert jacobian.is_zero(jacobian.times(ell, projected))


def check_prym_transvection_word():
    """Check the relation on two unimodular pairs and the six radical coordinates."""
    basis = [[int(i == j) for i in range(10)] for j in range(10)]

    def add(left, right):
        return [(a+b) % 4 for a, b in zip(left, right)]

    def pairing(left, right, start, stop):
        return sum(left[i]*right[i+1]-left[i+1]*right[i] for i in range(start, stop, 2))

    def transvection(direction, vector):
        scale = pairing(vector, direction, 0, 4) + 2*pairing(vector, direction, 4, 10)
        return [(v+scale*d) % 4 for v, d in zip(vector, direction)]

    first, second = basis[0], basis[2]
    for mask in range(1, 64):
        w = [0]*4 + [(mask >> i) & 1 for i in range(6)]
        for i, vector in enumerate(basis):
            result = vector
            for u in (add(first, second), second, first):
                result = transvection(add(u, w), transvection(u, result))
            assert all((a-b) % 2 == 0 for a, b in zip(result, vector))
            if i >= 4:
                expected = add(vector, [2*pairing(vector, w, 4, 10)*d for d in w])
                assert result == expected


def check_norm_twists(prime, order):
    jacobian = Jacobian(prime)
    minus_origin = jacobian.neg(jacobian.divisor((0, 0)))
    theta = jacobian.zero()
    for y in (1, 2, 3):
        point = jacobian.divisor((0, y))
        theta = jacobian.add(theta, jacobian.add(point, minus_origin))
    assert jacobian.is_zero(jacobian.times(order//2, theta))
    ordinary = jacobian.times(order//2, minus_origin)
    assert not jacobian.is_zero(ordinary)
    assert jacobian.is_zero(jacobian.times(2, ordinary))


def check_mod_three_image():
    _, quotient = frobenius(19, 3)
    _, coefficients = prym_frobenius(73)
    prym = nmod_poly(coefficients[::-1], 3)
    for polynomial, dimension, order, prime in ((quotient, 12, 146, 73), (prym, 18, 19684, 37)):
        assert polynomial.degree() == dimension and polynomial.factor()[1] == [(polynomial, 1)]
        assert eigenvalue_order(polynomial, 3) == order and order % prime == 0
        assert fmpz(prime).is_prime() and 42 % prime != 0
        assert pow(3, dimension, prime) == 1
        assert all(pow(3, j, prime) != 1 for j in range(1, dimension))


if __name__ == "__main__":
    check_node()
    _, f109 = frobenius(109, 2)
    assert f109.factor()[1] == [(f109, 1)] and eigenvalue_order(f109, 2) == 65
    _, f97 = frobenius(97, 2)
    assert sorted((g.degree(), e, eigenvalue_order(g, 2)) for g, e in f97.factor()[1]) == [(6, 1, 21)]*2
    check_transvection_closure(f109)
    print("Mod 2: the transvection directions fill all 4095 nonzero vectors", flush=True)

    check_mod_three_image()
    print("Mod 3: irreducible prime-order powers on the quotient and Prym")
    order23, _ = frobenius(23, 3)
    check_cusp_field(23, 3, 7, order23)

    order103, f103 = frobenius(103, 2)
    assert order103 % 4 == 0
    assert sorted((g.degree(), e, eigenvalue_order(g, 2)) for g, e in f103.factor()[1]) == [
        (1, 2, 1), (10, 1, 33),
    ]
    slopes = nmod_poly(CUSPS, 103)
    assert sorted(g.degree() for g, e in slopes.factor()[1] if e == 1) == [1, 6]
    check_cusp_field(103, 2, 65, order103)
    print("Cusp field: indivisible by 3 at 23 and by 2 at 103")
    print("Frobenius at 103: order 66 on J[4], one nontrivial unipotent block at eigenvalue 1")
    check_prym_transvection_word()
    check_norm_twists(103, order103)
    print("Optimal Prym: transvection word verified modulo four")
    print("Grid twists at 103: the ordinary norm and the theta norm have different 2-primary projections")
