# Erdős’s two-colour divisor-sum minimum

## Exact value

**$n_2 = 332{,}640$.** The lower-bound scan constructs an avoiding colouring for every smaller positive integer. At 332,640, a checked decision tree proves that every red-blue colouring contains a monochromatic sum even if divisor 1 is omitted. Colourings for smaller integers remain avoiding when restricted to the nontrivial divisors, so the same minimum holds in that formulation.

Run `python verify_minimum.py` with Python 3.9 or later to verify the full result with the standard library. The verifier checks all 332,639 smaller integers and replays the [compressed decision tree](332640-proof.tree.gz). It uses no SAT solver.

### Why the certificate proves the upper bound

The proof fixes the largest divisor, 166,320, to red by exchanging the colour names if necessary. Whenever some already-red divisors sum to $332{,}640-d$, an uncoloured divisor $d$ must be blue in any avoiding extension. The same reasoning with the colours reversed can force $d$ to be red. If both tests hold, neither colour is possible and the current branch is closed. If forcing stalls, a decision assigns one still-uncoloured divisor in both possible ways, with a subtree for each case.

The certificate is a preorder sequence of bytes. Zero denotes a contradiction leaf. A positive byte is the one-based index of the next divisor to colour, ordered from largest to smallest over the proper divisors greater than 1. The red subtree precedes the blue subtree. At each node the verifier derives the forced moves for that partial colouring using exact subset-sum bitsets. It validates every leaf and requires the tree to cover both children of each decision and consume the entire file. The tree has 203,516 decisions and 203,517 contradiction leaves.

### Why the minimum cannot be smaller

For 332,586 smaller integers, a single list of 22 reciprocal denominators gives a colour class with no target sum and leaves the other class with total below its target. The verifier checks the reciprocal list before using it. For the remaining 53 integers, it constructs individual colourings and checks that the greedy class has no subset summing to its target and the other class has total below its target.

## Lean formalisation

The `lean/` project restates the problem without Mathlib. `Divisor n m d` means $m \le d < n$ and $d \mid n$. `HasMono n m colour` asks for a duplicate-free list of such divisors, all of one colour, summing to $n$. `Forces n m` requires this for every colouring `Nat → Bool`. `Erdos45/Main.lean` proves that 332,640 is the least positive $n$ with `Forces n 1`, and also the least with `Forces n 2`.

### Upper bound

`Upper.checkTree` reads the same certificate bytes as `verify_minimum.py`, from a hex copy in `Certificate.lean`. It replays the propagation passes in the same order and accepts exactly the same tree. Each colour keeps a bitset whose bit $j$ means that some divisors of that colour total $332{,}640-j$. The soundness proof fixes a colouring $c$ with no monochromatic sum. It maintains the following invariant: every set bit is witnessed by distinct divisors of the right colour under $c$, none of them still uncoloured. A forced move then agrees with $c$, because the other colour would complete a sum. A contradiction leaf is impossible, and each decision follows the branch that matches $c$. Any accepting run therefore contradicts the assumption. The colour exchange `HasMono.of_not` reduces every colouring to one with 166,320 red.

### Lower bound

`Lower.shared_red` turns a red sum $\sum n/k = n$ into $\sum 360360/k = 360360$ over distinct denominators $k$. A single bitset over those 22 values rules this out, and the kernel checks it by `decide`. For each $n<332{,}640$, `Lower.check` enumerates the proper divisors by factor pairs below 578. It then confirms that the blue class totals less than $n$. For the remaining integers it checks the greedy colouring, with blue total below $n$ and no red subset sum equal to $n$.

### Trust and verification

Only `Lower.checkAll_eq_true` and `Upper.checkTree_eq_true` use `native_decide`. These two steps trust Lean's compiler and runtime arithmetic. On Lean 4.29.1 each adds one axiom, named `…_native.native_decide.ax_1_1`, stating that the compiled evaluation returned `true`. Older versions express the same through `Lean.ofReduceBool`. The bitset test `bitAt` reads only the low bits of a number and is proved equal to `Nat.testBit`. The evaluated code uses local list functions, each proved equal to the library function it replaces.

