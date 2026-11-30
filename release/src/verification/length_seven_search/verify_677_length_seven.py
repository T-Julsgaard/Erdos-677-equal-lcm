"""Extend the exact length-seven search using the links at offsets -2 and 2."""

import argparse
from concurrent.futures import ProcessPoolExecutor
from itertools import repeat
from pathlib import Path

import sys as _sys
from pathlib import Path as _Path
_sys.path.insert(0, str(_Path(__file__).resolve().parents[1]))
from search_677 import defect
from search_677_centered import defect_ratios, scaled_root
from verify_677_all_edges import all_edges_threshold, find_collision


LENGTH = 7
LINK_CUTOFF = 100
COMMON_DIVISOR = (LINK_CUTOFF + 1)**4
ERROR_NUMERATOR = 40


def largest_partial_quotient(numerator, denominator):
    """Read the exact Euclidean quotients, batching common prefixes."""
    largest = 0
    while denominator:
        shift = max(0, denominator.bit_length() - 64)
        if shift:
            top_numerator = numerator >> shift
            top_denominator = denominator >> shift
            # The true fraction lies strictly between these two endpoints.
            lo_n, lo_d = top_numerator, top_denominator + 1
            hi_n, hi_d = top_numerator + 1, top_denominator
            a, b, c, d = 1, 0, 0, 1
            while lo_d and hi_d:
                lo_quotient, lo_remainder = divmod(lo_n, lo_d)
                hi_quotient, hi_remainder = divmod(hi_n, hi_d)
                if lo_quotient != hi_quotient:
                    break
                largest = max(largest, lo_quotient)
                a, b, c, d = c, d, a - lo_quotient*c, b - lo_quotient*d
                lo_n, lo_d = lo_d, lo_remainder
                hi_n, hi_d = hi_d, hi_remainder
            if a != 1 or b != 0 or c != 0 or d != 1:
                numerator, denominator = a*numerator + b*denominator, c*numerator + d*denominator
                continue
        quotient, remainder = divmod(numerator, denominator)
        largest = max(largest, quotient)
        numerator, denominator = denominator, remainder
    return largest


def largest_partial_quotient_flint(numerator, denominator, library_path):
    """Get exact quotients by half-GCD using a specified 64-bit FLINT library."""
    import ctypes as ct
    import os

    path = Path(library_path).resolve(strict=True)
    if os.name == "nt":
        with os.add_dll_directory(path.parent):
            library = ct.CDLL(str(path))
    else:
        library = ct.CDLL(str(path))
    word = ct.c_ssize_t
    assert ct.sizeof(word) == 8
    pointer = ct.POINTER(word)

    def bind(name, result, *arguments):
        function = getattr(library, name)
        function.restype = result
        function.argtypes = arguments
        return function

    init = bind("fmpq_init", None, pointer)
    clear = bind("fmpq_clear", None, pointer)
    read = bind("fmpq_set_str", ct.c_int, pointer, ct.c_char_p, ct.c_int)
    canonicalise = bind("fmpq_canonicalise", None, pointer)
    term_bound = bind("fmpq_cfrac_bound", word, pointer)
    continued_fraction = bind("fmpq_get_cfrac", word, pointer, pointer, pointer, word)
    is_zero = bind("fmpq_is_zero", ct.c_int, pointer)
    reconstruct = bind("fmpq_set_cfrac", None, pointer, pointer, word)
    equal = bind("fmpq_equal", ct.c_int, pointer, pointer)
    allocate = bind("_fmpz_vec_init", pointer, word)
    release = bind("_fmpz_vec_clear", None, pointer, word)
    max_absolute = bind("_fmpz_vec_height", None, pointer, pointer, word)
    compare_to_int = bind("fmpz_cmp_si", ct.c_int, pointer, word)
    to_int = bind("fmpz_get_si", word, pointer)
    clear_int = bind("fmpz_clear", None, pointer)

    # A FLINT fmpq contains two fmpz words; fmpz zero is represented by 0.
    ratio, remainder, check = ((word * 2)() for _ in range(3))
    for value in (ratio, remainder, check):
        init(value)
    largest = (word * 1)()
    try:
        status = read(ratio, f"{numerator:x}/{denominator:x}".encode("ascii"), 16)
        assert status == 0
        canonicalise(ratio)
        bound = term_bound(ratio)
        terms = allocate(bound)
        try:
            count = continued_fraction(terms, remainder, ratio, bound)
            assert is_zero(remainder) and 0 < count <= bound
            reconstruct(check, terms, count)
            assert equal(check, ratio)
            max_absolute(largest, terms, count)
            assert compare_to_int(largest, 1 << 62) < 0
            return to_int(largest)
        finally:
            release(terms, bound)
    finally:
        clear_int(largest)
        for value in (ratio, remainder, check):
            clear(value)


