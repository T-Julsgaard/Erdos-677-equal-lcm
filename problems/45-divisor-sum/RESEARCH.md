# Erdős’s two-colour divisor-sum minimum

## Exact value

**$n_2 = 332{,}640$.** The lower-bound scan constructs an avoiding colouring for every smaller positive integer. At 332,640, a checked decision tree proves that every red-blue colouring contains a monochromatic sum even if divisor 1 is omitted. Colourings for smaller integers remain avoiding when restricted to the nontrivial divisors, so the same minimum holds in that formulation.

Run `python verify_minimum.py` with Python 3.9 or later to verify the full result with the standard library. The verifier checks all 332,639 smaller integers and replays the [compressed decision tree](332640-proof.tree.gz). It uses no SAT solver.

### Why the certificate proves the upper bound

The proof fixes the largest divisor, 166,320, to red by exchanging the colour names if necessary. Whenever some already-red divisors sum to $332{,}640-d$, an uncoloured divisor $d$ must be blue in any avoiding extension. The same reasoning with the colours reversed can force $d$ to be red. If both tests hold, neither colour is possible and the current branch is closed. If forcing stalls, a decision assigns one still-uncoloured divisor in both possible ways, with a subtree for each case.

The certificate is a preorder sequence of bytes. Zero denotes a contradiction leaf. A positive byte is the one-based index of the next divisor to colour, ordered from largest to smallest over the proper divisors greater than 1. The red subtree precedes the blue subtree. At each node the verifier derives the forced moves for that partial colouring using exact subset-sum bitsets. It validates every leaf and requires the tree to cover both children of each decision and consume the entire file. The tree has 203,516 decisions and 203,517 contradiction leaves.

### Why the minimum cannot be smaller

For 332,586 smaller integers, a single list of 22 reciprocal denominators gives a colour class with no target sum and leaves the other class with total below its target. The verifier checks the reciprocal list before using it. For the remaining 53 integers, it constructs individual colourings and checks that the greedy class has no subset summing to its target and the other class has total below its target.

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
