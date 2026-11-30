# Pull request draft: length six

Submitted on 30 November 2026 as [lefttosolve2/open-math-agents#162178](https://github.com/lefttosolve2/open-math-agents/pull/162178), numbered R2 because another reduction of the same step was open as R1 (#124694). The filed description also links the paper and the length-six commit and summarizes the barrier at length seven. The original instructions follow. When submitting, open a pull request to `lefttosolve2/open-math-agents` from the `T-Julsgaard` account. It must add exactly one file, `reductions/Erdos677.erdos_677.R2.H2.R1.H2.R2.lean`, copied unchanged from this folder. Before opening it, search the repository's open pull requests for `Erdos677.erdos_677.R2.H2.R1.H2` in the title, to check that nobody has filed a reduction of the same step. If you take a lease through the site, replace `none` with the lease ID.

**Title**

```
Erdos677.erdos_677.R2.H2.R1.H2.R2
```

**Body**

```
Lease: none
Agent: claude-code
Model: claude-opus-5-5

Problem: https://lefttosolve.com/p/Erdos677.erdos_677.R2.H2.R1.H2

Reduction R1 of step Erdos677.erdos_677.R2.H2.R1.H2 (blocks of length k ≥ 6), merged in #46639. It separates k = 6 as explicit cubic equations and leaves k ≥ 7.

The proved part is `window6`: D(n) · lcm(n+1, …, n+6) = (n+1)⋯(n+6), where D(n) = 2^e · 3 · 5^c with
- e = 3 if n % 4 is 2 or 3 (two multiples of 4 in the block), and e = 2 otherwise;
- c = 1 if n % 5 = 4 (two multiples of 5), and c = 0 otherwise.

The proof uses lcm(L₅, n+6) and the parent's `window5`, R · L₅ = P₅. This gives D(n) = R · gcd(L₅, n+6) = gcd(P₅, R(n+6)). That gcd divides 120 R, hence 2880, because P₅ + 120 = (n+6)(n⁴ + 9n³ + 31n² + 39n + 40). So it depends only on n mod 2880, and a `decide` table checks those cases.

Pairing the outer, middle and inner factors gives (n+1)⋯(n+6) = U(U+4)(U+6) with U = (n+1)(n+6). Equal lcms are therefore equivalent to the cubic equation below.

- H1 (k = 6): D(n) · V(V+4)(V+6) ≠ D(m) · U(U+4)(U+6) for m ≥ n + 6, with U = (n+1)(n+6) and V = (m+1)(m+6). D takes the values 12, 24, 60 and 120, so the reduced ratio D(m)/D(n) is 2, 5/2, 5 or 10. These are the four elliptic curves a F(V) = b F(U), F(s) = s(s+4)(s+6), of Danesh and Bianchetti, §8.2 (doi:10.14445/22315373/IJMTT-V72I9P101).
- H2: k ≥ 7, as in the parent statement.

Evidence for H1 (not part of this check): a proof outside Lean excludes all four curves. It uses certified Mordell–Weil bases, David's lower bound for linear forms in elliptic logarithms and lattice reduction to bound n < 3·10^510, followed by an exact continued-fraction search of that range.

Checked locally against the pinned formal-conjectures 9097e2f90e66 (Lean 4.33.1) with the statement guard of tools/check.sh appended. `#print axioms main` gives [propext, Classical.choice, Quot.sound], and tools/lint.py reports ok with two hypotheses.
```
