"""Verify the exact value of Erdős's two-colour divisor-sum minimum."""

import gzip
from pathlib import Path

from verify_divisors import scan


TARGET = 332_640
CERTIFICATE = Path(__file__).with_name("332640-proof.tree.gz")


def check_tree(n, proof):
    """Replay the arithmetic decision tree using only divisors greater than 1."""
    # Slot zero is reserved for the leaf marker.
    divisors = [0] + [d for d in range(n // 2, 1, -1) if n % d == 0]
    complements = [1 << d for d in divisors]
    moves = iter(proof)
    branches = leaves = 0

    def check_node(red, blue, uncoloured):
        nonlocal branches, leaves
        move = next(moves, None)
        if move is None:
            raise ValueError("The decision tree ended before this node")

        # Bit d is set exactly when some subset of the assigned colour
        # totals n - d. Adding divisor d shifts those bits right by d.
        while uncoloured:
            remaining = []
            for i in uncoloured:
                bit = complements[i]
                if red & bit:
                    if blue & bit:
                        if move != 0:
                            raise ValueError("Expected a leaf at the forced contradiction")
                        leaves += 1
                        return
                    blue |= blue >> divisors[i]
                elif blue & bit:
                    red |= red >> divisors[i]
                else:
                    remaining.append(i)
            if len(remaining) == len(uncoloured):
                break
            uncoloured = remaining

        if move == 0:
            raise ValueError("The claimed leaf has no forced contradiction")
        if move not in uncoloured:
            raise ValueError("The decision must colour an uncoloured proper divisor")
        branches += 1
        remaining = [i for i in uncoloured if i != move]
        d = divisors[move]
        check_node(red | red >> d, blue, remaining)
        check_node(red, blue | blue >> d, remaining)

    # Exchanging colours lets us fix the largest divisor to red.
    empty = 1 << n
    largest = divisors[1]
    check_node(empty | empty >> largest, empty, list(range(2, len(divisors))))
    if next(moves, None) is not None:
        raise ValueError("The certificate has unconsumed data after the tree")
    return branches, leaves


def main():
    individual, remaining = scan(TARGET - 1)
    if remaining:
        raise ValueError(f"Smaller unresolved integers: {remaining}")
    print(f"Verified avoiding colourings for all {TARGET - 1:,} smaller positive integers "
          f"({individual:,} individual checks).", flush=True)

    branches, leaves = check_tree(TARGET, gzip.decompress(CERTIFICATE.read_bytes()))
    print(f"Verified {branches:,} decisions and {leaves:,} contradiction leaves.")
    print(f"The two-colour divisor-sum minimum is {TARGET:,}, even with divisor 1 omitted.")


if __name__ == "__main__":
    main()
