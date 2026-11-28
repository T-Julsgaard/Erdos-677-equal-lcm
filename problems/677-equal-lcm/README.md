# Erdős Problem #677 · Equal least common multiples

Can two disjoint blocks of consecutive positive integers of the same length share a least common multiple? The general question remains open. [Erdős Problems #677](https://www.erdosproblems.com/677)

The [length-six proof](RESEARCH.md#length-six) rules out equal LCMs for all disjoint blocks of six. From this folder, run `magma verify_677_small_length_curves.m` and `python verify_677_length_six.py` to reproduce its certificates and exhaustive search.

At length five, any collision would need a [prime-power link at every pair of positions](RESEARCH.md#every-pair-of-entries-needs-a-prime-power-link). Run `python verify_677_all_edges.py` to reproduce that exclusion.

At length five and product ratio $4/3$, the [local descent](RESEARCH.md#local-descent-and-the-doubling-coset) puts every candidate collision on a single doubling coset of an elliptic curve of [rank four](RESEARCH.md#exact-rank-of-the-surviving-cover). Run `gp -q verify_677_cover_local_descent.gp verify_677_cover_rank.gp` with PARI/GP 2.17.4 or later to replay the calculation.

The [dyadic halving calculation](RESEARCH.md#any-new-rational-coordinate-requires-rank-at-least-three) shows that a collision at this ratio would require rank at least three. Append `verify_677_cover_dyadic_halves.gp` to the same command to replay it.

Run `python search_677_centered.py` from this folder with Python 3.9 or later. See the [research notes](RESEARCH.md) for proofs, search bounds, and extended runs.
