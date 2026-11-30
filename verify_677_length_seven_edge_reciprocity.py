"""Check reciprocity compatibility for the shared factors of seven-entry blocks."""

from fractions import Fraction
from itertools import combinations, product
from math import prod

from verify_677_length_seven_cusp_contact import RATIOS

OFFSETS = range(-3, 4)
CELLS = list(product(OFFSETS, repeat=2))


def block(center):
    return prod(center+i for i in OFFSETS)


def derivative(center):
    return 7*center**6 - 70*center**4 + 147*center**2 - 36


def second_derivative(center):
    return 42*center**5 - 280*center**3 + 294*center


def strip(value, prime):
    assert value
    exponent = 0
    while value % prime == 0:
        exponent += 1
        value //= prime
    return exponent, value


def factors(value):
    value = abs(value)
    assert value
    result = {}
    candidate = 2
    while candidate*candidate <= value:
        exponent, value = strip(value, candidate)
        if exponent:
            result[candidate] = exponent
        candidate += 1
    if value > 1:
        result[value] = 1
    return result


def value_of(form, x, y):
    a, b, c, quadratic = form
    value = a*x+b*y+c
    if quadratic:
        value += x*x+quadratic*x*y+y*y
    return value


def forms_and_orders(ratio):
    # Each tuple gives the two linear coefficients, constant, and conic sign.
    forms = [(1, 0, i, 0) for i in OFFSETS] + [(0, 1, j, 0) for j in OFFSETS]
    forms += [(-1, 1, 0, 0), (1, 1, 0, 0)]
    if ratio in (2, 3):
        forms.append((0, 0, -7, 1 if ratio == 2 else -1))
    primes = {2, 3, 5, 7}
    expansion = []
    for i, j in CELLS:
        x, y = -i, -j
        slope = ratio*Fraction(derivative(x), derivative(y))
        curvature = (ratio*second_derivative(x)-second_derivative(y)*slope**2)/(2*derivative(y))
        leading = []
        for a, b, c, sign in forms:
            coefficients = [value_of((a, b, c, sign), x, y), a+b*slope, b*curvature]
            if sign:
                coefficients[1] += 2*x+sign*y+(sign*x+2*y)*slope
                coefficients[2] += 1+sign*slope+slope**2+(sign*x+2*y)*curvature
            order, coefficient = next((order, Fraction(term))
                                      for order, term in enumerate(coefficients) if term)
            primes.update(factors(coefficient.numerator))
            primes.update(factors(coefficient.denominator))
            leading.append((order, coefficient))
        assert prod(c for _, c in leading[7:14]) == ratio*prod(c for _, c in leading[:7])
        expansion.append(leading)
    return forms, expansion, sorted(primes)


def epsilon(unit):
    return ((unit-1)//2) % 2


def omega(unit):
    return ((unit*unit-1)//8) % 2


def legendre(unit, prime):
    symbol = pow(unit % prime, (prime-1)//2, prime)
    assert symbol in (1, prime-1)
    return int(symbol == prime-1)


def hilbert(left, right, prime):
    a, u = left
    b, v = right
    if prime == 2:
        return (epsilon(u)*epsilon(v)+a*omega(v)+b*omega(u)) % 2
    return (a*b*epsilon(prime)+a*legendre(v, prime)+b*legendre(u, prime)) % 2


def pack(bits):
    return sum((bit % 2) << i for i, bit in enumerate(bits))


def reduce_vector(value, pivots):
    for pivot, row in pivots:
        if value >> pivot & 1:
            value ^= row
    return value


def echelon(columns):
    pivots = []
    for value in columns:
        value = reduce_vector(value, pivots)
        if value:
            pivots.append((value.bit_length()-1, value))
            pivots.sort(reverse=True)
    return pivots


def columns_for_characters(expansion, characters, pairs):
    for row in expansion:
        parts = []
        for i, j in pairs:
            a, left = row[i]
            b, right = row[j]
            constant = (-1)**(a*b)*left**b*right**a
            parity = factors(constant.numerator)
            for p, exponent in factors(constant.denominator).items():
                parity[p] = parity.get(p, 0)+exponent
            parity[-1] = int(constant < 0)
            assert parity.keys() <= set(characters)
            parts.append(parity)
        for character in characters:
            bits = [order if q == character else 0 for order, _ in row for q in characters]
            bits += [parity.get(character, 0) for parity in parts]
            yield pack(bits)


def local_values(ratio, prime, forms):
    a, b = ratio.denominator, ratio.numerator
    for x0, y0 in CELLS:
        exponent, left = strip(b*derivative(x0), prime)
        other, right = strip(a*derivative(y0), prime)
        if exponent == other:
            break
    else:
        raise AssertionError((ratio, prime))
    scale = prime**16
    x = x0+scale
    v = left*pow(right, -1, prime) % prime
    divisor = scale*prime**exponent
    for precision in (2, 4, 8, 16, 32):
        y = y0+scale*v
        error = a*block(y)-b*block(x)
        assert error % divisor == 0
        slope = a*derivative(y)
        assert slope % prime**exponent == 0
        modulus = prime**precision
        v = (v-error//divisor*pow(slope//prime**exponent, -1, modulus)) % modulus
    y = y0+scale*v
    assert v % prime and (a*block(y)-b*block(x)) % (divisor*prime**32) == 0
    entries = [strip(value_of(form, x, y), prime) for form in forms]
    assert max(e for e, _ in entries)+3 < 48
    assert max(e for e, _ in entries[:7]) == max(e for e, _ in entries[7:14]) == 16
    return entries


def local_right_side(entries, prime, characters, pairs):
    bits = []
    for exponent, unit in entries:
        if prime == 2:
            bits += [epsilon(unit), omega(unit)]
            bits += [exponent*legendre(2, q)+epsilon(q)*epsilon(unit) for q in characters[2:]]
        else:
            sign = exponent*epsilon(prime)
            bits += [sign, exponent*omega(prime)]
            for q in characters[2:]:
                unit_character = legendre(unit, q) if q == prime else exponent*legendre(prime, q)
                bits.append(unit_character+epsilon(q)*sign)
    bits += [hilbert(entries[i], entries[j], prime) for i, j in pairs]
    return pack(bits)


if __name__ == "__main__":
    assert len(RATIOS) == 22
    for ratio in RATIOS:
        forms, expansion, primes = forms_and_orders(ratio)
        incidences = [pack(order for order, _ in row) for row in expansion]
        assert len(echelon(incidences)) == len(forms)-1
        characters = [-1]+primes
        pairs = list(combinations(range(len(forms)), 2))
        system = echelon(columns_for_characters(expansion, characters, pairs))
        right_side = 0
        for prime in primes:
            entries = local_values(ratio, prime, forms)
            right_side ^= local_right_side(entries, prime, characters, pairs)
        assert not reduce_vector(right_side, system), ratio
        print(f"{ratio}: reciprocity system is compatible, rank {len(system)}")
