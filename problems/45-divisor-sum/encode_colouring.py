"""Generate an exact SAT instance for a two-colour divisor-sum search."""

from argparse import ArgumentParser
from itertools import count
from pathlib import Path
from shutil import copyfileobj
from tempfile import TemporaryFile

from verify_divisors import proper_divisors


def valuation(divisor, prime):
    exponent = 0
    while divisor % prime == 0:
        divisor //= prime
        exponent += 1
    return exponent


def bit_positions(bits):
    for i, byte in enumerate(bits.to_bytes((bits.bit_length() + 7) // 8, "little")):
        while byte:
            low_bit = byte & -byte
            yield i * 8 + low_bit.bit_length() - 1
            byte ^= low_bit


def feasible_layers(n, order):
    """Bit s at layer i means some exact sum can use prefix subtotal s."""
    reflected_suffix = [1 << n]
    for d in reversed(order):
        reflected_suffix.append(reflected_suffix[-1] | (reflected_suffix[-1] >> d))
    prefix = 1
    mask = (2 << n) - 1
    layers = []
    for d, suffix in zip(order, reversed(reflected_suffix)):
        layers.append(prefix & suffix)
        prefix |= (prefix << d) & mask
    return layers


def clauses(n, divisors):
    """One positive variable per red divisor, numbered in descending order."""
    # High valuations first tend to produce sparser intermediate layers.
    order = sorted(divisors, key=lambda d: (-valuation(d, 11), -valuation(d, 7), -d))
    colours = {d: i for i, d in enumerate(divisors, 1)}
    layers = feasible_layers(n, order)
    aux = count(len(colours) + 1)
    true = next(aux)
    yield [1]  # Exchange colour names to make the largest divisor red.
    yield [true]
    for colour in (1, -1):
        # A true state means the suffix can complete the indicated subtotal.
        states = {n: true}
        for d, layer in zip(reversed(order), reversed(layers)):
            has_colour = colour * colours[d]
            previous = {}
            merged = {}
            for subtotal in bit_positions(layer):
                skip = states.get(subtotal)
                take = states.get(subtotal + d)
                if take is None or take == skip or skip == true:
                    previous[subtotal] = skip
                    continue
                if skip is None and take == true:
                    previous[subtotal] = has_colour
                    continue
                key = (skip, take)
                state = merged.get(key)
                if state is None:
                    state = merged[key] = next(aux)
                    if skip is not None:
                        yield [-skip, state]
                    yield [-has_colour, -take, state] if take != true else [-has_colour, state]
                previous[subtotal] = state
            states = previous
        if states.get(0) is not None:
            yield [-states[0]]


def write_dimacs(path, n, divisors):
    with TemporaryFile(mode="w+", encoding="ascii", newline="\n") as body:
        variables = len(divisors)
        clause_count = 0
        for clause in clauses(n, divisors):
            clause_count += 1
            variables = max(variables, max(map(abs, clause)))
            print(*clause, 0, file=body)
        body.seek(0)
        with path.open("w", encoding="ascii", newline="\n") as output:
            print(f"p cnf {variables} {clause_count}", file=output)
            copyfileobj(body, output)
    return variables, clause_count


def main():
    parser = ArgumentParser(description=__doc__)
    parser.add_argument("n", type=int)
    parser.add_argument("output", type=Path)
    parser.add_argument("--prefix", type=int, help="use only this many largest divisors")
    args = parser.parse_args()
    if args.n < 2 or (args.prefix is not None and args.prefix < 1):
        parser.error("require n >= 2 and a positive prefix size")
    divisors = proper_divisors(args.n)[:args.prefix]
    variables, clause_count = write_dimacs(args.output, args.n, divisors)
    print(f"{args.n:,}, {len(divisors)} divisors, "
          f"{variables:,} variables, {clause_count:,} clauses")


if __name__ == "__main__":
    main()
