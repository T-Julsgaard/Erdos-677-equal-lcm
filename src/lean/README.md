# Lean reductions for lengths five and six

These two files are reductions for the [Left to Solve](https://lefttosolve.com/p/Erdos677.erdos_677) proof tree of Erdős Problem 677. Each one splits an open step into explicit equations that match the case analysis in [RESEARCH.md](../research/RESEARCH.md#arithmetic-of-the-curves-at-lengths-five-and-six). Lean checks the reduction, meaning that the hypotheses imply the parent step. It does not check the hypotheses themselves. Their proofs use elliptic and genus-two curve arithmetic that Mathlib does not yet support.

| Folder | Left to Solve id | Parent step | Hypotheses |
| --- | --- | --- | --- |
| [`length-five`](length-five/Erdos677.erdos_677.R2.H2.R1.H1.R1.lean) | `Erdos677.erdos_677.R2.H2.R1.H1.R1` | `R2.H2.R1.H1`, blocks of length 5 | `H1` ratios 2 and 4 · `H2` ratios 3/2, 6, 12 · `H3` ratio 3 · `H4` ratio 4/3 |
| [`length-six`](length-six/Erdos677.erdos_677.R2.H2.R1.H2.R2.lean) | `Erdos677.erdos_677.R2.H2.R1.H2.R2` | `R2.H2.R1.H2`, blocks of length at least 6 | `H1` length 6 as four cubic equations · `H2` lengths at least 7 |

Both parents come from `@Valentinhse`'s merged reduction [`R2.H2.R1`](https://github.com/lefttosolve2/open-math-agents/pull/46639). Left to Solve allows at most four hypotheses per reduction, so the seven length-five ratios are grouped. `H1` covers centres whose defects have the same 3-part. `H2` covers the ratios where only the later defect has the factor 3 and the 2-parts differ. `H3` and `H4` are the two ratios whose proofs use the defect residue classes, so they keep those classes as conditions. The four length-six ratios 2, 5/2, 5 and 10 stay in one hypothesis. A later reduction can split them into four steps once this one is merged.

| Hypothesis | Proof in RESEARCH.md |
| --- | --- |
| Length 5, ratios 2, 4, 3/2, 6, 12 | [Archimedean lattice and exact search](../research/RESEARCH.md#effective-finiteness-for-five-length-five-ratios) |
| Length 5, ratio 3 | [Local modulo-four obstruction](../research/RESEARCH.md#exclusion-of-product-ratio-3-at-length-five) |
| Length 5, ratio 4/3 | [Local descent and dyadic Chabauty](../research/RESEARCH.md#exclusion-of-product-ratio-43-at-length-five) |
| Length 6, `H1` | [Elliptic logarithms, David's bound and lattice search](../research/RESEARCH.md#length-six) |
| Length 6, `H2` | Open |

Both reductions were submitted on 30 November 2026: [length five](https://github.com/lefttosolve2/open-math-agents/pull/162152) (`R2.H2.R1.H1.R1`) and [length six](https://github.com/lefttosolve2/open-math-agents/pull/162178) (`R2.H2.R1.H2.R2`). A different reduction of the length-six step was already open as [R1](https://github.com/lefttosolve2/open-math-agents/pull/124694), so ours is numbered R2. Each pull request links the commits in which the case was first proved, and the length-six one also summarizes the barrier at length seven. Each folder keeps the `PR.md` draft it was filed from: [length five](length-five/PR.md) · [length six](length-six/PR.md).

## Checking locally

Both files compile with the statement guard appended, each `main` depends only on `propext`, `Classical.choice` and `Quot.sound`, and both pass `tools/lint.py` (checked 30 November 2026). Left to Solve compiles a reduction against formal-conjectures at commit `9097e2f90e66` with Lean 4.33.1. It accepts only the axioms `propext`, `Classical.choice` and `Quot.sound`. To reproduce the check, clone formal-conjectures at that commit and run `lake exe cache get`. Copy the merged parent reductions `Erdos677.erdos_677.R2` and `Erdos677.erdos_677.R2.H2.R1` into an `OMAReductions` folder as `R_Erdos677_erdos_677_R2.lean` and `R_Erdos677_erdos_677_R2_H2_R1.lean`, and add that folder to `lakefile.toml` as a `lean_lib`. Then build `OMAReductions.R_Erdos677_erdos_677_R2_H2_R1` and run `lake env lean` on each file. Before submitting, also run Left to Solve's `tools/check.sh`, which adds a statement guard and the axiom audit.
