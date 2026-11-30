# Erdős Problem #677 · Equal least common multiples

Can two disjoint blocks of consecutive positive integers of the same length share a least common multiple? The general question remains open. [Erdős Problems #677](https://www.erdosproblems.com/677)

The [prior-work survey](RESEARCH.md#prior-work-and-open-cases) maps the published results, public agent attempts, and the remaining cases against this repository's proofs and searches.

Open the [local progress dashboard](research-progress.html) for the queue and attempt history. The [agent workflow](RESEARCH-QUEUE.md) describes how to propose, claim, and record work.

The [length-five proof](RESEARCH.md#length-five) rules out equal LCMs for all disjoint blocks of five. It covers all seven possible block-product ratios.

The [length-six proof](RESEARCH.md#length-six) rules out equal LCMs for all disjoint blocks of six. From this folder, run `magma verify_677_small_length_curves.m` and `python verify_677_length_six.py` to reproduce its certificates and exhaustive search.

The [length-seven certificate](RESEARCH.md#exact-exclusion-through-a-larger-bound-at-length-seven) rules out all 22 product ratios for earlier starts through $2^{134217728}$, with the later start unrestricted. The verifier accepts `--exponent 33554432 --workers 6 --flint --flint-cfrac-library FILE`, where `FILE` is the path to a 64-bit FLINT shared library. Larger starts remain open. For each product ratio, an effective irrationality exponent below $14/5$ for $(b/a)^{2/7}$ would give a cutoff. The [status of length seven](RESEARCH.md#status-of-length-seven) also describes the arithmetic inputs needed for the Abelian logarithm method.

The [Lean reductions](lean/README.md) state both cases as explicit equations for the Left to Solve proof tree, in separate folders for length five and length six. Lean checks each reduction step but not the curve arithmetic behind the hypotheses.

At lengths five, seven, eight, nine and ten, any collision would need a [prime-power link at every pair of positions](RESEARCH.md#every-pair-of-entries-needs-a-prime-power-link). At length ten, this requires at least 100 distinct prime bases whose maximal powers exceed 100. Run `python verify_677_all_edges.py --length 10 --cutoff 100 --decay 1 --workers 12` to reproduce the length-ten certificate.

At length five and product ratio $4/3$, the [local descent](RESEARCH.md#local-descent-and-the-doubling-coset) puts every candidate collision on a single doubling coset of an elliptic curve of [rank four](RESEARCH.md#exact-rank-of-the-surviving-cover). Run `gp -q verify_677_cover_local_descent.gp verify_677_cover_rank.gp` with PARI/GP 2.17.4 or later to replay the calculation.

The [dyadic Chabauty proof](RESEARCH.md#exclusion-of-product-ratio-43-at-length-five) rules out this ratio for disjoint blocks. It covers both residue disks that can arise from a collision.

The [genus-two rank certificate](RESEARCH.md#exact-ranks-for-the-six-s6-sextics) determines the ranks for all six $S_6$ sextics. The [local modulo-four proof](RESEARCH.md#exclusion-of-product-ratio-3-at-length-five) rules out ratio $3$ by combining restrictions at 2 and 3.

The [ratio-two proof](RESEARCH.md#exclusion-of-product-ratio-2-for-disjoint-blocks-at-length-five) leaves only centers $(7,8)$, an overlap with common LCM $2520$.

The [ratio-four proof](RESEARCH.md#exclusion-of-product-ratio-4-at-length-five) rules out product ratio $4$ even for overlapping length-five blocks. It combines a genus-two logarithm bound, lattice reduction and exact centered search.

The [ratio-twelve proof](RESEARCH.md#exclusion-of-product-ratio-12-for-equal-lcms-at-length-five) reduces the product equation to the overlap with centers $(5,8)$. Its two block LCMs differ.

The [ratio-three-halves proof](RESEARCH.md#exclusion-of-product-ratio-32-for-disjoint-blocks-at-length-five) leaves only centers $(12,13)$, an overlap with common LCM $60060$. The [ratio-six proof](RESEARCH.md#exclusion-of-product-ratio-6-for-disjoint-blocks-at-length-five) leaves only the overlaps with centers $(3,4)$ and $(5,7)$.

The [perfect-power argument](RESEARCH.md#product-ratios-that-are-perfect-powers) rules out ratio $8$ at length nine, four ratios at length ten, and all other eligible perfect-power cases through length thirty. Run `python verify_677_power_ratios.py` to reproduce these exclusions.

Run `python search_677_centered.py` from this folder with Python 3.9 or later. See the [research notes](RESEARCH.md) for proofs, search bounds, and extended runs.