def check_ratio(ratio, max_center, use_flint, cfrac_library=None):
    a, b = ratio
    # This scale makes the dyadic error smaller than 1/(G*q)^2 for
    # q <= (max_center^2 - 4)/G, where G is the common divisor bound.
    precision = 4*max_center.bit_length()
    scale = 1 << precision
    if use_flint:
        from flint import fmpz

        numerator = int(((fmpz(b*b) << (precision*LENGTH)) // (a*a)).root(LENGTH))
    else:
        numerator = scaled_root(LENGTH, a*a, b*b, scale)

    # For a power-of-two denominator, the numerator's low bit gives the gcd.
    common = min(scale, numerator & -numerator)
    if scale // common <= (max_center**2 - 4) // COMMON_DIVISOR:
        raise AssertionError(f"Dyadic denominator is too small at ratio {b}/{a}")
    if cfrac_library is None:
        largest = largest_partial_quotient(numerator, scale)
    else:
        largest = largest_partial_quotient_flint(numerator, scale, cfrac_library)
    # Every earlier convergent has error greater than 1/((largest+2)*q^2).
    if (largest + 2)*(ERROR_NUMERATOR + 1) > COMMON_DIVISOR**2:
        raise AssertionError(f"Unresolved partial quotient {largest} at ratio {b}/{a}")
    return ratio, largest


def main():
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("--exponent", type=int, default=65536)
    parser.add_argument("--workers", type=int, default=1)
    parser.add_argument("--flint", action="store_true", help="use python-flint for integer roots")
    parser.add_argument("--flint-cfrac-library", type=Path, metavar="FILE",
                        help="use the specified 64-bit FLINT library for continued fractions")
    args = parser.parse_args()
    if args.exponent < 16 or args.workers < 1:
        parser.error("require exponent >= 16 and workers >= 1")

    link_bound = all_edges_threshold(LENGTH, LINK_CUTOFF, 1, args.workers)
    witness = find_collision(LENGTH, link_bound, args.workers)
    if witness is not None:
        raise AssertionError(f"Collision (earlier start, later start, LCM): {witness}")
    print(f"Replayed the 49-link certificate through n < 2^{link_bound.bit_length()}.", flush=True)

    max_center = (1 << args.exponent) + 4
    ratios = defect_ratios([defect(start, LENGTH) for start in range(60)])
    if args.workers == 1:
        results = [check_ratio(ratio, max_center, args.flint, args.flint_cfrac_library)
                   for ratio in ratios]
    else:
        with ProcessPoolExecutor(max_workers=args.workers) as pool:
            results = list(pool.map(check_ratio, ratios, repeat(max_center), repeat(args.flint),
                                    repeat(args.flint_cfrac_library)))
    ratio, largest = max(results, key=lambda result: result[1])
    print(f"Largest partial quotient across {len(results)} dyadics: {largest} at ratio {ratio[1]}/{ratio[0]}.")
    print(f"No length-seven collision through n = 2^{args.exponent}, with unrestricted m.")


if __name__ == "__main__":
    main()
