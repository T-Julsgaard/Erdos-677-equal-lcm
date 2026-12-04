# Erdős Problem #677 · Equal least common multiples

Can two disjoint blocks of k consecutive integers have the same least common multiple? This repository proves that they cannot for k = 5 and k = 6, which together with earlier work answers the question for every length up to six. It also documents the barrier at length seven, which we could not break. [Erdős Problems #677](https://www.erdosproblems.com/677)

The question was posed in P. Erdős, *Some unconventional problems in number theory* (Mathematics Magazine, 1979). Danesh and Bianchetti, [Prime-power transport and a three-site reduction](https://doi.org/10.14445/22315373/IJMTT-V72I9P101) (International Journal of Mathematics Trends and Technology, 2026), settled lengths three and four and adjacent blocks. They also reduced length five to seven curves of genus two and length six to four elliptic curves. This repository determines the integral points on those curves.

## Results

- **Length six.** Proved. The four elliptic curves are handled by the elliptic logarithm method, David's lower bound and lattice reduction, which bound the earlier start below 3·10^510. An exact search covers that range.
- **Length five.** Proved. There are seven possible product ratios:
  - ratio 3 is excluded by a local obstruction modulo four;
  - ratio 4/3 by elliptic Chabauty at 2 on a rank-four cover;
  - ratios 2, 3/2, 4, 6 and 12 by Vogler's bound for linear forms in abelian logarithms, lattice reduction and an exact search.
- **Length seven.** Open. No collision exists with earlier start up to 2^134217728. Each of the 22 ratios reduces to an effective irrationality measure for (b/a)^(2/7) with exponent below 14/5, and no rational function on the curve does better. The paper's section "The barrier at length seven" explains, method by method, why the arguments for lengths five and six stop there and which inputs would finish the case.

The [paper](src/paper/julsgaard-erdos677.pdf) ([LaTeX source](src/paper/julsgaard-erdos677.tex)) contains the full proofs. It has not yet been peer reviewed.

## Timeline

These are the commits in which each result first appeared. The dates are git commit times (CET); GitHub's activity log for this repository records when each commit was pushed. The repository was called `Erdos-677-equal-lcm` until 30 November 2026, and links under that name redirect here. Software Heritage archived the full history under the former name, including every commit below, on 30 November 2026 at 19:08 UTC, as snapshot [`swh:1:snp:66ead9b4b9d32448fdf47d0986ff7ea415ff2da5`](https://archive.softwareheritage.org/swh:1:snp:66ead9b4b9d32448fdf47d0986ff7ea415ff2da5;origin=https://github.com/T-Julsgaard/Erdos-677-equal-lcm). Each commit can also be looked up there by its hash, for example `swh:1:rev:6af786b19d1deaa5d3b270e7dac40bb32e047e3c` for the length-six proof.

| Result | Commit | Date |
| --- | --- | --- |
| Length six proved | [`6af786b`](https://github.com/T-Julsgaard/Erdos677/commit/6af786b19d1deaa5d3b270e7dac40bb32e047e3c) | 27 Nov 2026, 22:12 |
| Length five, ratio 4/3 excluded | [`59dc741`](https://github.com/T-Julsgaard/Erdos677/commit/59dc7415f7ecc7495b08d09d399779b525332be7) | 28 Nov 2026, 16:15 |
| Length five, ratio 3 excluded | [`79c2141`](https://github.com/T-Julsgaard/Erdos677/commit/79c21411fa0747e204b70420f9484e6a471f450e) | 28 Nov 2026, 17:23 |
| Length five, ratio 4 excluded | [`69032fa`](https://github.com/T-Julsgaard/Erdos677/commit/69032fa3bd46fac65d7de2ac43fbbc3c1f5dd7f9) | 29 Nov 2026, 20:35 |
| Length five, ratio 12 excluded | [`e591251`](https://github.com/T-Julsgaard/Erdos677/commit/e59125190d7829ad9d116fda984245e90445b695) | 29 Nov 2026, 20:58 |
| Length five, ratio 3/2 excluded | [`f52ae1d`](https://github.com/T-Julsgaard/Erdos677/commit/f52ae1d323e59922008032bc81bbf158dc126058) | 29 Nov 2026, 21:12 |
| Length five, ratio 6 excluded | [`6ca5738`](https://github.com/T-Julsgaard/Erdos677/commit/6ca5738145f81b2ec8d6b58adb4c1e75d52f02a9) | 29 Nov 2026, 21:24 |
| Length five complete (ratio 2) | [`fdebb20`](https://github.com/T-Julsgaard/Erdos677/commit/fdebb202615a90368aa8526f85cef346e65cda7b) | 29 Nov 2026, 21:34 |
| Paper on lengths five and six | [`2426d16`](https://github.com/T-Julsgaard/Erdos677/commit/2426d16538ed15a28fdb47ec316c0b628d54693c) | 30 Nov 2026, 01:10 |

The repository began as a combined repository for several Erdős problems, so its earliest commits concern Problem #45. That work now lives in its own repository. The history has been kept unchanged so that the commits above remain verifiable.

## Layout

| Folder | Contents |
| --- | --- |
| [`src/paper`](src/paper) | The paper, its LaTeX source and style file. |
| [`src/verification`](src/verification) | Exact checks for every computational claim in the paper, one folder per claim. The shared search modules and PARI/GP helpers sit at the top of the folder. |
| [`src/verification/supplementary`](src/verification/supplementary) | Further certificates cited in the research notes but not needed for the paper. |
| [`src/lean`](src/lean) | Lean reductions of lengths five and six for the [Left to Solve](https://lefttosolve.com/p/Erdos677.erdos_677) proof tree. |
| [`src/research`](src/research) | Research notes ([RESEARCH.md](src/research/RESEARCH.md)), the research queue and dashboard, and handoff notes between agents. |

## Verification

Run the checks from `src/verification` with Python 3.9 or later and python-flint 0.9.0, PARI/GP 2.17.4 or later and Node.js. The paper's appendix explains what each command certifies. Every GP script sets `default(recover, 0)`, so a failed check stops GP at once with exit status 1 and no later file prints its success line. The [output folder](src/verification/output) holds timed runs of the longest length-five steps.

```
cd src/verification
gp -q curve_models/verify_677_small_length_curves.gp
python -B length_six/verify_677_length_six.py
gp -q genus_two_ranks/verify_677_genus2_ranks.gp genus_two_ranks/verify_677_genus2_collision_classes.gp
gp -q genus_two_ranks/verify_677_genus2_ranks.gp genus_two_ranks/verify_677_genus2_collision_classes.gp ratio_three/verify_677_ratio_three_local.gp ratio_three/verify_677_ratio_three_dyadic.gp
gp -q genus_two_ranks/verify_677_genus2_ranks.gp genus_two_ranks/verify_677_genus2_collision_classes.gp cusp_bounds/verify_677_ratio_two_height.gp
gp -q genus_two_ranks/verify_677_genus2_ranks.gp genus_two_ranks/verify_677_genus2_collision_classes.gp cusp_bounds/verify_677_ratio_three_halves_height.gp
gp -q genus_two_ranks/verify_677_genus2_ranks.gp genus_two_ranks/verify_677_genus2_collision_classes.gp cusp_bounds/verify_677_ratio_four_local.gp cusp_bounds/verify_677_ratio_four_height.gp
gp -q genus_two_ranks/verify_677_genus2_ranks.gp genus_two_ranks/verify_677_genus2_collision_classes.gp cusp_bounds/verify_677_ratio_six_height.gp
gp -q genus_two_ranks/verify_677_genus2_ranks.gp genus_two_ranks/verify_677_genus2_collision_classes.gp cusp_bounds/verify_677_ratio_twelve_local.gp cusp_bounds/verify_677_ratio_twelve_height.gp
python -B cusp_bounds/verify_677_ratio_two_lattice.py --workers 12 --matrix-out tmp/ratio-two-lattice.gp
gp -q tmp/ratio-two-lattice.gp cusp_bounds/verify_677_ratio_two_lattice.gp
python -B cusp_bounds/verify_677_ratio_three_halves_lattice.py --workers 12 --matrix-out tmp/ratio-three_halves-lattice.gp
gp -q tmp/ratio-three_halves-lattice.gp cusp_bounds/verify_677_ratio_three_halves_lattice.gp
python -B cusp_bounds/verify_677_ratio_four_lattice.py --workers 12 --matrix-out tmp/ratio-four-lattice.gp
gp -q tmp/ratio-four-lattice.gp cusp_bounds/verify_677_ratio_four_lattice.gp
python -B cusp_bounds/verify_677_ratio_six_lattice.py --workers 12 --matrix-out tmp/ratio-six-lattice.gp
gp -q tmp/ratio-six-lattice.gp cusp_bounds/verify_677_ratio_six_lattice.gp
python -B cusp_bounds/verify_677_ratio_twelve_lattice.py --workers 12 --matrix-out tmp/ratio-twelve-lattice.gp
gp -q tmp/ratio-twelve-lattice.gp cusp_bounds/verify_677_ratio_twelve_lattice.gp
gp -q ratio_four_thirds/verify_677_cover_twist_classes.gp
gp -q ratio_four_thirds/verify_677_cover_class_group.gp
python -B ratio_four_thirds/verify_677_cover_rank_lower.py
gp -q ratio_four_thirds/verify_677_cover_local_descent.gp ratio_four_thirds/verify_677_cover_dyadic_halves.gp ratio_four_thirds/verify_677_cover_rank.gp ratio_four_thirds/verify_677_cover_chabauty.gp
python -B length_seven_search/verify_677_all_edges.py --length 7 --cutoff 100 --decay 1 --workers 4
python -B length_seven_search/verify_677_length_seven.py --exponent 134217728 --workers 4 --flint --flint-cfrac-library FILE
node length_seven_curves/verify_677_length_seven_frobenius.cjs
gp -q length_seven_curves/verify_677_length_seven_curves.gp
python -B length_seven_curves/verify_677_length_seven_covers.py
python -B length_seven_curves/verify_677_length_seven_ratio_five_trace.py
python -B length_seven_curves/verify_677_length_seven_cusp_contact.py
python -B length_seven_curves/verify_677_length_seven_arbitrary_contact.py
```

`FILE` is the path to a 64-bit FLINT shared library. The [research notes](src/research/RESEARCH.md) list the remaining length-seven verifiers and the supplementary certificates, each with its command.

## Lean

The [Lean reductions](src/lean/README.md) reduce the length-five and length-six cases to explicit curve equations for the Left to Solve proof tree. They are submitted as [length five](https://github.com/lefttosolve2/open-math-agents/pull/162152) and [length six](https://github.com/lefttosolve2/open-math-agents/pull/162178). Lean checks that these equations imply the original statements. It does not check the curve arithmetic that excludes their solutions. That arithmetic needs elliptic and genus-two machinery that Mathlib does not yet have, and the verifiers above certify it instead.

## Citation and licence

Cite the paper using [CITATION.cff](CITATION.cff). The code is released under the [MIT License](LICENSE), and the paper and data under [CC BY 4.0](https://creativecommons.org/licenses/by/4.0/).
