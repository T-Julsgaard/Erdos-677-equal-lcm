# Erdős’s two-colour divisor-sum minimum

Colour the proper divisors of a positive integer $n$ red or blue. What is the smallest $n$ for which every colouring has distinct divisors of one colour summing to $n$? Erdős called this minimum $n_2$ and asked for its value in 1995. A proper divisor is positive and smaller than $n$, so 1 is included for $n>1$. [Erdős, *Some of my favourite problems in number theory, combinatorics, and geometry*, Part I, item 8](https://doi.org/10.11606/resimeusp.v2i2.74798) · [Erdős Problems #45](https://www.erdosproblems.com/45)

**$n_2 = 332{,}640$.** Every smaller positive integer has a colouring with no monochromatic sum. At 332,640, every colouring has one, even when divisor 1 is left out. The same minimum therefore holds in the catalogue's reciprocal formulation.

The [paper](paper/paper.pdf) gives the proof. Its LaTeX source is in `paper/`.

## Python verification

Run `python verify_minimum.py` with Python 3.9 or later. It uses only the standard library.

- **Smaller integers.** It constructs an avoiding colouring for each of the 332,639 smaller integers.
- **The upper bound.** It replays the decision tree in [`332640-proof.tree.gz`](332640-proof.tree.gz), which has 203,516 decisions and 203,517 contradiction leaves.

## Lean proof

The `lean/` folder proves the result in Lean 4 with only the core library. The main theorem is in `lean/Erdos45/Main.lean`.

```lean
theorem erdos45_minimum :
    Forces 332640 1 ∧ ∀ n, 0 < n → n < 332640 → ¬ Forces n 1
```

`Forces n m` says that every red-blue colouring of the proper divisors at least $m$ has distinct divisors of one colour summing to $n$. `erdos45_minimum_without_one` proves the same minimum with divisor 1 omitted.

- **Upper bound.** `Upper.lean` replays the same decision tree and proves the replay sound.
- **Lower bound.** `Lower.lean` proves once that no distinct reciprocals of 22 fixed denominators sum to 1. It then checks every smaller integer.

The kernel checks every proof step. The two exhaustive runs use `native_decide`, so they also trust Lean's compiler. Each adds one axiom, stating that the compiled evaluation returned `true`. The main theorems use only these two and the standard `propext`, `Classical.choice` and `Quot.sound`.

From the `lean/` folder, build and list the axioms:

```sh
lake build
lake env lean CheckAxioms.lean
```

The certificate is embedded in `lean/Erdos45/Certificate.lean`. `node gen_certificate.mjs` regenerates it from the gzip file.
