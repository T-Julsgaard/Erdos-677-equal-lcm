# Erdos677-equal-lcm

This repository contains a [paper](src/paper/julsgaard-erdos677.pdf) and exact
verification for the theorem that two disjoint blocks of five, or of six,
consecutive integers never have the same least common multiple.

The paper addresses [Erdős Problem #677](https://www.erdosproblems.com/677),
which asks whether two disjoint blocks of k consecutive integers can share a
least common multiple, posed in P. Erdős, *Some unconventional problems in
number theory* (Mathematics Magazine, 1979). For this question Danesh and
Bianchetti, [Prime-power transport and a three-site
reduction](https://doi.org/10.14445/22315373/IJMTT-V72I9P101) (International
Journal of Mathematics Trends and Technology, 2026), settled lengths three and
four and adjacent blocks, and reduced lengths five and six to curves of genus
two and elliptic curves. The paper determines the integral points on these
curves, which answers the question for every length up to six. At length seven
it excludes every earlier start up to 2^134217728, reduces each of the 22
possible ratios to an effective irrationality measure with exponent below 14/5,
and records why the methods for lengths five and six do not yet apply. Length
seven and all longer lengths remain open.

The repository contains two directories: `src/paper/` is the paper and its
LaTeX source, while `src/verification/` holds the data and the exact checks
the paper relies on.

To run the checks with Python 3.9 or later and python-flint 0.9.0, PARI/GP
2.17.4 or later, Magma 2.29 and Node.js:

```
cd src/verification
magma curve_models/verify_677_small_length_curves.m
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
magma ratio_four_thirds/verify_677_cover_class_group.m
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
python -B length_seven_curves/verify_677_length_seven_rank_six.py
python -B length_seven_curves/verify_677_length_seven_prym_rank.py
python -B length_seven_curves/verify_677_length_seven_ratio_five_rank.py
python -B length_seven_curves/verify_677_length_seven_generalized_rank.py
python -B length_seven_curves/verify_677_length_seven_ratio_five_prym.py
python -B length_seven_curves/verify_677_length_seven_torsion.py
python -B length_seven_curves/verify_677_length_seven_cusp_units.py
python -B length_seven_curves/verify_677_length_seven_halving.py
python -B length_seven_curves/verify_677_length_seven_ratio_five_division.py
python -B length_seven_curves/verify_677_length_seven_elliptic_families.py
```

The code is under the [MIT License](LICENSE) and the paper and data under
[CC BY 4.0](https://creativecommons.org/licenses/by/4.0/).