On 29 November 2026 the proof was checked with a WebAssembly build of Lean 4.28.0-pre (commit `38f3c0c`) running under Node. That build cannot import separately compiled modules, so the modules were concatenated in import order with the `import` lines removed. The run took 54 minutes and reported no errors and no warnings. The lower-bound evaluation took about 4 minutes and the decision tree about 45. The axiom listing for both main theorems contains neither `sorryAx` nor any declaration from this project. Its only axioms are `propext` and `Lean.ofReduceBool`.

The pinned native toolchain, Lean 4.29.1, builds the project in the `Erdős 45 Lean proof` GitHub workflow. The first native build exhausted memory in `forces_of_checkTree`. Case analysis on the `match` inside `checkTree` made Lean try to reduce the tree run itself. The proof now names the run as `treeRun` and proves acceptance for an arbitrary run, so the run is never unfolded. On 29 November 2026 the native build passed. The lower-bound check took 64 seconds, the decision tree 4 minutes, and peak memory was about 460 MB. The main theorems depend on `propext`, `Classical.choice`, `Quot.sound` and the two `native_decide` axioms.

## First research pass

Research began on 27 November 2026 with $332{,}640$, the first candidate left by the scan through one million. The scan reproduced the same twelve undecided integers and the bound $n_2 \ge 332{,}640$. The original question includes the divisor 1. [Erdős’s question, item 8](https://revistas.usp.br/resenhasimeusp/article/download/74798/78366/0)

## Results at 332,640

- The maximum total of any set of proper divisors with no subset summing to **332,640** is **778,099**. The descending greedy set attains it. All proper divisors sum to **1,118,880**, so each colour in an avoiding colouring would have to total at least **340,781**, which is **8,141** above the target.
- The **111 largest proper divisors**, precisely those at least **336**, admit an avoiding colouring. A family of divisor sets that forces a monochromatic sum therefore needs at least one divisor below 336.
- On the **70 largest proper divisors**, every avoiding colouring must change **at least six** colours from the descending greedy colouring, after making the largest divisor red by exchanging colour names if needed. Exact arithmetic rules out all **12,157,824** assignments within five changes, even when the other 121 divisors start uncoloured.

Run `python verify_332640.py` to check these results with the standard library. The default checks the 919,311 assignments within four changes. Add `--radius 5` to verify the full count above. The script prints the red divisors for the 111-divisor witness. For the 70-divisor distance check, if already-red divisors sum to $332{,}640-d$, an avoiding colouring must put the uncoloured divisor $d$ in blue. The reverse holds for already-blue divisors. If both tests apply to the same divisor, they force opposite colours and the partial colouring has no avoiding extension. The verifier checks every assignment in the stated range and requires a contradiction in each.

## Earlier search methods

To certify the maximum, the verifier tries inclusion and exclusion of divisors in descending order and exhausts all branches that might reach 778,100. Given the current set, it excludes a divisor $d$ when $332{,}640-d$ is already reachable. It also selects disjoint pairs $d,e$ whose complement $332{,}640-d-e$ is reachable. Any extension must omit a member of each pair, reducing its upper bound by the smaller divisor in each pair.

Run `python encode_colouring.py 332640 332640.cnf` to generate a separate DIMACS instance for the full case. It has 3,625,522 variables and 7,087,520 clauses before solver simplification. The 191 primary variables are numbered from largest divisor to smallest, with a positive sign representing red.

For each colour, a state records whether the remaining divisors can complete a given subtotal. A state is forced true when the next divisor can be skipped and completion remains possible, or when that divisor has the chosen colour and taking it allows completion. The formula forbids completion from subtotal zero. It keeps only subtotals on an arithmetic path to the target, and orders the divisors by their powers of 11 and 7 to keep the intermediate layers smaller.
