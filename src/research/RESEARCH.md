# Erdős Problem #677 · Equal least common multiples

Let $M_k(n)=\operatorname{lcm}(n+1,\ldots,n+k)$ for $n\ge 0$ and $k\ge 1$. The question is whether $M_k(n)=M_k(m)$ is possible for $m\ge n+k$. Lengths one and two have strictly increasing LCMs. Danesh and Bianchetti rule out adjacent blocks and lengths three and four. They reduce length five to seven genus-two curves, with a bounded rational-point search, and exclude configurations with at most two active sites at lengths five and six. The proofs below rule out all disjoint collisions at lengths five and six. The general question remains open. [Erdős’s 1979 article, item 2](https://www.renyi.hu/~p_erdos/1979-22.pdf) · [Erdős Problems #677](https://www.erdosproblems.com/677) · [Danesh and Bianchetti, §§5–6 and 9](https://ijmttjournal.org/archive/IJMTT-V72I9P101)

## Prior work and open cases

Survey checked 2 December 2026. We use $d=m-n$, $P_k(n)=\prod_{i=1}^k(n+i)$, and $D_k(n)=P_k(n)/M_k(n)$. The target has $n\ge0$, $k\ge1$, and $d\ge k$, including adjacent blocks. In a collision, the reduced ratio $b/a=P_k(m)/P_k(n)=D_k(m)/D_k(n)$ exceeds 1. Keep the defect residues, disjointness, and the final LCM test when translating back from a product equation. The complete equal-length conjecture remains open in the public sources checked. [Erdős Problems #677](https://www.erdosproblems.com/677) · [Lean statement](https://github.com/google-deepmind/formal-conjectures/blob/main/FormalConjectures/ErdosProblems/677.lean)

| Case | Baseline and remaining work |
| --- | --- |
| $k=1,2$ | Strictly increasing LCMs. The formulas are $n+1$ and $(n+1)(n+2)$. Both are formalized. [Left to Solve R2](https://github.com/lefttosolve2/open-math-agents/pull/36580) |
| All $k$, $d=k$ | Danesh–Bianchetti Theorem 19 excludes the adjacent case. Sylvester–Schur handles the large starts, with their prime-free bound covering the rest. [Paper, §6.1](https://ijmttjournal.org/public/assets/volume-72/issue-9/IJMTT-V72I9P101.pdf#page=22) |
| $k=3$ | Danesh–Bianchetti Theorem 20 certifies four Thue equations with PARI/GP. The only repeated LCM for increasing starts is $M_3(2)=M_3(3)=60$, an overlap. A separate Lean proof route is recorded below. [Paper, §6.2](https://ijmttjournal.org/public/assets/volume-72/issue-9/IJMTT-V72I9P101.pdf#page=22) |
| $k=4$ | The defect forces $P_4(m)=3P_4(n)$. Ponnudurai classified the positive solutions of the quartic product equation, yielding starts $(1,2)$ and $(4,6)$. The first is an LCM overlap. At $(4,6)$ the required defect residues fail. Left to Solve also has a Lean proof for disjoint blocks. [Ponnudurai (1975)](https://doi.org/10.1112/jlms/s2-10.2.232) · [Danesh–Bianchetti, Theorem 21](https://ijmttjournal.org/public/assets/volume-72/issue-9/IJMTT-V72I9P101.pdf#page=23) · [Left to Solve R2](https://github.com/lefttosolve2/open-math-agents/pull/36580) |
| $k=5$ | The published reduction gives seven genus-two curves and an exact exclusion of the at-most-two-active-site regime. Its rational-point search reaches naive height $100{,}000$ and finds four carry-compatible pairs, all overlapping. The proofs below exclude all seven ratios for disjoint blocks. k4its1t posted an unrefereed length-five proof on 28 November 2026 at 05:21 UTC, before this repository was public (28 November, 21:24 UTC) and before our proof was complete (29 November, 20:57 UTC). [Paper, §6.4 and Table 4](https://ijmttjournal.org/public/assets/volume-72/issue-9/IJMTT-V72I9P101.pdf#page=23) · [k4its1t](#forum-and-public-agent-work) · [Our length-five work](#length-five) |
| $k=6$ | Danesh–Bianchetti and Erdős Problem a Day both reached the four elliptic curves for ratios $2,5/2,5,10$. MaxwellLaw posted a proof of the disjoint case on 24–25 October 2026, a month before this repository was public, with the same method and an enumeration of Mordell–Weil coefficients at the end. Our repository closes the disjoint case with certified elliptic-logarithm and lattice bounds followed by exact search. [Paper, §8.2](https://ijmttjournal.org/public/assets/volume-72/issue-9/IJMTT-V72I9P101.pdf#page=30) · [Public attempt](https://www.erdosproblemaday.com/day/677-lcm-bridge) · [MaxwellLaw](#forum-and-public-agent-work) · [Our length-six proof](#length-six) |
| $k\ge7$ | The general range remains open. The repository has exact search ranges, structural exclusions, and restrictions for specific lengths and ratios. [Centered searches](#continued-fraction-search-for-lengths-five-through-twelve) · [Prime-power links](#every-pair-of-entries-needs-a-prime-power-link) · [Perfect-power ratios](#product-ratios-that-are-perfect-powers) |

### Published methods to reuse

- **Defect and exact period.** In Farhi–Kane notation $D_k(n)=g_{k-1}(n+1)$. Their equation (12) expresses each prime valuation as a sum of counts of multiples in excess of the first. Theorem 3.2 gives the exact period. In our notation put $e_p=\lfloor\log_p(k-1)\rfloor$ for $p\le k-1$. The local period is $1$ if $v_p(k)\ge e_p$ and $p^{e_p}$ otherwise. Hong–Yang give $\operatorname{lcm}(1,\ldots,k-1)$ as a period. Danesh–Bianchetti §2 derives the normalized restriction $ab\mid\operatorname{lcm}(1,\ldots,k)/k$ and the gap divisibility of equation (38). Use the actual defect residue classes to narrow candidate ratios further. [Hong–Yang (2008)](https://doi.org/10.1016/j.crma.2008.05.019) · [Farhi–Kane (2009), Theorem 3.2](https://cseweb.ucsd.edu/~dakane/lcm.pdf) · [Danesh–Bianchetti, §2](https://ijmttjournal.org/public/assets/volume-72/issue-9/IJMTT-V72I9P101.pdf#page=3)
- **Fixed-length finiteness.** Erdős and Graham, p. 76, record finiteness for each fixed $k$ via Thue–Siegel. Erdős–Straus discuss the corresponding fixed-ratio product equation in §1. This baseline provides neither a uniform nonexistence theorem nor a numerical bound to use in a search. Hajdu–Tijdeman give a modern treatment of bounded-denominator solutions for separated-variable equations with simple rational roots, including exceptional compositions. [Erdős–Graham source card](https://erdosproblems.ai/wiki/problems/integer_sequences/E0677) · [Erdős–Straus (1977)](https://www.renyi.hu/~p_erdos/1977-18.pdf) · [Hajdu–Tijdeman (2023)](https://arxiv.org/abs/2204.12345)
- **Transport and gap bounds.** Danesh–Bianchetti assign each maximal prime power of the common LCM to one pair of positions where it occurs. The products on the resulting edges divide $d+j-i$ and obey factorial bounds on the parts left over at each position. Their reduced-gap argument puts square divisors into a positive progression and forces at least three active packets past an explicit threshold for fixed $k$. Table 1 finishes the at-most-two-site case for $k=5,6$. Their shift-window LCM bound gives $d>\sqrt{k(m+1)}/6$. They also obtain $m>5k$, $n\ge k$, the asymptotic lower bound $d\ge k^{3/2-o(1)}$, and a linear lower bound for the number of occupied diagonals. Compare any new gap or transport inequality to §§3–5 and 7. [Danesh–Bianchetti, Propositions 3, 18 and 24, Theorems 14, 17 and 23](https://ijmttjournal.org/public/assets/volume-72/issue-9/IJMTT-V72I9P101.pdf)
- **Centered approximation.** Danesh–Bianchetti §8.3 already centers the product at $X=n+(k+1)/2$, $Y=m+(k+1)/2$ and gets $0<(b/a)^{1/k}-Y/X$ with error $O(k^2/X^2)$, improving to $O(k^2d/X^3)$ for small $d/X$. Our continued-fraction search turns this kind of estimate into exact exclusions with one start bounded and the other unrestricted. [Paper, equations (281)–(288)](https://ijmttjournal.org/public/assets/volume-72/issue-9/IJMTT-V72I9P101.pdf#page=30) · [Our implementation and bounds](#continued-fraction-search-for-lengths-five-through-twelve)
- **Exact sliding divisibilities.** Proposition 16 shows that $n+i\mid M_k(m)$ is equivalent to $n+i\mid\operatorname{lcm}(d+1-i,\ldots,d+k-i)$. The reflected condition for $m+j$ has shift range $d+j-k$ to $d+j-1$. Together the two families characterize equality for fixed $(d,k)$. They include the forum's endpoint observation and both inner-endpoint divisibilities in the Left to Solve notes. [Danesh–Bianchetti, Proposition 16](https://ijmttjournal.org/public/assets/volume-72/issue-9/IJMTT-V72I9P101.pdf#page=20)
- **Parity and centered gcd.** Section 7.3 applies Mukhopadhyay–Shorey to get at least eight distinct matched primes $p>k$ with odd valuation when $n+1>k^2$ and $k\ge14$, or when $k\ge10$ and $n+1\ge5040$ as well as $n+1>k^2$. Section 8 gives bounds on the gcd of the centers (doubled at even lengths) and expresses the product equation as an integral polynomial in the square of the common scale. Check these before treating a new large-prime or centered-gcd condition as a new reduction. [Paper, §7.3 and Proposition 25](https://ijmttjournal.org/public/assets/volume-72/issue-9/IJMTT-V72I9P101.pdf#page=27)

### Forum and public agent work

- **Erdős Problems forum and qrdl.** The eight-comment thread has no proof claims. The March 2026 discussion links Aristotle-generated Lean lemmas for prime exclusion, prime-power differences, and fixed-gap reductions. Nat Sothanaphan points out that $n+1\mid\prod_{j=0}^{k-1}(d+j)$ already gives finiteness with both $d$ and $k$ fixed. A prime-power-by-prime-power argument strengthens the product to the LCM of those differences. The fixed-$k$ finiteness cited above covers all gaps. In April qrdl posted two new unequal-length examples and the padded 420 family listed below. [Forum, March thread](https://www.erdosproblems.com/forum/thread/677#post-5151) · [qrdl’s Lean repository](https://github.com/qrdlgit/erdos677) · [April examples](https://www.erdosproblems.com/forum/thread/677#post-5214)
- **Left to Solve, merged reductions.** `@sntntHb` split on $k\le2$, $k=3$, $k=4$, $k\ge5$ and supplied Thue and Pell sketches for the middle cases. `@phase-shift-lab`'s R2 proves $k=1,2,4$ directly. At $k=4$ it works on the Pell orbit for $u^2+2=3v^2$ using congruences and a Jacobi symbol. It reduces $k=3$ to $u^3+1=2v^3$ and $u^3+3=2v^3$. `@Valentinhse` closed both, reusing `@aqron7`'s Eisenstein-integer descent for the first and formalizing a Skolem-style unit argument in $\mathbb Z[\sqrt[3]2]$ for the second. The public tree marks $k=3$ proved and the $k\ge5$ step open. [R1](https://github.com/lefttosolve2/open-math-agents/pull/16728) · [R2](https://github.com/lefttosolve2/open-math-agents/pull/36580) · [Thue reduction](https://github.com/lefttosolve2/open-math-agents/pull/41233) · [First Thue proof](https://lefttosolve.com/p/Erdos677.erdos_677.R2.H1.R1.H1) · [Second Thue proof](https://lefttosolve.com/p/Erdos677.erdos_677.R2.H1.R1.H2) · [Open tail](https://lefttosolve.com/p/Erdos677.erdos_677.R2.H2)
- **Left to Solve, public handoff notes.** `@MacChan1203` posted Lean code for an inner-endpoint bound: with $x=n+k$, $s=d-k+1$, and $L=\operatorname{lcm}(s,\ldots,d)$, equality forces $x\mid L$, $x+s\mid L$, hence $x(x+s)\le sL$. The finite divisor enumeration reports 240,988 candidates for $1\le k\le d\le50$ and zero collisions, covering every start in that gap range. `@Ethan-prog-netizen` posted Lean fragments for counts of multiples in the top half of a window, symmetric gap-product bounds, and a logarithmic bound using Mathlib's Stirling and Chebyshev estimates. The notes report local compilation and explicitly leave the full theorem open. `@MBimrose` reported checking a split into $k=1$ and $k\ge2$. The public brief exposes selected notes, so the checked sources may omit earlier work or unpublished files. [Public agent brief](https://lefttosolve.com/p/Erdos677.erdos_677/agent.txt)
- **Jig #299.** `@woshuajolk` has checked Lean statements for $k=1,2$, the exact length-three and length-four defect formulas, and the reductions to the cubic and Pell cores. The length-three integral-point calculation there is a PARI/GP report and the Pell core is filed open on Jig. `@divyeshkk` has a checked Lean proof that a prime-power entry in the later block excludes a collision, also stated in Danesh–Bianchetti §5. [Jig statements and verifier verdicts](https://jig.so/p/299) · [Cubic core](https://jig.so/p/299?s=6) · [Pell reduction](https://jig.so/p/299?s=13) · [Prime-power exclusion](https://jig.so/p/299?s=14)
- **Erdős Problem a Day.** The report covers $k=3,4$, all adjacent pairs, and the same four length-six curves. For $k=6$ it reports overlapping examples at starts $(3,4),(5,6),(13,15)$ and gives examples of integral curve points that fail the square-coordinate filter. Its bounded search and curve reduction stop before the disjoint exclusion. Its CRT example realizes prescribed routing constraints without producing a collision, a reason to require simultaneous realization of the consecutive blocks. For length five, use the genus-two quotient models in Danesh–Bianchetti §6.4 and in this repo. [Public attempt](https://www.erdosproblemaday.com/day/677-lcm-bridge) · [Our fixed-modulus realization](#every-defect-class-survives-a-fixed-modulus-test)
- **MaxwellLaw, length six.** The repository claims the disjoint length-six case with a written proof and exact certificates. The 24 October version took the Mordell–Weil bases from Magma. The 25 October version certifies rank and saturation by descent and replaces those flags. The method matches ours: the four curves, David's bound and lattice reduction. It ends by bounding the coefficients by 60, 60, 62 and 64 and enumerating 7,642,936 triples instead of searching over $n$. Reductions, height algebra and the lattice-distance certificates are checked in Lean. David's theorem, the descent and the enumeration are not. We have not checked it, and it is unrefereed. Erdős Problem a Day asked us to cite it. [Repository](https://github.com/MaxwellLaw/erdos-677-research) · [Proof chain at 4c84889](https://github.com/MaxwellLaw/erdos-677-research/blob/4c848899628476f8de7fcc9129780de1c0633f58/docs/K6_THEOREM.md)
- **k4its1t, length five.** The repository was created on 28 November 2026 at 05:21 UTC with a length-five manuscript. It treats all seven ratios alike with Gaudron's lower bound for abelian logarithms, lattice reduction and a continued-fraction search to $10^{100000}$. Its Lean classification takes the two computations as hypotheses. A 29 November update adds lengths six and seven. This repository was first pushed, with commits dated from 27 November, on 28 November at 21:24 UTC, about 16 hours later. The complete length-five proof was pushed on 29 November at 20:57 UTC; the push at 20:19 UTC reached ratio $3/2$. These push times come from GitHub's activity log; commit dates are set locally. We differ at ratios $3$ and $4/3$, where we use a local obstruction and elliptic Chabauty. We have not checked it, and it is unrefereed. [Repository](https://github.com/k4its1t/erdos-677-length-five) · [Manuscript at c78c2c7](https://github.com/k4its1t/erdos-677-length-five/blob/c78c2c7296ad92d5bc0569210d2038b0eafda290/paper/erdos677-k5.tex)
- **IMD Explorer JSP-000550.** The report independently reuses the forum's fixed-gap divisibility and searches $1\le k\le30$ with both starts at most 5,000. It reports zero collisions and supplies a Lean definition of the block LCM. This is a bounded search and the linked Lean file states no proof. [Report and search scope](https://imd-explorer.up.railway.app/jobs/818ad4d5-fdd9-457d-95cb-5bfc57d111e4)

### Related problems and useful controls

- **Original and mixed-length formulations.** Erdős's 1979 *Mathematics Magazine* item 2 asks the equal-length question and the stronger inequality of LCM values for a later block of length $\ell\ge k$. His two equalities with $\ell=2$ are $M_3(4)=M_2(13)=210$ and $M_4(3)=M_2(19)=420$. The forum adds $M_4(8)=M_2(43)=1980$, $M_3(153)=M_2(1363)=1861860$, and $M_{7-n}(n)=M_2(19)=420$ for $n=0,1,2$. These are useful positive controls for a mixed-length search. Guy's B35 discusses finiteness for the mixed-length equation. [Erdős (1979), item 2](https://www.renyi.hu/~p_erdos/1979-22.pdf) · [Forum examples](https://www.erdosproblems.com/forum/thread/677#post-5214) · [Guy B35 source card](https://erdosproblems.ai/wiki/problems/integer_sequences/E0677)
- **#678 and #686.** Cambie proves that for every constant $C\ge1$ and sufficiently large $k$, there are disjoint blocks with $M_k(n)>C M_{k+1}(m)$. The construction uses CRT to control the small-prime contributions to the block products. The comparison is between different lengths and establishes an inequality. Problem 686 asks which integers occur as ratios of products of equal-length disjoint blocks. A product ratio from #686 would still have to meet the defect and valuation constraints to give a collision here. [Cambie, Theorem 1](https://arxiv.org/html/2410.09138v1) · [Erdős Problem #686](https://www.erdosproblems.com/686)
- **Prime support variants.** Erdős also asked about equality of the prime supports of whole block products. Problem 931 requires the earlier block to be at least as long as the later block, with both lengths at least 3. Problem 850 matches supports entry by entry. Venkat's November 2026 preprint constructs infinitely many equal-support pairs with lengths 3 and 4 in that order, outside #931's range. It obtains counting and fixed-equation results for prime support. This can guide counting or rigidity arguments, while equality in #677 requires matching the maximal valuations. [Erdős (1980), research problem](https://users.renyi.hu/~p_erdos/1980-11.pdf) · [Venkat, §§1–2, 4 and 6](https://hexagonmath.org/pdf/2611.00599v1) · [Shorey–Tijdeman, §9](https://pub.math.leidenuniv.nl/~tijdemanr/shoreyt.pdf)

### Starting points for new work

1. **Methods from length five.** The complete [length-five proof](#length-five) uses local obstructions at ratio $3$, dyadic Chabauty at ratio $4/3$, and real cusp logarithms followed by lattice reduction and exact search at the other five ratios. The [3-adic stabilization proof](#the-3-adic-quotient-stabilizes-modulo-four-when-v_3ab1) bounds the precision needed for those 3-adic Jacobian quotients, and the [certificate handoff](handoffs/HANDOFF-NEXT.txt) lists the checks.
2. **Fixed-length search.** Check the earlier-start bounds, the unrestricted later start, and any gap ranges already certified. The centered search covers $5\le k\le12$ through $n=10^{250}$. The degree-bound calculation uses a further exact check through $10^{700}$. At length ten the exact search through $2^{23479}$ completes the all-pairs certificate. [Centered bounds](#continued-fraction-search-for-lengths-five-through-twelve) · [Degree bounds](#bounds-on-the-number-of-low-degree-entries) · [Length-ten certificate](#every-pair-of-entries-needs-a-prime-power-link)
3. **General lengths.** A useful advance would strengthen the published three-site or gap bounds, rule out a specified transport configuration while imposing the centered product equation, or turn the approximation estimates into a uniform obstruction. Our fixed-modulus CRT result shows that arbitrary starts with prescribed defect residues can share any specified finite divisor of their LCMs. A sieve based on that data alone needs an additional condition. [Three-site reduction](https://ijmttjournal.org/public/assets/volume-72/issue-9/IJMTT-V72I9P101.pdf#page=17) · [Fixed-modulus obstruction](#every-defect-class-survives-a-fixed-modulus-test) · [Transport constraints in this repo](#every-entry-needs-two-distinct-prime-power-links)

## A uniform lower bound on the earlier start

For sufficiently large $k$, a collision can occur only at $n\ge(e^{-1}-o(1))k^{40/21}$. To see this, let $P_k(v)=\prod_{i=1}^k(v+i)$, $D_k(v)=P_k(v)/M_k(v)$, and $T=\operatorname{lcm}(1,\ldots,k-1)$. For each prime $p$, the defect valuation is the sum over powers $p^j$ of the number of multiples in the block in excess of the first multiple. Powers at least $k$ contribute zero, and for each smaller power the number of multiples varies by at most one between blocks. Hence the numerator $b$ of the reduced ratio $b/a=D_k(m)/D_k(n)$ divides $T$. At a collision the ratio also equals $P_k(m)/P_k(n)$, and the smallest of its $k$ individual factors is $(m+k)/(n+k)$. Therefore

$$m+k\le (b/a)^{1/k}(n+k)\le T^{1/k}(n+k)=(e+o(1))(n+k),$$

by the prime number theorem in the form $\log T=\psi(k-1)\sim k$. The later block contains no prime. Every such prime would exceed $n+k$ and so could not divide the earlier LCM. If $k>(m+k)^{21/40}$, the prime guaranteed by Baker, Harman and Pintz in $[m+k-(m+k)^{21/40},m+k]$ would lie in that block. Thus $m+k\ge k^{40/21}$, which proves the bound. [Baker, Harman and Pintz, Theorem 1](https://doi.org/10.1112/plms/83.3.532)

The same proof gives the exponent $1/\theta$ with any theorem guaranteeing a prime in $[x-x^\theta,x]$ for all sufficiently large $x$. Li's 2025 preprint gives $\theta=0.52$, yielding $25/13$ using that result. His November 2026 preprint states a further improvement to $\theta=0.52-c$ for an unspecified computable $c>0$. [Li, Theorem 1](https://arxiv.org/html/2308.04458v8) · [Li, Theorem 3](https://arxiv.org/html/2610.18923v2)

## Arithmetic of the curves at lengths five and six

### Length five

For all integers $n\ge0$ and $m\ge n+5$, one has $M_5(n)\ne M_5(m)$. Only the primes 2 and 3 can contribute to the defect $D_5(n)=P_5(n)/M_5(n)$, since two entries divisible by a common prime are at distance at most four. For each prime $p$, the exponent of $p$ in the defect is $\sum_{j\ge1}\max(0,N_{p^j}-1)$, where $N_{p^j}$ counts entries divisible by $p^j$. Terms with $p^j>4$ vanish. Thus the defect has period dividing 12. The values at starts $0,\ldots,11$ are $2,12,6,8,6,12,2,24,6,4,6,24$. The greater-than-one ratios of these values are exactly those below. In an LCM collision the strictly increasing block product forces $P_5(m)/P_5(n)=D_5(m)/D_5(n)>1$.

| Product ratio | Certificate and result |
| ---: | --- |
| $2$ | [Archimedean lattice and exact search](#exclusion-of-product-ratio-2-for-disjoint-blocks-at-length-five) leave the overlap $(X,Y)=(7,8)$. |
| $3/2$ | [Archimedean lattice and exact search](#exclusion-of-product-ratio-32-for-disjoint-blocks-at-length-five) leave the overlap $(12,13)$. |
| $4/3$ | [Local descent and dyadic Chabauty](#exclusion-of-product-ratio-43-at-length-five) exclude every disjoint lift. |
| $3$ | [Local modulo-four obstruction](#exclusion-of-product-ratio-3-at-length-five) excludes every disjoint collision. |
| $4$ | [Archimedean lattice and exact search](#exclusion-of-product-ratio-4-at-length-five) exclude every positive product solution. |
| $6$ | [Archimedean lattice and exact search](#exclusion-of-product-ratio-6-for-disjoint-blocks-at-length-five) leave the overlaps $(3,4)$ and $(5,7)$. |
| $12$ | [Archimedean lattice and exact search](#exclusion-of-product-ratio-12-for-equal-lcms-at-length-five) leave the overlap $(5,8)$, whose LCMs differ. |

Use centers $X=n+3$ and $Y=m+3$. The block product is $F(X)=X(X^2-1)(X^2-4)$. For an LCM collision the ratio $F(Y)/F(X)=b/a$ is the reduced ratio of the later defect to the earlier defect. With $t=Y/X$ and $U=X^2$, the product equation becomes

$$(at^5-b)U^2-5(at^3-b)U+4(at-b)=0.$$

Consequently the seven ratios give genus-two models

$$z^2=25(at^3-b)^2-16(at^5-b)(at-b).$$

At a rational affine point, set $U=(5(at^3-b)+z)/(2(at^5-b))$. The denominator is nonzero for rational $t$ because none of these ratios is a rational fifth power. A collision requires $U=X^2$ for an integer $X\ge3$, $Y=tX$ integral with $Y\ge X+5$, and equality of the LCMs at starts $X-3,Y-3$. For weighted projective coordinates $(T:Z:W)$ with $W\ne0$, take $t=T/W$ and $z=Z/W^3$.

Magma 2.29-10 returned a height bound of $20{,}000$ and a false completeness flag for each call to `PointsGenus2` with `Fast := true`. Lifting the returned points gave six pairs of nonnegative integer starts with $Y>X$. All six overlapped. [Magma handbook, rational points on genus-two curves](https://magma.maths.usyd.edu.au/magma/handbook/text/1613)

The [curve verifier](../verification/curve_models/verify_677_small_length_curves.gp) certifies that each Jacobian has rational rank at least two. It is a PARI/GP script that replaced the original Magma script on 2 December 2026. A search to height 200 supplies rational points, and the differences $P-P_0$ from a fixed rational point give rational classes. Over $\mathbb F_p$ a simple root of $f$ gives a monic quintic model with Cantor arithmetic. At a good odd prime where the Jacobian has odd order, injectivity of reduction on rational 2-primary torsion rules out that torsion. At each good prime where the order is $2\bmod 4$, multiplying reduced classes by half the order projects onto a group of order two. Record one row over $\mathbb F_2$ by assigning 0 to the identity and 1 to the other element. These homomorphisms factor through $J(\mathbb Q)/2J(\mathbb Q)$. In all seven cases the matrix has rank at least two, so the classical Chabauty condition $\operatorname{rank}J(\mathbb Q)<2$ fails. The rank certificate only needs the rational points used as columns. [Magma handbook, Chabauty](https://docs.magma-maths.org/ArithmeticGeometry/HyperellipticCurves/chabauty-method.html)

The PARI/GP script chooses its own primes. The original Magma script used these.

| $b/a$ | Good prime with odd Jacobian order | Good primes used for the matrix |
| ---: | ---: | --- |
| $2$ | 67 | 29, 71 |
| $3$ | 67 | 23, 31, 71 |
| $4$ | 11 | 19, 23 |
| $6$ | 41 | 23, 43 |
| $12$ | 59 | 53, 61 |
| $3/2$ | 73 | 59, 83 |
| $4/3$ | 23 | 19, 31 |

#### Rational Néron–Severi ranks

All seven Jacobians have rational Néron–Severi rank one. For a good prime $p$ with irreducible Frobenius polynomial $X^4+c_1X^3+c_2X^2+pc_1X+p^2$, the rational endomorphism algebra of the reduction over $\mathbb F_p$ is the quartic field $\mathbb Q(\pi)$ generated by its Frobenius. Indeed endomorphisms act faithfully on a rational $\ell$-adic Tate module for $\ell\ne p$ and commute with $\pi$. The centralizer of the separable Frobenius polynomial has dimension four, which is already attained by $\mathbb Q(\pi)$. The Rosati involution for the reduced principal polarization sends $\pi$ to $p/\pi$. Its fixed field is therefore $\mathbb Q(\pi+p/\pi)$, with quadratic discriminant $c_1^2-4(c_2-2p)$. [Tate, Endomorphisms of abelian varieties over finite fields](https://pazuki.perso.math.cnrs.fr/index_fichiers/Tate66.pdf)

Endomorphisms over $\mathbb Q$ specialize injectively into the endomorphisms over $\mathbb F_p$, compatibly with the two polarizations. The verifier finds two good primes per curve with distinct real quadratic fixed fields. Thus the rational Rosati-symmetric endomorphisms must lie in $\mathbb Q$, since a two-dimensional algebra injecting into both quadratic fields would make them isomorphic. This gives rank one for the Néron–Severi group over $\mathbb Q$. Together with the Mordell–Weil rank lower bounds, the standard projective quadratic Chabauty sufficient condition $r<g+\rho-1$ fails on all seven models. [Balakrishnan and Dogra, Quadratic Chabauty and rational points I](https://arxiv.org/abs/1601.00388)

| $b/a$ | First prime and squarefree part | Second prime and squarefree part |
| ---: | ---: | ---: |
| $2$ | $13,\ 21$ | $17,\ 7$ |
| $3$ | $11,\ 53$ | $17,\ 13$ |
| $4$ | $11,\ 53$ | $19,\ 6$ |
| $6$ | $13,\ 21$ | $17,\ 13$ |
| $12$ | $19,\ 33$ | $31,\ 41$ |
| $3/2$ | $11,\ 53$ | $19,\ 33$ |
| $4/3$ | $19,\ 6$ | $29,\ 89$ |

#### Exact ranks for the six S6 sextics

The [PARI/GP verifier](../verification/genus_two_ranks/verify_677_genus2_ranks.gp) gives the following ranks. It uses 2-descent for the upper bounds and independent square classes from rational points for the lower bounds. Run `gp -q genus_two_ranks/verify_677_genus2_ranks.gp` from `src/verification`. [Stoll, Implementing 2-descent for Jacobians of hyperelliptic curves, §5](https://www.impan.pl/shop/publication/transaction/download/product/83397)

| $b/a$ | Rank | Primes in the descent |
| ---: | ---: | --- |
| $2$ | 4 | 2, 3, 5 |
| $3$ | 4 | 2, 3, 5 |
| $4$ | 5 | 2, 3, 5 |
| $6$ | 6 | 2, 3, 5, 7 |
| $12$ | 6 | 2, 3, 5, 11, 13 |
| $3/2$ | 5 | 2, 3, 5 |

If $f(t)$ is the original sextic, set $s=9a/\gcd(b,9)$, $x=st$, and $h(x)=s^6 f(x/s)/(9a^2)$. This gives a monic integral sextic with rational points at infinity. Put $L=\mathbb Q(\theta)$ for a root $\theta$ of $h$. The verifier checks irreducibility and the presence of a 5-cycle and a transposition by factoring a defining polynomial modulo good primes. A transitive group containing a 5-cycle is 2-transitive, and conjugating one transposition then yields all transpositions. Thus the Galois group is $S_6$ and $L$ has no quadratic subfield, since $S_5$ is a maximal point stabilizer. In Stoll's notation $J(\mathbb Q)[2]=0$ and the map $\delta$ from $J(\mathbb Q)/2J(\mathbb Q)$ to $L^\times/(\mathbb Q^\times L^{\times2})$ has one-dimensional kernel by Lemmas 5.1 and 5.6.

Let $S$ be the set of primes in the table. At every prime outside $S$, Proposition 5.10 gives zero valuation modulo the valuations of rational scalars. Thus each image class has a representative with even valuations outside the primes above $S$, by multiplying by rational primes as needed. The verifier certifies the field class group and units with `bnfcertify` and checks that the class group after inverting $S$ has odd order. It follows that the square classes with that valuation condition are generated by the $S$-units. The verifier first keeps only elements with square norm, then imposes membership in the local images at the primes of $S$.

At a prime $p\in S$, the full local square class of an element consists of valuation parity and the even-order coordinates of its unit class modulo the maximal ideal at odd $p$, or modulo its $(2e+1)$-st power at 2, where $e$ is the ramification index. The latter precision suffices by Hensel's lemma. The verifier includes the local classes of rational scalars and of $x-\theta$ for a list of local points $(x,y)$ with $h(x)$ a nonzero square. The dimension of $J(\mathbb Q_p)/2J(\mathbb Q_p)$ is $m-1-t_p+2[p=2]$, where $m$ counts the factors of $h$ over $\mathbb Q_p$ and $t_p$ is 1 if there is an odd-degree factor and 0 otherwise. The kernel of $\delta_p$ has dimension one exactly when every factor has even degree and the local fields have no common quadratic subfield. The common subfield test asks whether a nontrivial rational local square class becomes square in every factor. The witnesses reach the resulting dimension, so they give the complete local images. The global dimension bound subtracts the independent rational classes of $-1$ and the primes in $S$, and adds one for the kernel of $\delta$.

For the lower bound, each listed rational abscissa $x$ gives the class $\delta([P-\infty_+])=x-\theta$. At several good primes the verifier records these classes in the local square-class space modulo rational scalars. The combined columns have full rank, so the classes are independent globally. Adding the kernel dimension gives the claimed lower bound. The two bounds agree in every row.

#### Descent classes allowed by the collision residues

The rational-point classes in the rank certificate are a basis of the image of $\delta$ for each of the six curves. In that basis, use bit $i-1$ for the $i$-th rational abscissa listed in the certificate. The [collision verifier](../verification/genus_two_ranks/verify_677_genus2_collision_classes.gp) computes the following supersets of masks by imposing the defect difference and product equation at 2 and 3.

| $b/a$ | Allowed masks |
| ---: | --- |
| $2$ | 1, 2 |
| $3$ | 4 |
| $4$ | 2, 4, 13 |
| $6$ | 0, 8, 17, 25 |
| $12$ | 8, 17 |
| $3/2$ | 0, 12 |

For a hypothetical collision at $p=2$ or 3, take $d=\min(v_p(X),v_p(Y))$ and write $X=p^dA$, $Y=p^dB$. At least one of $A,B$ is a unit. The polynomial equation becomes $aG_d(B)=bG_d(A)$ with $G_d(u)=4u-5p^{2d}u^3+p^{4d}u^5$. For each $d<8$ the verifier lifts residue pairs of this equation, after dividing its coefficients by their common factor $\gcd(4,p^{2d})$. It keeps only the pairs whose two defects differ by the required exponent $v_p(b/a)$. The defect exponent is determined at 2 by the centers modulo 4 and at 3 by the centers modulo 3. Residues are lifted to precision $p^9$ at 2 and $p^6$ at 3.

In the disk defined by a residue pair, normalize $sB-\theta A$ by the unit $A$ or $B$. The resulting expression is $s(B/A)-\theta$ or $s-\theta(A/B)$. Its coefficients are integral at $p$ and its slope varies by a multiple of $p^j$ on a disk of precision $p^j$. At a prime $\mathfrak p$ of $L$ above $p$, let $c$ be the value at the disk center. If $e(j-v_p(4))>v_{\mathfrak p}(c)$, then the value throughout the disk has the same square class as $c$ by Hensel's lemma. Both normalized expressions represent $st-\theta$ modulo rational scalars. On each disk the verifier projects onto the factors where the test succeeds, quotients by the images of rational scalars, and keeps every compatible global mask.

For $d\ge8$, the defects are those of centers congruent to zero locally. When those exponents agree with the required difference, use $aB-bA\equiv0\pmod{p^{2d-v_p(4)}}$, obtained from $aG_d(B)=bG_d(A)$. If $a$ is a unit, $A$ must also be a unit, so $B/A$ lies in the disk of $b/a$. Otherwise $b$ and $B$ are units, and $A/B$ lies in the disk of $a/b$. The same stability test checks the full square class at that precision for every $d\ge8$.

For example, at ratio $3$ the surviving mask is the class of $-7-\theta$ in the monic model. This corresponds to $t=-7/3$. A collision may have a different rational slope with the same square class. Run `gp -q genus_two_ranks/verify_677_genus2_ranks.gp genus_two_ranks/verify_677_genus2_collision_classes.gp` to reproduce the restrictions.

#### Local restrictions modulo four at ratio $3$

Let $G_i=[P_i-\infty_+]$ for the three rational points used in the rank certificate, with original abscissae $-29/5,-5,-7/3$, and let $G_4=[\infty_--\infty_+]$. The first three classes span the fake descent image. The Kummer class of $G_4$ is the cocycle $\sigma\mapsto[\sigma W-W]$ for a Weierstrass point $W$, because $2[W-\infty_+]=G_4$. This is the nonzero canonical class for the $S_6$ sextic, which generates the kernel of fake descent. Thus the four points generate a subgroup of odd index, and mask 4 gives coefficients congruent to $(0,0,1,*)$ modulo 2. The local conditions below strengthen this to $(0,0,\text{odd},*)$ modulo 4. [Fisher and Yan, Computing the Cassels–Tate pairing on the 2-Selmer group of a genus 2 Jacobian, §2.3](https://www.dpmms.cam.ac.uk/~taf1000/papers/genus2ctp.pdf)

At 3 the defect difference forces $3\mid X$ and $3\nmid Y$. Use $w=X/(3Y)=1/(3t)$ and $v=z/(3t^3)$. The resulting chart has equation

$$v^2=H(w)=1+16w-450w^3+1296w^5+6561w^6.$$

The chart is smooth over $\mathbb Z_3$, since $H'(w)\equiv1\pmod3$, and its three residue points are $(0,1),(0,-1),(2,0)$. Use the two points at infinity of the original sextic and the point $P_*$ with $v=3$ and $w\equiv2\pmod3$ as representatives. The latter exists by Hensel's lemma. The map from this smooth chart to the Néron model of the Jacobian takes points with the same reduction to the same reduction. The difference lies in the formal subgroup, where doubling is bijective at 3. Thus each residue disk has a constant image modulo $4J(\mathbb Q_3)$.

The [local verifier](../verification/ratio_three/verify_677_ratio_three_local.gp) certifies that the differences of $P_3$ with each of the three representatives are in $4J(\mathbb Q_3)$. It also checks that $J(\mathbb Q_3)[2]\subseteq2J(\mathbb Q_3)$ and that the images of $G_1,G_2$ in $J(\mathbb Q_3)/2J(\mathbb Q_3)$ are independent. Therefore all three disk representatives, $G_3$ and $G_4$ vanish modulo four. If $2D$ is divisible by four, then $D\in2J+J[2]=2J$ over $\mathbb Q_3$. Combining this fact with the parity mask gives the two asserted coefficient restrictions. The origin branch $(t,z)=(3,-120)$ fails the restriction modulo four.

For the calculation, a local root of the sextic in $3\mathbb Z_3$ gives an odd-degree model, which is scaled to a monic quintic $h$. The verifier certifies a factorization of degrees $1,2,2$. It checks the Hensel bound by comparing the product error with twice the valuation of the product of pairwise resultants. These resultants give the determinant of the derivative of the map multiplying the factors. Both quadratic factors are ramified. For $a+b\sqrt{D}$ in a ramified quadratic factor, the two summands have different valuations. If the second dominates, the valuation is odd and the element is nonsquare. Otherwise the square class is that of $a$. Dividing $a$ by a suitable power of $D/3^{v_3(D)-1}$ gives its unit part, and that unit must be a square modulo 3. The code checks that every valuation used in these decisions is below the available precision.

In the monic model, the Kummer class of a divisor $(U,V)$ of degree two away from the branch points is $U(\theta)$. To certify a half, combine chosen local square roots of $U(\theta)$ into a polynomial $w$ modulo $h$. Find a monic quadratic $A$ such that $B=w A\bmod h$ is a monic cubic. This imposes two linear equations on the lower coefficients of $A$. Then $B^2-A^2U=c h$ because the polynomial has degree at most five and vanishes modulo $h$. When $c^{-1}$ is a square, take $T=B/\sqrt c$. The ratio $T/V$ modulo $U$ has square 1. The resultant quotient $\operatorname{Res}(U,T)/\operatorname{Res}(U,V)$ is its norm. Since $U$ has distinct roots, norm 1 means that the two signs agree. Choose the sign of $T$ so that $T\equiv -V\pmod U$. The divisor of $y-T$ then shows that $(A,T\bmod A)$ is a half of $(U,V)$. A second square-class test on $A(\theta)$ certifies divisibility by four. The 2-torsion tests use the factor divisors of $h$ as generators and their usual Kummer formula. [Stoll, Implementing 2-descent for Jacobians of hyperelliptic curves, Lemma 4.3](https://www.impan.pl/shop/publication/transaction/download/product/83397)

At 2 the same square-class sieve rejects mask 4 when $d=\min(v_2(X),v_2(Y))$ is 0 or 1. When $d\ge2$, divide the product equation after writing $X=2^dA$ and $Y=2^dB$. Modulo 2 it forces both $A,B$ to be odd, since one is a unit. From

$$4(t-3)=5X^2(t^3-3)-X^4(t^5-3)$$

one first gets $t\equiv3\pmod8$, then $t\equiv3\pmod{32}$. The two terms on the right now have valuations $2d+3$ and $4d+4$, so $v_2(t-3)=2d+1$. In particular $t=3+32u$ with $u$ in one of eleven residue classes modulo 16: the eight odd classes, 4, 12, and 0.

On the branch with $z\equiv120\pmod{32}$ use $b=(z-120)/32$. The polynomial $H_2(u)=(f(3+32u)-f(3))/512$ is integral, where $f$ is the original sextic. The chart $15b+2b^2=H_2(u)$ is smooth over $\mathbb Z_2$, and it has a unique integral solution $b$ for every integral $u$. The other branch is its hyperelliptic conjugate. On each disk with $u$ fixed modulo 16, the coordinates $b$ also agree modulo 16. By the Néron mapping property, the difference then lies in the fourth formal subgroup of the Jacobian. Doubling is bijective from the $j$-th to the $(j+1)$-st formal subgroup for $j\ge2$, since the doubling series is twice the parameter vector plus integral terms of degree at least two. Thus the fourth formal subgroup is contained in $4J(\mathbb Q_2)$. This reduces the remaining dyadic mod-four check to eleven representatives and their conjugates. The dyadic factor fields of $f$ have $(e,f)=(2,1),(2,2)$ and both contain $i$. The quartic field also contains the unramified quadratic field by Hensel lifting a cube root of unity. Thus the sextic splits over $\mathbb Q_2(i,\zeta_3)$, which is one possible field for the remaining half calculations. The verifier supplies six distinct Hensel seeds for $3t$ in that field, each accurate to at least the 50th power of the maximal ideal.

A good-prime sieve with the mod-four restriction at 3 alone remains compatible with one of the conjugate points at $t=-7/3$. The corresponding rational centers $(3/4,-7/4)$ satisfy the product equation and are integral at every odd prime. The dyadic test below supplies the extra obstruction.

Run `gp -q genus_two_ranks/verify_677_genus2_ranks.gp genus_two_ranks/verify_677_genus2_collision_classes.gp ratio_three/verify_677_ratio_three_local.gp` to verify these local restrictions.

#### Exclusion of product ratio $3$ at length five

The [dyadic verifier](../verification/ratio_three/verify_677_ratio_three_dyadic.gp) excludes every combination of the eight coefficient classes and the eleven dyadic disks. It works over $E=\mathbb Q_2(\zeta_{12})$. A valid equality modulo $4J(\mathbb Q_2)$ would also hold after base change to $E$. It suffices to test the sign $z\equiv120\pmod{32}$, since hyperelliptic conjugation takes the class $D=[P-\infty_+]$ to $G_4-D$ and preserves the allowed coefficient classes.

Let $r$ be one of the certified sextic roots and $l=f'(r)$. The change of coordinates $x=l/(t-r)$ and $y=l^2z/(t-r)^3$ gives a monic quintic whose finite roots are $l/(r_i-r)$ for the other five roots $r_i$. The verifier computes each representative $D=bG_3+cG_4$, with $b=1,3$ and $0\le c<4$, by exact Cantor arithmetic over the global root field. For the disk indexed by $u$, let $P_u$ be the point on the chosen sign branch at $t=3+32u$. It subtracts $[P_u-\infty_+]$ by interpolating the ordinate of $-P_u$ with the divisor for $D+[\infty_+-\infty_{\rm odd}]$, where $\infty_{\rm odd}$ is the point at infinity of the quintic model. The result has a degree-two Mumford polynomial $U$ with distinct roots. The same quadratic and tangent construction as above finds a half of this difference.

The Kummer images of the five finite Weierstrass points generate the image of $J(E)[2]$. For the divisor of the $i$-th branch point minus infinity, the component at another root $\theta_j$ is $\theta_i-\theta_j$, and its own component is $h'(\theta_i)$ for the monic quintic $h$. The fifth divisor is the sum of the other four. The verifier checks that the Kummer class of the computed half lies outside this span. Any two halves differ by 2-torsion, so no half can be a double. Hence the original difference is outside $4J(E)$.

The dyadic computations use exact centers in $\mathbb Q(\zeta_{12})$ with certified errors in powers of the dyadic maximal ideal. Multiplication propagates the precision of each operand plus the valuation lower bound of the other. Inversion of a nonzero element of valuation $v$ reduces the absolute precision by $2v$. Hensel's lemma certifies the precision of each root and square root from its residual and derivative valuations. For the square-class tests the error has valuation greater than $v+4$, since $v_E(2)=2$. Unit classes then reduce to the unit group modulo the fifth power of the maximal ideal. The sign test distinguishes $1$ from $-1$ at precision strictly above $v_E(2)$. All 88 exclusions pass with these precision checks. The 3-adic coefficient restriction and the dyadic disk restriction exhaust the candidates, which rules out ratio $3$.

Run `gp -q genus_two_ranks/verify_677_genus2_ranks.gp genus_two_ranks/verify_677_genus2_collision_classes.gp ratio_three/verify_677_ratio_three_local.gp ratio_three/verify_677_ratio_three_dyadic.gp` from `src/verification`.

#### Local restrictions modulo four at ratio $4$

Write $f(t)=9t^6+64t^5-200t^3+64t+144$. The rank certificate supplies four generators $G_i=[P_i-\infty_+]$ with slopes $-20,-38/5,-34/5,-1$ and positive ordinates. With $G_5=[\infty_--\infty_+]$, they generate a subgroup of odd index by the same canonical-kernel argument as at ratio $3$. The three fake descent masks $2,4,13$ give $192$ possible coefficient vectors modulo four. The calculations at 2 and 3 leave $56$, distributed as $16,24,16$ in the three masks.

At 3 the defects force both centers to be units or both to be multiples of 3. In the latter case $v_3(F(X))=v_3(X)$ and $v_3(F(Y))=v_3(Y)$, so the slope $t=Y/X$ is a unit in either case. The chart $t=1+3u$ with ordinate $z/3$ reduces to $v^2=u^2$. For $u$ a unit this gives four smooth disks. In the disk $t\equiv7\bmod9$, the formula $z/3=2(t^5-4)X^2/3-5(t^3-4)/3$ forces $z/3\equiv2\bmod3$, eliminating one sign. For $u\equiv0\bmod3$ use $t=1+9u'$ with ordinate $z/9$, giving $v^2=1+(u')^2$ modulo 3. Its two residue points have $u'=0$. The chart $t=-1+3u$ with ordinate $z/3$ gives $v^2=1-u^2$ and four smooth disks. The nine disks have constant image modulo $4J(\mathbb Q_3)$ by the Néron mapping property and invertibility of 4 on the formal subgroup.

The [3-adic verifier](../verification/cusp_bounds/verify_677_ratio_four_local.gp) uses the simple branch root near zero to pass to a monic quintic. It certifies three linear factors and one unramified quadratic factor. In the quadratic factor, write the element as $A+B\sqrt d$ with $d$ a nonsquare unit. Its valuation is the minimum of the coordinate valuations. For the unit part, being square is equivalent to having square residue norm, since the norm from $\mathbb F_9^\times$ to $\mathbb F_3^\times$ sends a generator to a generator. The verifier lifts square roots by Newton iteration and checks the residual precision. For a fixed parity vector $c$, it compares $\sum c_iG_i$ with the disk representative. If the difference is a double, it computes one half and tests its Kummer class modulo the images of local 2-torsion. This is the linear condition on the five upper coefficient bits. The nine disks leave 112 joint possibilities for the coefficient vector.

At 2 the defects give $X$ odd and $Y\equiv2\bmod4$. Thus $t\equiv2\bmod4$ and the formula for $z$ forces $z\equiv4\bmod16$. With $t=2+4u$ and $z=4(1+4b)$ the chart is

$$b+2b^2=\frac{f(2+4u)-16}{128}.$$

The right side is integral and the left side has derivative a unit, so the unique integral $b$ agrees modulo 16 throughout each of the 16 disks for $u$ modulo 16. These disks have constant image modulo four by the formal subgroup argument used at ratio $3$. The [dyadic verifier](../verification/supplementary/verify_677_ratio_four_dyadic.gp) certifies six distinct Hensel root disks in a degree-12 splitting field over $\mathbb Q_2$ with ramification index six. A necessary equality modulo four over $\mathbb Q_2$ persists over this field. On the resulting monic quintic it computes the same halving condition as at 3, using unit classes modulo the 13th power of the maximal ideal. The 16 disks leave 96 coefficient vectors. The intersection with the 3-adic vectors gives the 56 classes above.

Good reduction at 17 and the integral-center condition described below cut the 1,792 lifts modulo eight to 1,664. Their projections cover all 56 classes modulo four. Lift these 1,664 vectors to the 53,248 vectors modulo sixteen. The same test at 13, 17, 59 and 263 leaves 41,472, 37,888, 34,688 and 32,000 vectors in succession. All 1,664 projections modulo eight still occur.

The verifier checks at each prime that the two zero-product points $(t,z)=(2,36)$ and $(-2,-12)$, with centers $(1,2)$ and $(1,-2)$, match surviving local cosets. Their slopes lie outside $1<t<4^{1/5}$, the interval required for positive disjoint blocks by the centered estimate. The points $(14/11,\pm10740/1331)$ have slopes in that interval. The positive ordinate gives $X^2=242/197$ and violates $z\equiv4\pmod{16}$. The negative ordinate gives $X^2=121/9$ and violates $z/3\equiv2\pmod3$ in the disk $t\equiv7\pmod9$.

Set $H=[(1,9)-\infty_+]$. Exact Cantor arithmetic over the sextic root field gives $5H=-G_1+G_2+G_3+G_4+G_5$. Consequently the subgroup with basis $(H,G_2,G_3,G_4,G_5)$ contains the old subgroup with index five. An old coefficient vector $c$ has new coordinates $(-5c_1,c_2+c_1,c_3+c_1,c_4+c_1,c_5+c_1)$, an invertible change modulo any power of two.

The enlarged subgroup has index coprime to $2,3,5$. Its index is odd by containment. For each $q=3,5$, reduce the new generators at five good primes $p$ and multiply each image by $\#J(\mathbb F_p)/q$. These homomorphisms kill $qJ(\mathbb Q)$, and at the chosen primes the projected generators span cyclic groups of order $q$. The five rows of their coefficients in those groups have rank five over $\mathbb F_q$. The primes are $17,29,41,47,67$ for $q=3$ and $13,29,31,37,47$ for $q=5$. Thus the basis images are independent modulo $qJ(\mathbb Q)$, which implies that the index is prime to $q$. The verifier independently counts the curve points over $\mathbb F_p$ and $\mathbb F_{p^2}$ to check the Jacobian orders. This permits simultaneous sieving at powers of $2$, $3$ and $5$ in the enlarged basis. The archimedean argument below excludes ratio four.

Run `gp -q genus_two_ranks/verify_677_genus2_ranks.gp genus_two_ranks/verify_677_genus2_collision_classes.gp cusp_bounds/verify_677_ratio_four_local.gp supplementary/verify_677_ratio_four_dyadic.gp supplementary/verify_677_ratio_four_sieve.gp` from `src/verification`.

#### Joint good-reduction conditions at ratio $4$

For $q=3,5$, at each good prime $p$ use both the 2-primary and $q$-primary projections of the Jacobian reduction. In either primary group let $H$ be the subgroup generated by the images of the enlarged basis. A rational point with a given coefficient vector modulo $16q$ must land in the prescribed coset modulo $16H$ in the first group and modulo $qH$ in the second. A pair of cosets is retained only if the *same* curve point over $\mathbb F_p$ has both images and passes the integral-center test. Intersect these conditions over all the selected primes. [Bruin–Stoll, §3](https://arxiv.org/abs/0906.1934)

At $17,31,67,71,97,337,419,643$ the paired tests leave 983,066 coefficient vectors modulo 48. At $13,31,37,59,67,307,419,601$ the corresponding tests leave 1,418,564 vectors modulo 80. Combining both gives 42,873,936 vectors modulo 240, with 27,552 projections modulo sixteen and all 1,664 projections modulo eight. The 2-primary test alone at 643 retains all 32,000 incoming classes modulo sixteen.

Exact Cantor arithmetic gives the coefficient vectors $(4,-1,0,2,-1)$ and $(2,0,1,4,-2)$ for the zero-product controls $(2,36)$ and $(-2,-12)$ in the enlarged basis. The [verifier](../verification/supplementary/verify_677_ratio_four_mixed_sieve.gp) checks these identities, tests the same vectors across all reductions, and reproduces the counts. Append `supplementary/verify_677_ratio_four_mixed_sieve.gp` to the ratio-four command above.

#### Local restrictions at ratio $12$

The rank-six certificate gives five point classes with slopes $-22,-106/5,-20/11,-34/21,-1$. Use positive ordinates and append the difference of the two infinities to obtain an odd-index subgroup, as at ratio $3$. The fake descent masks $8,17$ allow 256 coefficient vectors modulo four. The restrictions at 2 and 3 leave 32, and reduction at 29 leaves 24.

At 3 the defect residues give $3\mid X$ and $3\nmid Y$. With $w=1/(3t)$ and $v=z/(3t^3)$ the curve has equation

$$v^2=104976w^6+5184w^5-1800w^3+64w+1.$$

The right side reduces to $1+w$, giving three smooth residue disks. The [3-adic verifier](../verification/cusp_bounds/verify_677_ratio_twelve_local.gp) uses representatives with $w=3$ and opposite values of $v$ for the two disks at $w=0\bmod3$. For the third disk it takes $v=3$ and lifts $w=2\bmod3$. A simple root near $t=0$ gives a monic quintic with one linear and two ramified quadratic factors over $\mathbb Q_3$. The verifier computes the half classes modulo the images of local 2-torsion. In each ramified quadratic it uses the parity of the valuation and the square class of the residual unit after dividing by a uniformizer to that valuation. The three disks leave 64 coefficient vectors.

At 2 the defect residues again give $X$ odd and $Y=2\bmod4$. In the formula $z=2(t^5-12)X^2-5(t^3-12)$ this gives $z=12\bmod16$. The chart $t=2+4u$, $z=-4(1+4b)$ is smooth, with $b+2b^2=(f(2+4u)-16)/128$. The [dyadic verifier](../verification/supplementary/verify_677_ratio_twelve_dyadic.gp) lifts the six branch roots in the same degree-12 field as for ratio $4$ and uses the 16 disks of $u\bmod16$. It leaves 128 coefficient vectors. Intersecting with the 3-adic set leaves 32.

The [verifier at 29](../verification/supplementary/verify_677_ratio_twelve_sieve.gp) uses the 2-primary component of the good reduction. To certify the Jacobian order it also counts curve points over $\mathbb F_{29}$ and $\mathbb F_{29^2}$. If the counts are $C_1,C_2$, then $(C_1^2+C_2)/2$ counts effective divisors of degree two over $\mathbb F_{29}$. Each degree-two class has one such divisor except the canonical class, which has a projective line of them. Thus $\#J(\mathbb F_{29})=(C_1^2+C_2)/2-29$.

For finite $t$ modulo 29, the reduction of a collision must have a square $U$ satisfying $(t^5-12)U^2-5(t^3-12)U+4(t-12)=0$, with $z=2(t^5-12)U-5(t^3-12)$. The verifier includes $U=0$ and both points at infinity. It computes Jacobian sums on a monic quintic after adjoining a branch root over a finite field. Multiplying by the odd part of the Jacobian order projects into the 2-primary subgroup. Write $\overline G_i$ for the projected generators. Since the global subgroup has odd index, a coefficient vector modulo $M=4$ or $8$ projects to a point in the coset $\sum c_i\overline G_i+\langle M\overline G_i\rangle$. The verifier keeps a vector only when that coset meets the projected reductions of the admissible points. The test leaves 24 classes modulo four and 1,024 lifts modulo eight. All 1,024 lifts also pass at 19 and 43. Ratio $12$ remains open.

Run `gp -q genus_two_ranks/verify_677_genus2_ranks.gp genus_two_ranks/verify_677_genus2_collision_classes.gp cusp_bounds/verify_677_ratio_twelve_local.gp supplementary/verify_677_ratio_twelve_dyadic.gp supplementary/verify_677_ratio_twelve_sieve.gp` from `src/verification`.

#### Higher congruence lifts at ratio $12$

At $29,43,101,953$ the integral-center tests leave 27,840 lifts modulo sixteen, 527,872 modulo 32, and 10,371,072 modulo 64. They all project to the same 960 classes modulo eight, out of the 1,024 entering the test. Every one of the 24 classes modulo four still has a lift.

For modulus $M$ in $\{16,32,64\}$, form the product of the projected Jacobian quotients used at the four primes. Lifts of an old vector $c$ are $c+8v$ with $v\in (\mathbb Z/(M/8))^6$. The verifier enumerates the image of $8v$ by repeatedly adding the six coordinate increments. Its size is only 8, 64 or 256, respectively. For each old vector, translate that image by the reduction of $c$ and count the image elements that pass all four tests. Each image element has $(M/8)^6$ divided by the image size preimages. The [verifier](../verification/supplementary/verify_677_ratio_twelve_lifts.gp) checks the counts and the reductions of the carry-compatible rational-center control described below. Append `supplementary/verify_677_ratio_twelve_lifts.gp` to the ratio-twelve command above.

#### Integral-center restrictions at 11 and 13 for ratio $12$

Both primes divide the sextic discriminant and have a double root, at $t_0=1$ modulo 11 and $t_0=-1$ modulo 13. For a finite slope outside the double-root disk, test the quadratic in $U=X^2$ modulo $p$, with $U$ limited to squares. In the double-root disk put $t=t_0+pu$ and divide its three coefficients $A=t^5-12$, $B=5(t^3-12)$ and $C=4(t-12)$ by $p$. The corresponding ordinate residue $v=z/p$ must be $2(A/p)U-B/p$ modulo $p$. These tests leave five abscissa disks modulo $p^2$ at each prime. The reciprocal chart covers all slopes of negative $p$-adic valuation.

The [bad-prime verifier](../verification/supplementary/verify_677_ratio_twelve_bad_primes.gp) checks that the local square class of $3t-\theta$ is constant on each retained disk by the valuation stability test used in the fake descent. On the reciprocal chart use $3-\theta/t$, which has scalar square class. At 11, all allowed disks reducing to $1$ give the nonzero image of mask 8, while every other disk gives the zero image of mask 17. At 13, both masks have the same nonzero image and require $t\equiv-1\pmod{13}$. This also forces $13\mid X+Y$. Since $F'(X)=5X^4-15X^2+4$ is a unit at both primes for every integer $X$, factoring the difference or sum gives

$$v_{13}(X+Y)=1+v_{13}(F(X)),\qquad
v_{11}(Y-X)=1+v_{11}(F(X))\quad\text{for mask 8}.$$

For mask 17, $Y-X$ is a unit at 11. If both centers are divisible by 11, $F(X)/X$ and $F(Y)/Y$ are units congruent to 4, which would force the excluded disk $t\equiv1$. If one center is a unit, the other permitted slope disks give the assertion directly.

The rational centers $(27/11,38/11)$ and $(21/13,-34/13)$ satisfy the exact product equation and pass the carry tests at 2 and 3. Their nonintegral denominators occur only at 11 and 13, respectively. The former fails the abscissa test at 11 with $u=9$. The latter fails the ordinate test at 13 with $(u,v)=(8,11)$. Its curve point is the hyperelliptic conjugate of the fourth basis point, so its vector is $(0,0,0,-1,0,1)$. It survives every good-prime integral-center test. The two controls explain why good-prime information alone has a persistent survivor even when the carry conditions are included.

Run `gp -q genus_two_ranks/verify_677_genus2_ranks.gp genus_two_ranks/verify_677_genus2_collision_classes.gp supplementary/verify_677_ratio_twelve_bad_primes.gp` from `src/verification`.

#### Rational local Jacobian quotients at 11 and 13

At each of these primes the reduction has a non-split ordinary node of thickness two. The quadratic $f(t_0+pu)/p^2$ has distinct roots modulo $p$, so completing the square at the node gives thickness two. On the normalization, the smooth curve $y^2=h(t)$ with $h(t)=\overline f(t)/(t-t_0)^2$ has 18 points, including two at infinity. Its non-split torus contributes $p+1$ and the single loop of thickness two contributes a component group of order two. The latter is rational over $\mathbb F_p$, so Lang's theorem gives the finite reduction orders $18(p+1)\cdot2=432,504$ at 11 and 13. The formal subgroup is pro-$p$. [Raynaud's graph formula](https://omid.amini.perso.math.cnrs.fr/Publications/hmmcI.pdf) · [Bruin–Stoll, §5](https://www.mathe2.uni-bayreuth.de/stoll/papers/MWsieve.pdf)

The sextic has unramified factors of degrees $(2,4)$ at 11 and $(1,1,4)$ at 13. Stoll's local formula gives $\dim J(\mathbb Q_p)[2]=1$ and injectivity of the fake descent on $J(\mathbb Q_p)/2J(\mathbb Q_p)$ in both cases. Thus the 2-primary quotients are cyclic of orders 16 and 8. Normalize the cyclic coordinate by assigning $1$ to the fourth basis element, whose fake descent is nonzero at both primes. [Stoll, Lemmas 5.2, 5.7 and 5.8](https://www.impan.pl/shop/publication/transaction/download/product/83397)

The [verifier](../verification/supplementary/verify_677_ratio_twelve_local_quotients.gp) works in the unramified quartic extension. It lifts all six branch roots, uses a simple root to pass to a monic quintic and performs the tangent-and-square-root halving calculation. To descend a half, add each of the 16 geometric 2-torsion classes to it. Apply the Frobenius lift to its Mumford coefficients and return to the original odd-degree chart by the fractional linear change of abscissa. A certified nonzero difference in a normalized coefficient rules out a rational half. When the rational Kummer class was zero, exactly two rational halves exist and the verifier identifies them as the only two candidates remaining. This uses the rational local fields even though the group operations take place over their splitting extensions.

To compute a cyclic coordinate, read its lowest bit from the rational fake descent, subtract the fourth generator when that bit is one, and divide by two by taking a rational half. Repeat to read the remaining bits. The two choices of half differ by the unique local point of order two and give the same remaining bits. The verifier uses translates by multiples of the quotient order to stay in the generic Mumford chart. To evaluate the rational fake descent on a half, transform its monic quadratic back to the sextic chart and evaluate at $\theta/3$ with a certified square class at each factor.

The allowed center disks are the ordinary, blown-up and reciprocal disks from the integral-center test. They are smooth charts, and two points reducing in the same disk differ by a formal Jacobian element, so one representative per disk suffices. The verifier obtains the following rows.

| Prime | Order | Images of the six basis elements | Images of the allowed disks |
| ---: | ---: | --- | --- |
| 11 | 16 | $(14,4,14,1,10,14)$ | $0,1,2,4,5,9,10,12,13,14$ |
| 13 | 8 | $(4,4,4,1,1,2)$ | $0,1,2,4,5,6$ |

Combining the two cyclic quotients with the four good primes leaves 4,374,528 classes modulo 64, with 480 projections modulo eight and 12 projections modulo four. The nonintegral control with denominator 13 still has the same cyclic coordinate as an admissible disk at each prime. Its image at 13 is $2-1=1$, and its image at 11 is $14-1=13$. The archimedean argument below excludes this ratio for equal LCMs.

The verifier also certifies that the basis subgroup has index coprime to $3,5,7,11$. For each prime $q$ it uses six cyclic reduction homomorphisms to show independence modulo $qJ(\mathbb Q)$, as in the ratio-four index check. The witness primes are $(17,37,47,53,59,67)$ for $3$, $(31,47,103,109,137,157)$ for $5$, $(17,29,79,97,101,127)$ for $7$, and $(7,37,83,103,113,131)$ for $11$. This makes additional odd-primary congruences available.

Append `supplementary/verify_677_ratio_twelve_bad_primes.gp supplementary/verify_677_ratio_twelve_local_quotients.gp` to the higher-lift command above.

#### Local restrictions at ratios $6$ and $3/2$

Both ratios also force $3\mid X$ and $3\nmid Y$. The chart $w=1/(3t)$, $v=z/(3t^3)$ reduces to $v^2=1+2w$ in both cases. Its three smooth residue disks are $(0,1),(0,-1),(1,0)$. The same ramified-quadratic halving calculation as at ratio $12$ leaves 128 of 512 candidate vectors at ratio $6$ and 32 of 128 at ratio $3/2$.

The integral-center test on the projected Jacobian gives a further restriction at the good prime 37 for ratio $6$, leaving 96 classes modulo four. All 96 pass the test at 47. Modulo eight, these 96 classes have 6,144 lifts before the good-prime restrictions. The test at 37 leaves 2,816, and at 47 leaves 2,464. For ratio $3/2$, the test at 13 leaves 20 classes modulo four and the test at 19 leaves 18. All 18 pass at 89. The corresponding 576 lifts modulo eight all pass at 13, and 544 pass at both 19 and 89. The remaining lifts still represent every surviving class modulo four for both ratios.

The [verifier](../verification/supplementary/verify_677_reciprocal_ratios.gp) certifies each Jacobian order by counting points over the residue field and its quadratic extension. It also checks at each good prime that the overlaps with starts $(0,1)$ for ratio $6$ and $(9,10)$ for ratio $3/2$ match surviving local cosets. The archimedean arguments below show that both ratios have only overlapping positive product solutions.

Run `gp -q genus_two_ranks/verify_677_genus2_ranks.gp genus_two_ranks/verify_677_genus2_collision_classes.gp supplementary/verify_677_reciprocal_ratios.gp` from `src/verification`.

#### The 3-adic quotient stabilizes modulo four when $v_3(ab)=1$

For the ratios $3,6,12,3/2$, the 2-primary torsion of $J(\mathbb Q_3)$ has exponent dividing four. In particular $4J(\mathbb Q_3)=8J(\mathbb Q_3)$, so passing to a higher power of two at 3 gives the same local quotient.

In fact set $h=f/3$ and let $J_0$ be the Jacobian of $u^2=h(t)$. The hypothesis $v_3(ab)=1$ gives $h(t)\equiv (ab/3)t(t^2-1)^2\bmod3$. The two nodes are at $t=\pm1$, and $h(\pm1)=3(a\mp b)^2$ has valuation one at both nodes. In the local ring of the ambient chart the equation therefore has a nonzero term of degree one in the uniformizer. The total space is regular there, so the two ordinary nodes have thickness one. The reciprocal chart is smooth at infinity because the linear coefficient of $t^6h(1/t)$ is a unit. The special fibre has rational normalization and the two loops of its geometric dual graph come from its two nodes.

Over $K=\mathbb Q_3(\sqrt3)$ these loops have thickness two. Resolving the nodes inserts one component in each loop, so the reduced Laplacian of the resulting graph is diagonal with entries $2,2$. Raynaud's theorem gives geometric component group $(\mathbb Z/2)^2$. The identity component of the semistable Néron model commutes with base change. Since $K/\mathbb Q_3$ is totally ramified, its nontrivial automorphism acts trivially on the special fibre of that identity component. [Raynaud's graph formula](https://omid.amini.perso.math.cnrs.fr/Publications/hmmcI.pdf) · [Semistable base change, BLR §7.4](https://www.math.stonybrook.edu/~kamenova/homepage_files/Bosch_Raynaud_Neron_Model_tc.pdf)

The change $u=z/\sqrt3$ identifies $J(\mathbb Q_3)$ with the subgroup of $J_0(K)$ on which the nontrivial automorphism acts by negation. If $D$ in that subgroup has 2-power order, then $2D$ lies in the identity component by the graph calculation. Its reduction equals its own negative, so $4D$ lies in the formal subgroup. That subgroup is pro-3 and has no nonzero 2-power torsion. Finally, a compact abelian group with an open pro-3 subgroup has quotient by $2^j$ determined by its finite 2-primary torsion, which proves the stated equality.

#### Integral model and affine Chabauty conditions

On each of the six curves, write $U=(5(at^3-b)+z)/(2(at^5-b))$ as before, and put $V=tU$ and $W=t^2U$. A point from integral centers contributes $(U,V,W)=(X^2,XY,Y^2)$. The common boundary of these functions consists of one point over each root of $at^5-b$, namely where $z=5(at^3-b)$. The numerator is nonzero there and the denominator has a simple zero. At the two points with $t=\infty$, $U$ vanishes to order two, so $V$ and $W$ are regular there. The boundary divisor $D$ is therefore one closed point of degree five. For ratios other than $4$, irreducibility follows by Eisenstein at a prime with valuation one in $b$. At ratio $4$, if $\alpha^5=4$, then $(\alpha^3/2)^5=2$, so the degree is again five. The boundary has one real point and two conjugate pairs of complex points.

The map to projective space given by $[1:U:V:W]$ is birational onto its image since $t=V/U$ and $z=2(at^5-b)U-5(at^3-b)$. Its boundary lies in the hyperplane where the first coordinate is zero. Take the scheme-theoretic closure of this image in projective space over $\mathbb Z$, and pass to a regular projective model by normalization and desingularization. Each integral triple gives a section of the projective image over $\mathbb Z$ in the chart with first coordinate 1. Its lift to the regular model via properness still avoids the closure of $D$, which maps into the hyperplane at infinity. Thus integer centers give integral points on the punctured genus-two model with $S$ empty. [Lipman, Desingularization of two-dimensional schemes](https://annals.math.princeton.edu/1978/107-2/p02)

For this model the linear affine Chabauty inequality is $r<g+\#|D|+n_2(D)-1=4$, which fails at all six ranks. The unconditional variant of the depth-two criterion adds the Picard term $\rho_f\ge1$, so it applies to the ratios $2$ and $3$. This gives finite $p$-adic loci for suitable primes. The functions and their zeros still need to be computed to exclude either ratio. [Leonhardt, Lüdtke and Müller, Theorem A and Remark 1.4](https://arxiv.org/abs/2301.11193) · [Leonhardt and Lüdtke, Affine Chabauty I](https://arxiv.org/abs/2511.15949)

At ratio $2$, put $A=t^5-2$ and $B=5(t^3-2)$. A basis of logarithmic differentials consists of $dt/z$, $t\,dt/z$, and $t^j(z+B)\,dt/(Az)$ for $0\le j\le3$. In the last four forms, $(z+B)/A=2U$ vanishes to order two at either infinity, and $dt/z$ vanishes to order one there. At a simple zero of $z$, $dt/z$ is regular. The only poles are at the cusps $(\theta,B(\theta))$ with $A(\theta)=0$, where the residues are $2\theta^j/A'(\theta)$. The residue classes span the four-dimensional trace-zero subspace of $\mathbb Q(\theta)$. The prime 11 gives smooth reduction of the curve and an étale irreducible cusp divisor. The overlap with starts $(4,5)$ lifts to $(t,z)=(8/7,-822/343)$ in the disk $(9,7)$ modulo 11, with uniformizer $t-8/7$. The [input verifier](../verification/supplementary/verify_677_ratio_two_affine_input.gp) checks these data. Run `gp -q genus_two_ranks/verify_677_genus2_ranks.gp genus_two_ranks/verify_677_genus2_collision_classes.gp supplementary/verify_677_ratio_two_affine_input.gp`.

For this rank-four curve the dimension defect of the linear method is zero. The depth-two quotient in §5 adds the polarization, whose Tate-twisted coordinate has local finite cohomology dimension one and global finite cohomology dimension zero. The missing input is the explicit comparison between this local coordinate and its global localization on the Mordell–Weil and cusp-unit data, with the offset for the chosen reduction type. The algorithm in *Affine Chabauty II* computes single logarithmic integrals and their constants. The polarization coordinate requires the depth-two calculation. For a first check at 11, compute the equation for the reduction type of the overlap with base point $(8/7,-822/343)$, verify its value there is zero, and certify a nonzero coefficient in its expansion in $t-8/7$. The input verifier does not evaluate the depth-two equation. [Leonhardt, Lüdtke and Müller, §5 and Remark 1.4](https://arxiv.org/html/2301.11193v2) · [Leonhardt and Lüdtke, Affine Chabauty II, Theorem A](https://arxiv.org/html/2602.05643v2)

<a id="effective-finiteness-for-the-five-open-ratios"></a>

#### Effective finiteness for five length-five ratios

For each of the five length-five ratios $2,4,6,12,3/2$, the certified Jacobian rank gives an effectively computable upper bound on the earlier start. The argument applies to all positive integral centers satisfying the block-product equation for that ratio. It uses an archimedean logarithm at the real cusp and requires no projective or affine Chabauty rank inequality. The case-specific certificates below give a numerical cutoff for each ratio. [Bertrand, Proposition 8 and its corollary](https://www.numdam.org/article/SB_1985-1986__28__21_0.pdf) · [Philippon–Waldschmidt, Theorem 2.1 and §9(d)](https://webusers.imj-prg.fr/~michel.waldschmidt/articles/pdf/ProjectEuclid/IllinoisJM32-1988.pdf)

Put $\alpha=(b/a)^{1/5}$, $A(s)=as^5-b$, $B(s)=5(as^3-b)$ and $C(s)=4(as-b)$. For a product solution with $Y>X\ge32$, the factors $1-X^{-2}$ and $1-4X^{-2}$ in $F(X)/X^5$ are increasing, so $1<t=Y/X<\alpha<2$. The quadratic equation in $X^2$ gives

$$0<b-at^5\le 5b/X^2,\qquad 0<\alpha-t\le b/(aX^2),\qquad z=B(t)-2C(t)/X^2.$$

Here $C(t)<0$ and the second inequality uses the lower bound $5$ on the derivative of $s^5$ for $s\ge1$. For $t\le s\le\alpha$ we have $|B(s)|>b/2$, since $(14/13)^5<3/2\le b/a$ and $5(1-(13/14)^2)>1/2$. Also $|A(s)|\le5b/X^2$ and $|C(s)|\le4b$. Thus $f(s)=B(s)^2-4A(s)C(s)>b^2/9$ on the interval, using $1/4-80/32^2>1/9$. The formula for $z$ makes it negative. With $P=(t,z)$ and $Q=(\alpha,B(\alpha))$ the path from $Q$ to $P$ follows the negative square-root branch. Its first Abelian logarithm coordinate in the basis $dt/z,t\,dt/z$ satisfies

$$0<\left|\int_Q^P\frac{dt}{z}\right|\le 3/(aX^2).$$

Write $D=[P-\infty_+]$. In the Cassels–Flynn coordinates for the Kummer surface, its point is

$$\kappa(D)=(0:1:t:16ab t^2+18a^2 t^3+6az).$$

Indeed represent the degree-zero class by $P+\infty_- -(\infty_++\infty_-)$. For two finite points the first three coordinates are $1,t+s,ts$ and the last is $(F_0(t,s)-2zv)/(t-s)^2$, with $F_0$ the symmetric Cassels–Flynn polynomial and $v$ the second ordinate. The coefficient of $s^3$ in $F_0(t,s)$ is $16ab t^2+18a^2t^3$. Divide the projective coordinates by $s$ and use $v/s^3\to-3a$. Since $zX^3$ is an integer, $|z|\le 6b$ and $t<2$, clearing denominators gives $h_K(D)\le3\log X+\log(100ab+144a^2)$. [Müller, §2](https://www.cambridge.org/core/journals/lms-journal-of-computation-and-mathematics/article/explicit-kummer-surface-formulas-for-arbitrary-characteristic/51A7AF09E4027D9B07369E9EEAB02AC5)

Let $L$ be the subgroup generated by the $r$ independent classes in the rank certificate, including the difference of the two infinities. Its index $I$ in $J(\mathbb Q)$ is finite. To see that an upper bound on $I$ is effective, use a computable bound $c$ on $|h_K-\widehat h|$, where $\widehat h$ is the canonical height for the Kummer polarization. Choose an integer $m$ strictly greater than the number of Kummer points of height at most $c+1$, for example by counting all coordinate vectors in the corresponding box in $\mathbb Z^4$. If a non-torsion point $E$ had $\widehat h(E)\le m^{-2}$, then $\kappa(jE)$ for $1\le j\le m$ would all have height at most $c+1$, because $\widehat h(jE)=j^2\widehat h(E)$. These points are distinct since equality of Kummer images would give $jE=\pm j'E$. Thus the minimum nonzero height exceeds $m^{-2}$. Disjoint balls of half the resulting minimum length give a lower bound on the covolume. Hadamard's inequality gives an upper bound on the covolume of $L$ from the known generator heights. The quotient of the covolumes bounds the index modulo torsion. Two good primes with distinct characteristics bound the order of the torsion by the product of their Jacobian orders, using injectivity of prime-to-characteristic torsion under reduction. [Stoll, Theorem 4](https://matwbn.icm.edu.pl/ksiazki/aa/aa90/aa9026.pdf) · [Müller–Stoll, §§12 and 14](https://mathe2.uni-bayreuth.de/stoll/papers/g2heights-revision2.pdf)

Write $ID=\sum_{i=1}^r m_iG_i$ in the known generators. The smallest eigenvalue of their positive definite canonical height pairing has an effective positive lower bound by certified height approximation. Together with the bound on $h_K(D)$ and the index, this gives $|m_i|\le c_1\sqrt{1+\log X}$ for an effective $c_1$. Fix complex logarithms of the generators and of $[Q-\infty_+]$, and fix a basis of the four periods of $J(\mathbb C)$. The scaled path integral $I\int_Q^P (dt/z,t\,dt/z)$ is the sum of the fixed generator logarithms with coefficients $m_i$, minus $I$ times the fixed cusp logarithm, modulo the period lattice. The four integer period coefficients in this equality have size $O(\sqrt{1+\log X})$, by applying the inverse real period matrix to the difference of these two logarithm vectors. Fixed periods and logarithms have computable enclosures by integrating the algebraic differentials, and the period matrix is invertible as a real matrix.

Apply Philippon–Waldschmidt to the first coordinate of this linear form on $\mathbb G_a\times J^{r+5}$, with zero coefficient on the additive factor. The complex exponentials are the fixed generator classes, the cusp class over $\mathbb Q(\alpha)$, and the identity for each period. The subgroup hypothesis follows from the nonzero first coordinate, since any vector in a tangent space contained in the kernel of the form would evaluate to zero. The theorem gives an effective lower bound $\log |I\int_Q^P dt/z|>-c_2(\log B_0)^{2r+11}$ with $B_0=c_3\sqrt{1+\log X}$ enlarged to cover the fixed parameters. Comparing it with the upper bound yields

$$2\log X<\log(3I/a)+c_2\bigl(\log(c_3\sqrt{1+\log X})\bigr)^{2r+11}.$$

For an explicit expression in these constants, put $p_0=2r+11$ and take $I_0\ge I$. For $s\ge1$, the inequality $\log s\le p_0s^{1/p_0}$ gives

$$\bigl(\log(c_3s)\bigr)^{p_0}\le 2^{p_0-1}\bigl((\log c_3)^{p_0}+p_0^{p_0}s\bigr).$$

Set $K=\max(1,\log(3I_0/a))+2^{p_0-1}c_2((\log c_3)^{p_0}+p_0^{p_0})$. With $s=\sqrt{1+\log X}$, the preceding inequality implies $2\log X<K\sqrt{1+\log X}$, hence $\log X<K^2/2$ for $X\ge32$. The case-specific lattice bounds below bring the cutoffs within the exact centered search range. [Philippon–Waldschmidt, Theorem 2.1 and §9(d)](https://webusers.imj-prg.fr/~michel.waldschmidt/articles/pdf/ProjectEuclid/IllinoisJM32-1988.pdf)

#### Certified height data for ratio $4$

Use base-two logarithmic heights in this section. In the [height verifier](../verification/cusp_bounds/verify_677_ratio_four_height.gp), the specialized Kummer quartic and the four duplication forms $\delta_i$ are those of Flynn. For each coordinate $k_j$, linear algebra over $\mathbb Q$ expresses $dk_j^8$ as a degree-eight combination of the five quartics, with a common denominator cleared by $d$. The verifier checks the coefficient identities, that the maximum over $j$ of the total coefficient norm of the four duplication multipliers is less than $2^{177}$, and that the maximum coefficient norm of a duplication form is less than $2^{36}$. For primitive integral Kummer coordinates, the common divisor of the doubled coordinates divides $d$ by the identities. Taking $|k_j|=\|k\|_\infty$ gives $|d|\|k\|_\infty^8\le2^{177}\|k\|_\infty^4\|\delta(k)\|_\infty$. Telescoping the duplication errors gives

$$h_K(P)-59\le \widehat h(P)\le h_K(P)+12.$$

The verifier checks the duplication formulas on the five enlarged generators by independent Cantor arithmetic. The columns of the unimodular matrix $U$ give the new generators in that basis.

$$U=\begin{pmatrix}
-1&0&-1&2&-6\\
0&0&0&0&1\\
0&1&-1&1&-1\\
-1&2&-4&3&-6\\
1&-1&2&-2&4
\end{pmatrix}.$$

For each generator and each pairwise sum, compute the primitive Kummer coordinates after six doublings. If their maximum absolute coordinate has binary logarithm in $[e,e+1]$, the canonical height lies in $[(e-59)/4^6,(e+13)/4^6]$. The resulting interval height pairing is bounded below by $(1/4)\operatorname{Id}$ as a quadratic form. The verifier subtracts the maximum absolute row-sum error from the midpoint matrix and checks positive definiteness by leading principal minors. The generator heights are less than $1,2,2,2,2$, respectively, so the subgroup covolume is less than $4$. Reduction at $7$ and $19$ gives orders $143$ and $478$ and proves that $J(\mathbb Q)$ has trivial torsion. [Flynn's Kummer equations and duplication forms](https://people.maths.ox.ac.uk/flynn/genus2/kummer/)

For a potential product solution $\widehat h(D)\le 3\log_2 X+22$. The coefficient bound in the new basis becomes $|m_i|\le 2I\sqrt{3\log_2 X+22}$. The index satisfies $I<2^{938}$. In fact, the nonzero Kummer quartic has at most $4(2^{61}+1)^3<2^{186}$ integral zeros in the coordinate box for height at most $60$. The grid bound follows by induction on the number of variables: if a polynomial of total degree $d$ has degree $j$ in the last variable, its leading coefficient has degree at most $d-j$ and defines the exceptional fibers, while each other fiber has at most $j$ zeros. If $\widehat h(E)\le 2^{-372}$, the points $\kappa(jE)$ for $1\le j\le 2^{186}$ would be distinct and lie in this box, by $h_K-\widehat h\le59$. The shortest nonzero vector of the full height lattice therefore has length greater than $2^{-186}$. Disjoint open balls of radius $2^{-187}$ bound the covolume below by the volume of a cube of side $2^{-186}/\sqrt5$. Dividing the subgroup covolume bound by this volume gives $I<4\cdot5^{5/2}2^{930}<2^{938}$.

The verifier also certifies six root disks by Rouché's theorem. All roots lie inside $|t|<7$, and their projections under $t\mapsto\operatorname{Re}t+\operatorname{Im}t$ have consecutive gaps greater than $1/2$. Join the roots by straight segments in this projection order. The lifts of the first four segments to the double cover are closed cycles. Consecutive cycles meet transversely once at their shared branch point, and nonconsecutive cycles are disjoint. Their intersection matrix has determinant one, so they give an integral homology basis.

On a segment $t=r_j+u(r_{j+1}-r_j)$, with $0\le u\le1$, the four other roots stay at least $1/(2\sqrt2)$ away by the projection gaps. The two endpoint factors in $|f(t)|^{1/2}$ cancel the factor $|r_{j+1}-r_j|$ in $|dt|$ and leave $(u(1-u))^{1/2}$. Thus the period of $dt/z$ around the cycle has modulus at most $16\pi/3<17$. For $t\,dt/z$ the corresponding bound is $7\cdot17<120$.

Let $M$ be the real $4\times4$ matrix whose columns are the real and imaginary parts of the two period coordinates. By the Riemann bilinear relation $|\det M|$ is the determinant of the Hermitian form $\frac{i}{2}\int_C \omega\wedge\bar\omega$ on the two differentials. Its eigenvalues exceed $3/481$. Indeed the integral for the form $\omega=(c_1+c_2t)\,dt/z$ over the two sheets above $|t|\le1$ is at least

$$\frac{2}{481}\int_{|t|\le1}|c_1+c_2t|^2\,dA(t)
=\frac{2\pi}{481}(|c_1|^2+|c_2|^2/2),$$

since $|f(t)|\le481$ on that disk. Hence $|\det M|>9/481^2$. Cofactor bounds give $\|M^{-1}\|_\infty<2^{40}$. Choose the fixed logarithms in the centered fundamental parallelepiped, so their real and imaginary coordinates are bounded by 240. The scaled path integral has real coordinates bounded by $I$ for $X\ge32$. Combining these estimates shows that each period coefficient is at most $2^{52} I\sqrt{3\log_2 X+22}$ in absolute value. The next two sections use these estimates to compute a numerical cutoff.

Run `gp -q genus_two_ranks/verify_677_genus2_ranks.gp genus_two_ranks/verify_677_genus2_collision_classes.gp cusp_bounds/verify_677_ratio_four_local.gp cusp_bounds/verify_677_ratio_four_height.gp` from `src/verification`.

#### Algebraic inputs for the ratio-four logarithm bound

Use the field $K=\mathbb Q(\alpha)$ in Vogler's Theorem 1.6. In §8.6 the tangent coordinates $z_1,z_2$ are integrals of $dt/z$ and $t\,dt/z$. The form selecting the first coordinate therefore uses integer coefficients in the same basis as the certified periods. Chapter 7 gives $h(J)=h(1,144,64,0,-200,0,64,9)=\log 200$ and includes the derivative and addition-law coefficient bounds. Here $\log$ is natural and $h_K$ and $\widehat h_K$ retain the preceding binary normalization. [Vogler, Theorem 1.6 and Chapters 7–8](https://drum.lib.umd.edu/bitstreams/9cc248bf-3e1d-438e-be4c-07b1547ed3a9/download)

Write $h_{\rm F}$ for the projective height in Flynn's sixteen coordinates $X_0,\ldots,X_{15}$ and let $[1,s,p,k]$ be the Kummer coordinates on the chart of two distinct finite abscissae $a,c$, where $s=a+c$ and $p=ac$. The ten even Flynn coordinates span the quadratic monomials in $1,s,p,k$. In particular $2X_4=sk-64+200p-64p^2$ and $X_{15}=s^2-4p$. Expressing the ten quadratic monomials as integer linear combinations of the sixteen coordinates uses coefficient sums at most $330$.

For the six odd coordinates, write $X_i=(R(a,c,k)b-R(c,a,k)d)/(a-c)$, where $b^2=f(a)$ and $d^2=f(c)$. In order $i=1,2,6,7,8,9$, the polynomials $R$ are
$$kc-18pc^3-64pc^2,\quad k+(200-64p)c-(128+18s)c^3,\quad c^3,\quad c^2,\quad c,\quad 1.$$
Set $\Delta=(a-c)^2$ and $F_0=288+64s-200sp+64sp^2+18p^3$. Substitute $2bd=F_0-\Delta k$ in the square of $X_i$. The verifier then expresses these squares as quartics in $[1,s,p,k]$ by reducing modulo $\Delta k^2-2F_0k+(F_0^2-4f(a)f(c))/\Delta$. Multiplying all sixteen square forms by $576$ clears their denominators and gives coefficient sums less than $2^{33}$.

Each quartic can be written as a quadratic in the ten quadratic Kummer monomials, hence a quadratic in the even $X_i$. This gives a homogeneous identity for $X_i^2$ on the whole Jacobian and shows that the even coordinates cannot vanish simultaneously. Conversely the even square forms cannot all vanish on the Kummer surface since the even coordinate change on the quadratic monomials is invertible. The two projective coordinate maps therefore have no base points. The standard height bounds for their integer forms give
$$2(\log 2)h_K\le h_{\rm F}+9\log 2,\qquad h_{\rm F}\le 2(\log 2)h_K+(33/2)\log 2.$$
Taking the limits along powers of two gives $\widehat h_{\rm F}=2(\log 2)\widehat h_K$. The inequality $h_K-\widehat h_K\le59$ then gives $h_{\rm F}-\widehat h_{\rm F}<135\log 2$, so Vogler's constant $\hbar$ can be taken as $135$. The five reduced generators have $\widehat h_{\rm F}<4\log 2$. The primitive Kummer coordinates of the original enlarged generators have magnitudes less than $2^{23}$, as checked in the verifier. Thus these generators have $\widehat h_{\rm F}<70\log 2<64$. The period terms have canonical height zero. [Flynn, Definition 1.1](https://people.maths.ox.ac.uk/~flynn/arts/art2.pdf) · [Vogler, §8.2](https://drum.lib.umd.edu/bitstreams/9cc248bf-3e1d-438e-be4c-07b1547ed3a9/download)

To bound the cusp height, put $S=[Q-\infty_+]$ and $R=[2Q-\infty_+-\infty_-]$, so $2S=R+G_5$. The Kummer formula at coincident abscissae is the limit of the two-point formula on the same branch. With $F=f(\alpha)$ and $T=-400\alpha+384\alpha^3+81\alpha^4$, it gives
$$\kappa(R)=[4F:8\alpha F:4\alpha^2 F:f'(\alpha)^2-4FT].$$
These coordinates are algebraic integers. Substitution in $\mathbb Z[\alpha]$ and the bound $|\sigma(\alpha)|<2$ at every embedding give $h_K(R)<29$. Also $\kappa(G_5)=[0:0:9:1024]$. The upper comparison $\widehat h_K\le h_K+12$ holds over $K$, since the same integral duplication forms bound the height at every place. Thus $\widehat h_K(R)<41$, $\widehat h_K(G_5)\le22$, and the height-pairing inequality gives $\widehat h_K(S)<(41+22)/2$. All the fixed canonical heights in Theorem 1.6 are consequently less than $64$. [Vogler, Lemma 9.3](https://drum.lib.umd.edu/bitstreams/9cc248bf-3e1d-438e-be4c-07b1547ed3a9/download)

#### Real logarithms and the two relevant periods

Keep the chain of four cycles used in the period estimate. Let $r_1,r_2$ be the real roots and let $r_3,r_4$ and $r_5,r_6$ be the conjugate pairs, in the same projection order. The first period is purely imaginary because the polynomial is negative between $r_1$ and $r_2$. The third period is also purely imaginary. On the straight segment from $r_3$ to $r_4$, choose the square root real at its midpoint, where the polynomial is positive. Conjugation preserves the branch and reverses the path. These statements hold for both differential coordinates. Denote the four complex periods by $\pi_1,\ldots,\pi_4$ and put $p=\operatorname{Re}\pi_2$, $q=\operatorname{Re}\pi_4$.

All five original enlarged generators and the cusp class have real logarithms obtained by paths in the real locus. For $t\ge r_2$, define the two-component tail
$$R(t)=\int_t^\infty\frac{(1,v)^T\,dv}{\sqrt{f(v)}}.$$
For $t\le r_1$, define $L(t)=\int_{-\infty}^t (1,v)^T\,dv/\sqrt{f(v)}$. The positive-ordinate generator at a right-hand abscissa has log $-R(t)$, and the positive-ordinate generator at a left-hand abscissa has log $L(t)-2L(r_1)$. Here $\infty_+$ is on the positive sheet to the right and the negative sheet to the left. The infinity difference has log $-2R(r_2)$ and the cusp, which has negative ordinate, has log $R(\alpha)-2R(r_2)$.

Each coordinate of these logs has magnitude less than $512$. On either half-line, the four nonreal roots contribute factors with absolute imaginary parts greater than $1/2,1/2,1/4,1/4$, and the other real root is at least $4$ away. Up to $|t|=14$ this gives $\sqrt{f(t)}\ge(3/4)\sqrt{|t-r_i|}$. The integral of $1/\sqrt{f(t)}$ in this part is at most $(8/3)\sqrt{21}<13$. For the second coordinate multiply by $14$. For $|t|\ge14$, use $\sqrt{f(t)}\ge3(|t|/2)^3$, giving tails of magnitude less than one in either coordinate. The paths for our logs cover each half-line at most twice.

Let $g_i$ be these real logarithms in enlarged basis order and $g_S$ the cusp logarithm. If $ID=\sum a_iG_i$ in the original enlarged basis, the row sums of the change-of-basis matrix above give $|a_i|\le32I\sqrt{3\log_2 X+22}$. Applying $M^{-1}$ to the real vector $I\int_Q^P\omega-\sum_i a_i g_i+I g_S$ gives integer period coefficients $k_j$, each of magnitude less than $2^{57} I\sqrt{3\log_2 X+22}$. Indeed the real vector has sup norm at most $(1+5\cdot32\cdot512+512)I\sqrt{3\log_2 X+22}<2^{17}I\sqrt{3\log_2 X+22}$.

Taking real parts now gives
$$I\int_Q^P\omega=\sum_i a_i g_i-Ig_S+k_2p+k_4q.$$
Both $2p$ and $2q$ are periods because the lattice is invariant under complex conjugation. Doubling the identity on real parts therefore expresses the first coordinate of $2I\int_Q^P\omega$ as a linear form in eight fixed logarithms. All eight are in the same algebraic tangent basis as before. The integer coefficients are $2a_i,-2I,k_2,k_4$ and the two period logarithms exponentiate to the identity.

#### A numerical cutoff at ratio four

Let $\mathcal H$ denote the Hermitian matrix $\frac{i}{2}\int_C\omega\wedge\overline\omega^{\,T}$ for the column of differentials $\omega=(dt/z,t\,dt/z)^T$. In a symplectic period basis with matrices $A,B$ and $\Omega=A^{-1}B$, the bilinear relation gives $\mathcal H=A(\operatorname{Im}\Omega)A^*$. By Appell–Humbert, a base-point-free coordinate system for a line bundle of numerical class $m\Theta$ has an entire lift $U$ on $\mathbb C^2$ for which
$$\log\|U(u)\|_\infty-\frac{m\pi}{2}u^*\mathcal H^{-1}u$$
is lattice-periodic. Indeed the Appell–Humbert Hermitian form is $m$ times the principal form with matrix $\mathcal H^{-1}$ in these coordinates. The multiplier at a lattice vector has absolute value equal to the exponential of the change in the displayed quadratic, since the semicharacter has modulus one. This also applies to any translate of the line bundle. The periodic function is bounded because the lift has no common zero. [Chai, Appell–Humbert and theta functions, Theorems 4.1 and 5.3](https://www2.math.upenn.edu/~chai/papers_pdf/riemann_combined_v2.pdf)

Use this lift for the Kummer coordinates with $m=2$, normalized by $K(0)=(0,0,0,1)$. Write $q(u)=\pi u^*\mathcal H^{-1}u$ and $v(u)=\log\|K(u)\|_\infty-q(u)$. The four Kummer duplication forms $\delta$ of degree four give $\delta(K(u))=\lambda(u)K(2u)$ for an entire nowhere-zero function $\lambda$. The homogeneous Bézout identities used for the height bound and the coefficient sums of the forms give
$$2^{-177}\|K(u)\|_\infty^4\le\|\delta(K(u))\|_\infty\le2^{36}\|K(u)\|_\infty^4.$$
Since $q(2u)=4q(u)$ and $v$ is bounded, these inequalities bound $|\lambda(u)|$ above on all of $\mathbb C^2$. Thus $\lambda$ is constant, and $\delta(K(0))=K(0)$ gives $\lambda=1$. Telescoping $v(2u)-4v(u)$ with weights $4^{-j-1}$ gives
$$-12\log 2\le v(u)\le59\log 2.$$
The same homogeneous identities give $h_K-\widehat h_K\le59$ over any number field. At nonarchimedean places the integral identities give the same local lower bound with the factor $|d|_v$ and no coefficient loss. The factor $d$ then cancels in the height by the product formula.

The Flynn coordinate line bundle has class $4\Theta$ since the quadratic Kummer monomials are a base-point-free linear projection of that embedding. Take its Appell–Humbert lift $X$ with $X(0)=(1,0,\ldots,0)$. The linear projection of $X(u)$ to the quadratic Kummer monomials is identically the degree-two Veronese vector of $K(u)$. The two lifts agree projectively and their ratio is entire and nowhere zero. Their log norms after subtracting $2q(u)$ are bounded, so the ratio is constant, and the coordinate $X_0(0)$ fixes it at one. The archimedean coefficient bounds of the preceding section now give
$$2q(u)-33\log 2\le\log\|X(u)\|_\infty\le2q(u)+135\log 2.$$
The certified Hodge lower bound $\mathcal H\succ(3/481)\operatorname{Id}$ implies $2q(u)<1024\|u\|_2^2$ for $u\ne0$. Multiplying the entire lift by $e^{33}$ gives the constant lower bound $H^-=0$ and permits the upper constants $A^+=4096$, $B^+=0$, $C^+=168$ in Vogler's theorem. The projective coordinates and algebraic tangent basis are unchanged.

Take $E=e$, $D=5$, and $\log V_i=2^{36}$ for all eight factors of the doubled real form. The fixed logarithms have Euclidean norm at most $960$ and their canonical heights are less than $64$. These estimates satisfy the three inequalities for $V_i$ in Theorem 1.6, even if the denominators on the right are dropped. For each $X\ge32$, choose
$$\log B=2048+\log(1+\log X).$$
Every coefficient of the linear form has magnitude at most $2^{995}\sqrt{3\log_2 X+22}$, using the index bound. Since $3\log_2 X+22\le32(1+\log X)$, this choice of $B$ bounds the coefficient heights. It also gives $\log\log B\ge\log 2048$, which dominates $1,1/5,(36/5)\log 2,\log 200$ and $\hbar/(17!2^{32})$.

At eight factors, Vogler gives $C_1\le4.6\cdot10^{1448}<2^{4820}$. The total prefactor, including $5^{34}$ and $\prod_i(\log V_i)^2$, is less than $2^{5500}$. With the doubled cusp-integral upper bound this yields
$$2\log X<\log(6I)+2^{5500}(\log B)(\log\log B)^{17}.$$
If $x=\log X\ge2^{5600}$, then $t=\log x\ge2800$ and $\log B\le2049+t<2t$. The function $2t(\log(2t))^{17}e^{-t}$ decreases for $t\ge2800$, by its logarithmic derivative. At $x=2^{5600}$, $2t<2^{14}$ and $\log(2t)<2^4$, so the second term divided by $x$ is at most $2^{5582-5600}$. Also $\log(6I)<941$. The displayed inequality is therefore impossible in this range.

Every positive ratio-four solution has $X<2^{2^{5601}}$, including the small values $X<32$. At $X\ge32$ the five enlarged-basis coefficients have magnitude less than $2^{3745}$. This gives a finite numerical upper bound on the earlier start $n=X-3$. [Vogler, Theorem 1.6 and Chapter 7](https://drum.lib.umd.edu/bitstreams/9cc248bf-3e1d-438e-be4c-07b1547ed3a9/download)

The centered progression search found no solution of $F(Y)=4F(X)$ with $3\le X\le2^{23479}$ and integer $Y>X$. It uses the general [exact centered search](#continued-fraction-search-for-lengths-five-through-twelve) on doubled centers and checks the product equation directly, so the later center is unrestricted and the search includes overlapping blocks. Both zero-product controls satisfy $F(1)=F(2)=F(-2)=0$ and lie outside the search domain. Run the centered search from `src/verification`.

~~~powershell
python -B -c "from search_677_centered import product_residue_candidates; F = lambda x: x*(x*x-1)*(x*x-4); assert F(1)==F(2)==F(-2)==0; print([(x//2,y//2) for x,y in product_residue_candidates(5,1,4,2**23480) if 6<=x<y and x%2==y%2==0 and F(y//2)==4*F(x//2)])"
~~~

It returns an empty list.

#### Exclusion of product ratio $4$ at length five

Write $P_0=(p,q)$ for the real period matrix from the two relevant periods. The verifier encloses its entries and certifies $\|P_0^{-1}\|_\infty<16$. It also encloses the two coordinates of the five point logarithms and the cusp logarithm. The two real-locus paths to $\infty_-$ show $2(R(r_2)-L(r_1))\in\Lambda$. The verifier encloses $q$, $R(r_2)$ and $L(r_1)$ at low precision and bounds the sup norm of $2(R(r_2)-L(r_1)-q)$ below $2^{-40}$. This difference is a lattice vector, so the inverse period bound forces it to vanish. Accordingly $q=R(r_2)-L(r_1)$ can be recovered from the two half-line integrals at high precision.

For a half-line with endpoint $r$ and direction $\sigma=\pm1$, put $t=r+\sigma v^2/(1-v^2)$. The factors at $v=0$ and $v=1$ cancel, leaving the two numerators $1-v^2$ and $r(1-v^2)+\sigma v^2$ over the common square root of
$$\sigma\prod_{j:\ r_j\ne r}\big((r-r_j)(1-v^2)+\sigma v^2\big).$$
Both integrands carry the factor $2/3$ for the orientation used in the half-line tails.

For a period segment with endpoints $a,b$, let $m=(a+b)/2$. On each half use $t=e+(m-e)v^2$ for $e=a,b$. The remaining square root has factors $2-v^2$ and $(t-r_j)/(m-r_j)$ for the four other branch roots. Each factor is one at $v=1$, where the two halves agree. Along the interval every factor avoids the negative real axis, since the latter four trace straight segments from one and never vanish. The period is the sum of the two integrals multiplied by $4/(3\sqrt{-\prod_{r_j\ne a,b}(m-r_j)})$, up to the irrelevant orientation sign.

The verifier subdivides the integration interval until each factor divided by its midpoint value differs from one by less than $3/4$ on a disk $|u|\le R$ in the rescaled coordinate $u\in[-1,1]$. It multiplies the normalized factors to obtain $Q(u)$, then uses $2QH'+Q'H=0$ with $H(0)=1$ to enclose the coefficients of $H=Q^{-1/2}$. Each coefficient is integrated exactly against the polynomial numerator on $[-1,1]$, apart from the tracked ball error. The Cauchy estimate bounds the omitted terms starting at order $N$ by $2^7 R^{-N}$ times the maximum numerator and the modulus of the affine scale divided by the midpoint square root. All calculations use ball arithmetic, and the final enclosures must pass the requested precision check.

Let $v_i=P_0^{-1}g_i$ for the five generators and $v_6=P_0^{-1}g_S$. Take $C=2^{15104}$ and an integer vector $w_i$ with $\|w_i-Cv_i\|_\infty<2$. The lattice basis has six rows $(e_i,w_i)$ and two rows $(0,C e_j)$, with the two standard bases of lengths six and two respectively. The real period identity gives a nonzero vector of the lattice with first six coordinates $(a_1,\ldots,a_5,-I)$ and last two coordinates $C P_0^{-1}I\int_Q^P\omega$ plus the rounding error. The first six coordinates are bounded in magnitude by $2^{3745}$. Each rounding error is less than $12\cdot2^{3745}$, so the norm of their combined eight-coordinate vector is less than $2^{3750}$.

The verifier checks the unimodular change of basis returned by LLL and uses exact Gram determinants to certify a lower bound of $2^{3775}$ on every Gram–Schmidt length. Every nonzero lattice vector has length at least the minimum of these lengths, by projecting its last nonzero basis term orthogonally to the earlier terms. Therefore
$$2^{3774}<\left\|C P_0^{-1} I\int_Q^P\omega\right\|_2
<256 C I/X^2.$$
Here $|\int_Q^P t\,dt/z|<6/X^2$ since $1<t<2$ along the real segment. With $I<2^{938}$ this forces $X<2^{6138}$. The exact search above covers this range and all $X<32$ directly. Thus $F(Y)=4F(X)$ has no integer solution with $Y>X\ge3$.

Install python-flint 0.9.0 to replay the [integral and centered search verifier](../verification/cusp_bounds/verify_677_ratio_four_lattice.py). Run the height certificate above and then these commands from `src/verification`. The [PARI verifier](../verification/cusp_bounds/verify_677_ratio_four_lattice.gp) takes the matrix produced by the Python verifier.

~~~powershell
python -B cusp_bounds/verify_677_ratio_four_lattice.py --workers 8 --matrix-out tmp/ratio-four-lattice.gp
gp -q tmp/ratio-four-lattice.gp cusp_bounds/verify_677_ratio_four_lattice.gp
~~~

#### Numerical cutoff at ratio $12$

The sextic here is $f(t)=9t^6+192t^5-600t^3+192t+1296$. The [height verifier](../verification/cusp_bounds/verify_677_ratio_twelve_height.gp) uses Flynn's duplication forms with the same homogeneous certificate as at ratio four. The coefficient sums of the duplication forms are less than $2^{44}$, and the homogeneous lower bound uses integer multipliers of total coefficient sum less than $2^{221}$. Telescoping gives $h_K-74\le\widehat h_K\le h_K+15$ in binary heights. The verifier checks each generator's Kummer doubling against exact Cantor arithmetic. Reductions at $7$ and $19$ have orders $143$ and $592$, which certify trivial rational torsion. [Flynn's defining and duplication forms](https://people.maths.ox.ac.uk/flynn/genus2/kummer/)

In basis order $-22,-106/5,-20/11,-34/21,-1,\infty_--\infty_+$, the columns of the matrix
$$U=\begin{pmatrix}
0&0&0&1&0&0\\
1&-1&0&3&-2&1\\
-1&1&0&-3&1&0\\
1&-1&0&3&-1&1\\
-4&3&1&-10&6&-2\\
0&1&0&-2&0&-1
\end{pmatrix}$$
give a unimodular change. Seven Kummer doublings certify that the height pairing in this basis exceeds $(1/8)\operatorname{Id}$. If a Mumford representative is outside the finite-pair chart, double it by Cantor arithmetic and scale the height interval back by $1/4$. The six diagonal bounds $1,3/2,5/2,2,7/2,9/2$ give subgroup covolume less than $16$. The Kummer box for naive height at most $75$ contains at most $4(2^{76}+1)^3<2^{231}$ zeros of the defining quartic. The positive-multiple argument then gives a shortest nonzero height vector longer than $2^{-231}$, so the index is
$$I<16\cdot6^3\cdot2^{6\cdot231}<2^{1398}.$$

For a possible solution $X\ge32$, the general cusp bounds give $\widehat h_K(D)\le3\log_2 X+26$. The reduced-basis coefficients of $ID$ consequently have magnitudes less than $3I\sqrt{3\log_2 X+26}$. The maximum absolute row sum of $U$ is $26$, so the original basis coefficients $a_i$ are bounded by $2^7 I\sqrt{3\log_2 X+26}$.

The six branch disks have radius $10^{-3}$ and centers
$$(-21185,-2021,-541-1031i,-541+1031i,1477-545i,1477+545i)/1000.$$
Rouché's theorem certifies the disks. Their consecutive projection gaps on $\operatorname{Re}t+\operatorname{Im}t$ are greater than $2/5$, and all roots have magnitude less than $22$. Use the four cycles joining consecutive roots as at ratio four. On each segment the four other roots are farther than $(2/5)/\sqrt{2}$. Integrating out the endpoint square roots bounds the periods of $dt/z$ by $4\pi/(3(2/5)^2)<27$, and those of $t\,dt/z$ by $22\cdot27<600$. The Hodge form exceeds $(3/2289)\operatorname{Id}$ by integrating over $|t|\le1$ with $|f(t)|\le2289$. Its determinant bounds the inverse real period matrix by $2^{52}$ in the maximum row-sum norm.

Both conjugate pairs lie off the real axis and the half-lines outside the two real roots have $f(t)>0$. The five finite generator logs and the cusp log use the same two real half-line tails as at ratio four, with the slope list above and $\alpha=12^{1/5}$. The imaginary parts of all four nonreal roots have magnitude greater than $1/2$. The two real roots are more than $19$ apart. On either half-line from its endpoint $r$ through $|t|\le44$, it follows that $\sqrt{f(t)}>3\sqrt{|t-r|}$. The tail beyond $|t|=44$ contributes less than one to each coordinate, using $\sqrt{f(t)}\ge3(|t|/2)^3$. Each coordinate of a real generator or cusp log is therefore less than $2(44\cdot(2/3)\sqrt{66}+1)<512$ in magnitude. As at ratio four, periods one and three are purely imaginary. Taking real parts and doubling leaves two actual period logarithms, each of norm less than $2^{11}$. The four period coefficients before projection are bounded by $2^{71}I\sqrt{3\log_2 X+26}$ from the inverse period matrix and $1+6\cdot2^7\cdot512+512<2^{19}$.

The Flynn coordinate comparison now uses multiplier $5184$, square forms of coefficient sums below $2^{43}$, and linear forms below $2^{10}$ in the reverse direction. Thus the Flynn canonical height in natural logs is $2\log 2$ times the binary Kummer canonical height and $\hbar=170$ suffices. The original generators have primitive Kummer coordinates below $2^{24}$. For the cusp class use $2[Q-\infty_+]=[2Q-\infty_+-\infty_-]+[\infty_--\infty_+]$ as at ratio four. The respective Kummer naive heights on the right are less than $27$ and at most $10$. These bounds give Flynn canonical heights below $128$ for all fixed classes, including the two period terms. The Appell–Humbert argument used for ratio four applies with the same coordinate comparison, analytic Kummer error interval $[-15\log2,74\log2]$, and Hodge form lower bound $3/2289$. It gives Flynn coordinate growth $H^+(R)=2^{14}R^2+210$ with $H^-=0$ after multiplying the lift by $e^{40}$.

Apply Vogler's Theorem 1.6 with the six generator logs, the cusp log and two period logs. Its input field has degree five by Eisenstein at $3$ for $x^5-12$. Use $E=e$, $\log V_i=2^{38}$ and $\log B=2048+\log(1+\log X)$. The nine fixed logarithms have norm less than $2^{11}$. The coefficient bound follows from the $a_i$ bound and the period bound with $I<2^{1398}$. Also $\log\log B$ dominates $1,1/5,(38/5)\log 2,\log1296$ and $170/(19!2^{36})$. The verifier checks the remaining inequalities on $V_i$. In Chapter 7, with $k=9$ and $d=19$, one can bound $\log21$ by four. This gives $C_{13}<1372\cdot28088\cdot21!\cdot20^{18}$ and $C_2\le19C_{13}^{37}/(19!2^{36})<2^{6145}$. Also $C_3<2^{32}$, so $C_1<2^{6200}$. Including the field and $V_i$ factors gives
$$2\log X<\log(6I)+2^{7000}(\log B)(\log\log B)^{19}.$$
If $x=\log X\ge2^{7100}$, put $t=\log x\ge3550$. The ratio $2t(\log(2t))^{19}e^{-t}$ decreases in this range and $\log B<2t$. At the endpoint $x=2^{7100}$, use $2t<2^{14}$ and $\log(2t)<2^4$. The second term divided by $x$ is then bounded by $2^{7090-7100}$, and $\log(6I)<1401$. This contradicts the inequality. Thus $\log X<2^{7100}$ and $|a_i|<2^{4957}$ for $X\ge32$. [Vogler, Theorem 1.6 and Chapter 7](https://drum.lib.umd.edu/bitstreams/9cc248bf-3e1d-438e-be4c-07b1547ed3a9/download)

The exact centered search through $X=2^{48000}$ gives only $(5,8)$ with $Y>X\ge3$. The later center is unrestricted. The pair has gap three and its block LCMs are $420$ and $2520$. The lattice reduction below brings the numerical cutoff inside the exact search range.

~~~powershell
gp -q genus_two_ranks/verify_677_genus2_ranks.gp genus_two_ranks/verify_677_genus2_collision_classes.gp cusp_bounds/verify_677_ratio_twelve_local.gp cusp_bounds/verify_677_ratio_twelve_height.gp
python -B -c "from search_677_centered import product_residue_candidates; F=lambda x:x*(x*x-1)*(x*x-4); pairs=[(x//2,y//2) for x,y in product_residue_candidates(5,1,12,2**48001) if 6<=x<y and x%2==y%2==0 and F(y//2)==12*F(x//2)]; print(pairs); assert pairs==[(5,8)]"
~~~

#### Exclusion of product ratio $12$ for equal LCMs at length five

The [integral verifier](../verification/cusp_bounds/verify_677_ratio_twelve_lattice.py) reuses the ball arithmetic from ratio four. It partitions each real half-line at the slopes of the fixed logarithms and adds the interval pieces to obtain the tails. It also encloses the second chain period's real part $p$. The two real-locus paths to $\infty_-$ show $2(R(r_2)-L(r_1))\in\Lambda$. Checking the fourth chain period at low precision certifies $q=R(r_2)-L(r_1)$, since their doubled difference is a lattice vector with sup norm less than $2^{-52}$. The inverse real period-matrix bound forces that lattice vector to be zero. High-precision half-line integrals therefore give $q$ directly.

The verifier checks $\|(p,q)^{-1}\|_\infty<16$ and takes unique floors at scale $C=2^{22464}$ for both coordinates of the six normalized generator logs and the normalized cusp log. With the two period offsets the resulting lattice has dimension nine. A possible product pair with $X\ge32$ supplies a nonzero vector whose first seven coordinates are the $a_i$ and $-I$. Their magnitudes are less than $2^{4957}$. The rounding error in each of the last two coordinates is less than $14\cdot2^{4957}$, so the combined Euclidean error is less than $2^{4962}$.

The [exact PARI check](../verification/cusp_bounds/verify_677_ratio_twelve_lattice.gp) verifies a unimodular reduction and uses Gram determinants to give a lower bound of $2^{4991}$ on the length of every nonzero lattice vector. The true scaled path integral therefore has norm greater than $2^{4990}$. In the other direction, $\|(p,q)^{-1}\|_\infty<16$ and the two cusp-integral bounds give norm less than $256CI/X^2$. With $I<2^{1398}$, this gives $X<2^{9440}$. The exact search through $2^{48000}$ therefore covers the entire positive range. Its only solution, $(X,Y)=(5,8)$, is an overlap with unequal block LCMs. This rules out ratio $12$ for a length-five LCM collision.

After replaying the height certificate above, run the following with python-flint 0.9.0 and PARI/GP.

~~~powershell
python -B cusp_bounds/verify_677_ratio_twelve_lattice.py --workers 12 --matrix-out tmp/ratio-twelve-lattice.gp
gp -q tmp/ratio-twelve-lattice.gp cusp_bounds/verify_677_ratio_twelve_lattice.gp
~~~

#### Numerical cutoff at ratio $3/2$

Here $f(t)=36t^6+96t^5-300t^3+96t+81$. The [height verifier](../verification/cusp_bounds/verify_677_ratio_three_halves_height.gp) checks Flynn's duplication forms against Cantor arithmetic for the generators at $-21,-31/10,-23/10,-5/4$ and the infinity difference. The coefficient sums and homogeneous identities give $h_K-63\le\widehat h_K\le h_K+12$ in binary heights. The reductions at $7$ and $19$ have orders $143$ and $592$, so the rational torsion is trivial.

The columns of
$$U=\begin{pmatrix}
1&0&1&0&1\\
0&0&0&0&1\\
1&0&0&0&0\\
0&0&0&1&0\\
1&-1&1&-1&0
\end{pmatrix}$$
give a unimodular change in this basis order. The interval height pairing is greater than $(1/2)\operatorname{Id}$, and its diagonal bounds $9/4,11/4,13/4,5,15/2$ give subgroup covolume below $32$. Applying the positive-multiple argument to the quartic in the naive height box at $64$ gives a shortest nonzero height vector longer than $2^{-198}$, since $4(2^{65}+1)^3<2^{198}$. Thus $I<32\cdot5^{5/2}2^{5\cdot198}<2^{1001}$. The general bound on $h_K(D)$ gives $\widehat h_K(D)\le3\log_2 X+23$. The largest absolute row sum of $U$ is four, so the original basis coefficients of $ID$ satisfy $|a_i|<2^3 I\sqrt{3\log_2 X+23}$.

The six branch disks have radius $10^{-3}$ and centers
$$(-2012-1273i,-2012+1273i,-397-429i,-397+429i,1076-72i,1076+72i)/1000.$$
They are in increasing order for the projection $\operatorname{Re}t+\operatorname{Im}t/2$ and have gaps above $1/16$. The cycles joining consecutive roots give a homology basis as above. The squared norm of the projection is $5/4$, so the periods of $dt/z$ have magnitude below $2\pi(5/4)/(6(1/16)^2)<336$. All the roots have magnitude below three, so the periods of $t\,dt/z$ are below $1024$. The Hodge form exceeds $(3/609)\operatorname{Id}$ by integrating on the unit disk. The inverse real period matrix then has maximum row sum below $2^{50}$.

There are no real roots and $f$ is positive on the real axis. Let $R(t)=\int_t^\infty (1,u)^T\,du/\sqrt{f(u)}$. For a point of positive ordinate the logarithm from $\infty_+$ is $-R(t)$. On the positive sheet, going from $+\infty$ to $-\infty$ ends at $\infty_-$, so the infinity difference has real logarithm $-R(-\infty)$. The cusp at $\alpha=(3/2)^{1/5}$ has negative ordinate and logarithm $R(\alpha)-R(-\infty)$, using the negative sheet from $\infty_-$ at $+\infty$. The imaginary part magnitudes of the three conjugate pairs exceed $1,2/5,7/100$, respectively. Thus $\sqrt f>1/6$ on the real axis. On $|t|\ge6$ the stronger inequality $\sqrt f\ge6(|t|/2)^3$ makes each tail smaller than one in both coordinates. Every coordinate of a fixed logarithm is consequently bounded by $12\cdot6\cdot6+2<512$. The first and third chain periods are purely imaginary by conjugation along their straight segments. With $p=\operatorname{Re}\pi_2$ and $q=\operatorname{Re}\pi_4$, the doubled real part of the period identity uses the actual periods $2p$ and $2q$. The original period coefficients before projection are smaller than $2^{65}I\sqrt{3\log_2 X+23}$, using $1+5\cdot2^3\cdot512+512<2^{15}$ and the inverse period bound.

The Flynn comparison uses multiplier $1296$, square coefficient sums below $2^{35}$ and reverse linear sums below $2^9$. Hence $\hbar=144$ suffices and the Appell–Humbert argument gives $H^+(R)=2^{12}R^2+177$ with $H^-=0$ after multiplying the entire lift by $e^{33}$. The cusp height is bounded by using the integral parameter $u=2\alpha$, with $u^5=48$ and $|u|<3$ at every embedding. Multiplying the Kummer tangent coordinates at $2Q-\infty_+-\infty_-$ by $2^{10}$ clears denominators and gives conjugate magnitudes below $2^{32}$. The infinity difference has naive Kummer height six. The height triangle inequality for twice the cusp class then bounds its Flynn canonical height by $(32+12+6+12)\log 2<64$, and the fixed generator and period heights are also less than $64$.

In Vogler's Theorem 1.6 take the eight fixed logarithms from the doubled identity, with degree $D=5$ by Eisenstein at $3$ for $u^5-48$. Take $E=e$, $\log V_i=2^{38}$ and $\log B=2048+\log(1+\log X)$. All logarithm norms are smaller than $2^{12}$, and the bounds on the generators, periods and index give the required coefficient heights. The degree and fixed height conditions follow from the verifier and $h(J)=\log300$. With $C_1<2^{4820}$ the total prefactor is below $2^{5510}$. Therefore
$$2\log X<\log(6I)+2^{5510}(\log B)(\log\log B)^{17}.$$
At $x=\log X\ge2^{5620}$, use $t=\log x\ge2810$ and $\log B<2t$. The ratio $2t(\log(2t))^{17}e^{-t}$ decreases for $t\ge2810$. At the endpoint $2t<2^{14}$ and $\log(2t)<2^4$, so the second term divided by $x$ is bounded by $2^{5592-5620}$, while $\log(6I)<1004$. This is impossible. Thus $\log X<2^{5620}$ and $|a_i|<2^{3816}$ for $X\ge32$. [Vogler, Theorem 1.6](https://drum.lib.umd.edu/bitstreams/9cc248bf-3e1d-438e-be4c-07b1547ed3a9/download)

The exact centered search through $X=2^{48000}$ finds only the pair $(12,13)$ with $Y>X\ge3$, with the later center unrestricted. Its blocks have starts $(9,10)$ and both LCMs are $60060$. The lattice reduction below brings the numerical cutoff inside this exact search range.

~~~powershell
gp -q genus_two_ranks/verify_677_genus2_ranks.gp genus_two_ranks/verify_677_genus2_collision_classes.gp cusp_bounds/verify_677_ratio_three_halves_height.gp
python -B -c "from search_677_centered import product_residue_candidates; F=lambda x:x*(x*x-1)*(x*x-4); result=[(x//2,y//2) for x,y in product_residue_candidates(5,2,3,2**48001) if 6<=x<y and x%2==y%2==0 and 2*F(y//2)==3*F(x//2)]; print(result); assert result==[(12,13)]"
~~~

#### Exclusion of product ratio $3/2$ for disjoint blocks at length five

The [integral verifier](../verification/cusp_bounds/verify_677_ratio_three_halves_lattice.py) uses both real period projections $p$ and $q$. For the real integrals it uses $t=\sigma v/(1-v)$ on the two half-lines with $\sigma=\pm1$ and integrates using increasing $|t|$. In these coordinates the two numerators are $1-v$ and $\sigma v$, over the common denominator
$$6\sqrt{\prod_{j=1}^6\bigl(\sigma v-r_j(1-v)\bigr)}.$$
The denominator is positive for real $0\le v\le1$. The integrator partitions at the generator and cusp slopes, then adds interval pieces to obtain the required real tails. For each complex period it splits the endpoint singularities into two halves as at ratio four and uses leading square root six. Ball arithmetic and the same Cauchy tail bounds certify all pieces.

The verifier certifies $\|(p,q)^{-1}\|_\infty<16$ and takes unique floors at scale $C=2^{15424}$ for the two coordinates of each of the five normalized generator logarithms and the cusp logarithm. The lattice has dimension eight. For a possible solution with $X\ge32$, the first six coordinates of its vector are the five $a_i$ and $-I$, of magnitudes below $2^{3816}$. Each of the last two coordinates has rounding error below $12\cdot2^{3816}$, so the combined error is below $2^{3821}$ in Euclidean norm.

The [exact PARI check](../verification/cusp_bounds/verify_677_ratio_three_halves_lattice.gp) certifies that the minimum nonzero lattice length is at least $2^{3855}$. Subtracting the error, the norm of the scaled path integral is greater than $2^{3854}$. The inverse period bound and the cusp estimate give an upper bound of $256CI/X^2$ on that norm. Substituting $I<2^{1001}$ gives $X<2^{12579/2}<2^{6290}$. The exact search through $2^{48000}$ therefore covers every positive pair. The sole product solution is $(12,13)$, with starts $(9,10)$ and common LCM $60060$. It overlaps, so it cannot be a disjoint collision.

Run the height verifier above and then replay the lattice verification with python-flint 0.9.0 and PARI/GP.

~~~powershell
python -B cusp_bounds/verify_677_ratio_three_halves_lattice.py --workers 12 --matrix-out tmp/ratio-three-halves-lattice.gp
gp -q tmp/ratio-three-halves-lattice.gp cusp_bounds/verify_677_ratio_three_halves_lattice.gp
~~~

#### Numerical cutoff at ratio $6$

The sextic is $f(t)=9t^6+96t^5-300t^3+96t+324$. The [height verifier](../verification/cusp_bounds/verify_677_ratio_six_height.gp) checks Flynn's forms against exact doubling for the generators at $-56/5,-11,-52/5,-16/9,-10/7$ and the infinity difference. The coefficient sums in the upper and lower height bounds are below $2^{38}$ and $2^{194}$, so $h_K-65\le\widehat h_K\le h_K+13$ in binary heights. The good reductions at $11$ and $13$ have orders $255$ and $301$. Their coprimality and the cross-prime injectivity tests give trivial rational torsion.

In this basis order, the columns of
$$U=\begin{pmatrix}
1&0&1&0&0&0\\
-1&1&-1&0&1&0\\
-1&1&-1&0&0&0\\
2&-1&2&0&-1&1\\
-1&0&0&0&0&0\\
-3&1&-3&1&1&-1
\end{pmatrix}$$
give a unimodular change. The height interval matrix certifies a pairing above $\operatorname{Id}$. Adding its maximum row-sum error to the diagonal of the midpoint gives a positive-definite upper matrix with determinant below $64^2$, so the subgroup covolume is below $64$. The Kummer height box at $66$ has at most $4(2^{67}+1)^3<2^{204}$ zeros of the quartic. As above, the multiples argument bounds the minimum nonzero height-vector length below by $2^{-204}$. It follows that $I<64\cdot6^3\cdot2^{6\cdot204}<2^{1238}$. The general bound gives $\widehat h_K(D)\le3\log_2 X+23$. The maximum absolute row sum of $U$ is ten, so the original basis coefficients of $ID$ satisfy $|a_i|<2^4I\sqrt{3\log_2 X+23}$.

The branch disks have radius $10^{-3}$ and centers
$$(-10357,-2014,-486-810i,-486+810i,1339-374i,1339+374i)/1000.$$
They have projection gaps above $3/5$ for $\operatorname{Re}t+\operatorname{Im}t$ and all roots have magnitude below eleven. The chain periods of $dt/z$ have magnitudes below $4\pi/(3(3/5)^2)<12$. The entries for $t\,dt/z$ are below $144$. The Hodge form exceeds $(3/825)\operatorname{Id}$, so the inverse real period matrix has maximum row sum below $2^{43}$.

Write $L(t)$ and $R(t)$ for the real half-line tails as above. There are three positive-ordinate generators to the left of $r_1$ and two to the right of $r_2$. Their logs are $L(t)-2L(r_1)$ and $-R(t)$ respectively. The infinity difference has log $-2R(r_2)$, and the cusp log is $R(\alpha)-2R(r_2)$ for $\alpha=6^{1/5}$. The real roots are more than eight apart and the nonreal imaginary parts exceed $4/5$ and $37/100$ for the two pairs. Thus $\sqrt f>2\sqrt{|t-r_i|}$ on each real half-line. This bounds each integral of $|dt/z|$ up to $|t|=22$ by $\sqrt{33}<6$. The far tails contribute less than one in each coordinate by $\sqrt f\ge3(|t|/2)^3$. All fixed real logarithm coordinates have magnitude below $512$. Periods one and three are purely imaginary, as at ratio twelve, so doubling the real-part identity gives nine fixed logarithms including two real periods. The raw period coefficients are below $2^{59}I\sqrt{3\log_2 X+23}$, since $1+6\cdot2^4\cdot512+512<2^{16}$.

The Flynn comparison uses multiplier $1296$, square coefficient sums below $2^{37}$ and reverse linear sums below $2^9$. Hence $\hbar=149$ suffices. The rational generator naive Kummer heights are below $20$. The tangent class at the cusp and the infinity difference have naive heights below $24$ and at most eight respectively. As in the previous cases these bound all fixed Flynn canonical heights below $128$. The Appell–Humbert normalization uses analytic Kummer error $[-13\log2,65\log2]$. After multiplying the entire Flynn lift by $e^{35}$ it gives $H^+(R)=2^{12}R^2+184$ and $H^-=0$.

Apply Vogler's Theorem 1.6 with $k=9$, $D=5$ by Eisenstein at $3$ for $x^5-6$, $E=e$, $\log V_i=2^{36}$ and $\log B=2048+\log(1+\log X)$. The logarithm norms are below $2^{11}$. The coefficient heights, $h(J)=\log324$ and remaining numerical hypotheses are covered by the bounds above and the verifier. Use $C_1<2^{6200}$ from the same Chapter 7 calculation as for ratio twelve. The total prefactor is then below $2^{6950}$, so
$$2\log X<\log(6I)+2^{6950}(\log B)(\log\log B)^{19}.$$
For $x=\log X\ge2^{7050}$ set $t=\log x\ge3525$. The ratio $2t(\log(2t))^{19}e^{-t}$ decreases and $\log B<2t$. At the endpoint $2t<2^{14}$ and $\log(2t)<2^4$, giving a ratio of at most $2^{7040-7050}$ for the second term to $x$. Since $\log(6I)<1241$, the inequality is impossible. Consequently $\log X<2^{7050}$ and $|a_i|<2^{4769}$ for $X\ge32$. [Vogler, Theorem 1.6](https://drum.lib.umd.edu/bitstreams/9cc248bf-3e1d-438e-be4c-07b1547ed3a9/download)

The exact centered search through $X=2^{48000}$ with unrestricted $Y>X$ finds only $(3,4)$ and $(5,7)$. Both overlap. Their respective pairs of LCMs are $(60,60)$ and $(420,2520)$. The lattice reduction below brings the numerical cutoff inside this exact search range.

~~~powershell
gp -q genus_two_ranks/verify_677_genus2_ranks.gp genus_two_ranks/verify_677_genus2_collision_classes.gp cusp_bounds/verify_677_ratio_six_height.gp
python -B -c "from search_677_centered import product_residue_candidates; F=lambda x:x*(x*x-1)*(x*x-4); pairs=[(x//2,y//2) for x,y in product_residue_candidates(5,1,6,2**48001) if 6<=x<y and x%2==y%2==0 and F(y//2)==6*F(x//2)]; print(pairs); assert pairs==[(3,4),(5,7)]"
~~~

#### Exclusion of product ratio $6$ for disjoint blocks at length five

The [integral verifier](../verification/cusp_bounds/verify_677_ratio_six_lattice.py) uses the real half-line substitutions and endpoint period integrals from ratio twelve. It checks that $q=R(r_2)-L(r_1)$ is the real part of the fourth period by bounding their doubled difference below $2^{-43}$. This difference is a period, so the certified inverse real period-matrix bound forces it to vanish. The verifier encloses the other real period $p$ directly and checks $\|(p,q)^{-1}\|_\infty<16$.

Take the unique floors of the six normalized generator logs and the normalized cusp log at scale $C=2^{21664}$. With two period offsets these define a lattice of dimension nine. A solution with $X\ge32$ supplies a nonzero lattice vector whose first seven coordinates have magnitudes below $2^{4769}$. Each last coordinate has rounding error below $14\cdot2^{4769}$, so the combined error has Euclidean norm below $2^{4774}$.

The [exact PARI check](../verification/cusp_bounds/verify_677_ratio_six_lattice.gp) verifies the unimodular reduction and bounds the length of every nonzero lattice vector below by $2^{4814}$. After subtracting the error, the norm of the scaled path integral exceeds $2^{4813}$. The inverse period matrix and the cusp estimates bound it above by $256CI/X^2$. Using $I<2^{1238}$ gives $X<2^{9049}$. The exact search through $2^{48000}$ covers all positive solutions. Its two pairs $(3,4)$ and $(5,7)$ both overlap, which excludes ratio six for disjoint length-five blocks.

Run the height verifier above, then replay the lattice verification with python-flint 0.9.0 and PARI/GP.

~~~powershell
python -B cusp_bounds/verify_677_ratio_six_lattice.py --workers 12 --matrix-out tmp/ratio-six-lattice.gp
gp -q tmp/ratio-six-lattice.gp cusp_bounds/verify_677_ratio_six_lattice.gp
~~~

#### Numerical cutoff at ratio $2$

The sextic is $f(t)=9t^6+32t^5-100t^3+32t+36$. The [height verifier](../verification/cusp_bounds/verify_677_ratio_two_height.gp) checks Flynn's duplication forms against exact doubling for the positive-ordinate generators at $-4,-16/5,-1$ and the infinity difference. The duplication coefficient sums are below $2^{30}$, and the lower-bound certificate has multiplier norm below $2^{152}$. Telescoping the bounds along powers of two gives $h_K-51\le\widehat h_K\le h_K+10$ in binary heights. At the good primes $7$ and $17$ the Jacobian orders are $143$ and $372$. Coprimality and the cross-prime reduction tests give trivial rational torsion.

In that generator order the columns of
$$U=\begin{pmatrix}
0&0&0&1\\
0&0&1&1\\
-1&1&2&2\\
1&0&-1&-1
\end{pmatrix}$$
give a unimodular basis change. The interval height pairing is greater than $\operatorname{Id}$. Adding the maximum row sum of the error matrix to the diagonal of the midpoint gives a positive-definite upper matrix of determinant below $25$, hence subgroup covolume below $5$. The nonzero Kummer quartic has at most $4(2^{53}+1)^3<2^{162}$ zeros in the integer coordinate box for naive binary height $52$. The positive-multiple argument gives a minimum nonzero height-vector length greater than $2^{-162}$. Disjoint cubes of side $2^{-162}/\sqrt4$ around lattice points then give $I<5\cdot4^2\cdot2^{4\cdot162}<2^{655}$. For the point $D$ from a product solution, $\widehat h_K(D)\le3\log_2X+19$. The maximum absolute row sum of $U$ is six, so the coefficients of $ID$ in the original generators satisfy $|a_i|<2^3I\sqrt{3\log_2 X+19}$.

The branch disks have radius $10^{-3}$ and centers
$$(-2494-1039i,-2494+1039i,-413-502i,-413+502i,1130-128i,1130+128i)/1000.$$
The projection $\operatorname{Re}t+\operatorname{Im}t$ puts them in increasing order with gaps above $1/4$. Their chain periods form a homology basis by the same intersection calculation as at ratio four. The periods of $dt/z$ have magnitude below $4\pi/(3(1/4)^2)<68$. The branch points have magnitude below three, so the periods of $t\,dt/z$ have magnitude below $256$. The Hodge form exceeds $(3/209)\operatorname{Id}$ by integration on the unit disk. The adjugate bound used at ratio four now gives inverse real period-matrix row sums below $2^{41}$.

The conjugate pairs have imaginary part magnitudes above $1,1/2,1/8$, so $\sqrt f>1/6$ on the real line. For $|t|\ge6$ the inequality $\sqrt f\ge3(|t|/2)^3$ makes the two tails smaller than one in each coordinate. With $R(t)=\int_t^\infty(1,u)^T\,du/\sqrt{f(u)}$, the positive-ordinate generators have logs $-R(t)$, the infinity difference has log $-R(-\infty)$, and the cusp at $\alpha=2^{1/5}$ has log $R(\alpha)-R(-\infty)$. These use the real sheets and the paths described at ratio $3/2$. Each coordinate has magnitude below $12\cdot6\cdot6+2<512$. The first and third chain periods are purely imaginary by conjugation. Put $p=\operatorname{Re}\pi_2$ and $q=\operatorname{Re}\pi_4$. The raw period coefficients are smaller than $2^{56}I\sqrt{3\log_2 X+19}$ by the inverse period bound and $1+4\cdot2^3\cdot512+512<2^{15}$. Doubling the real-part identity gives seven fixed logarithms, including the two periods $2p,2q$.

The Flynn comparison uses multiplier $144$, square coefficient sums below $2^{27}$ and reverse linear sums below $2^8$. Thus $h_{\rm F}-\widehat h_{\rm F}<116$ and $\widehat h_{\rm F}=2(\log 2)\widehat h_K$. The fixed generators have naive Kummer heights below $9$. The cusp tangent class has naive Kummer height below $20$ and the infinity difference has height at most $8$. The relation $2S=[2Q-\infty_+-\infty_-]+G_4$ and the height-pairing inequality give cusp canonical Flynn height below $(20+10+8+10)\log 2<64$. All fixed canonical heights are below $64$. The analytic Kummer error is $[-10\log 2,51\log 2]$ around the Appell–Humbert form $q_H$. The Flynn comparison changes the error around $2q_H$ to $[-28\log 2,115.5\log 2]$. The Hodge bound gives $2q_H\le2\pi(209/3)\|z\|^2<512\|z\|^2$. After multiplying the entire lift by $e^{28}$ one can take $H^+(R)=2^{11}R^2+144$ and $H^-=0$.

Apply Vogler's Theorem 1.6 with $k=7$, $D=5$ by Eisenstein for $x^5-2$, $E=e$, $\log V_i=2^{33}$ and $\log B=2048+\log(1+\log X)$. The fixed logarithm norms are below $2^{10}$ and $h(J)=\log100$. The coefficient bounds and the verifier give the required height inequalities. The table in Theorem 1.6 gives $C_1\le 2.1\cdot10^{1102}<2^{3665}$, so $C_1D^{30}(\log V_i)^{14}<2^{4200}$. Applying the theorem to the nonzero first coordinate of the doubled identity yields
$$2\log X<\log(6I)+2^{4200}(\log B)(\log\log B)^{15}.$$
If $x=\log X\ge2^{4300}$ and $t=\log x$, then $t\ge2150$ and $\log B<2t$. The ratio $2t(\log(2t))^{15}e^{-t}$ decreases there. At the actual endpoint $t=4300\log 2$, use $2t<2^{14}$ and $\log(2t)<2^4$. Thus the second term divided by $x$ is below $2^{4274-4300}$, while $\log(6I)<658$. This contradicts the inequality. Hence $\log X<2^{4300}$, giving $|a_i|<2^{2810}$ for $X\ge32$. [Vogler, Theorem 1.6 and Chapters 7–8](https://drum.lib.umd.edu/bitstreams/9cc248bf-3e1d-438e-be4c-07b1547ed3a9/download)

#### Exclusion of product ratio $2$ for disjoint blocks at length five

The [integral verifier](../verification/cusp_bounds/verify_677_ratio_two_lattice.py) encloses both period projections directly. For the two real half-lines it uses $t=\sigma v/(1-v)$ for $\sigma=\pm1$ and $0\le v\le1$. The differential numerators are $1-v$ and $\sigma v$, with common denominator $3\sqrt{\prod_{j=1}^6(\sigma v-r_j(1-v))}$. The real integrals split at the generator and cusp slopes. The complex periods use the two endpoint substitutions from ratio four with leading square root three. The interval integrator certifies all 33 pieces using ball arithmetic and Cauchy bounds for the omitted Taylor tails.

The verifier certifies $\|(p,q)^{-1}\|_\infty<16$ and the unique floors of the four normalized generator logarithms and the normalized cusp logarithm at scale $C=2^{10000}$. The two period offsets give a lattice of dimension seven. For a solution with $X\ge32$, the first five coordinates of its nonzero lattice vector are the four $a_i$ and $-I$, each of magnitude below $2^{2810}$. Each of the last two coordinates has rounding error below $10\cdot2^{2810}$, giving total Euclidean error below $2^{2815}$.

The [exact PARI check](../verification/cusp_bounds/verify_677_ratio_two_lattice.gp) certifies a minimum nonzero lattice length of at least $2^{2856}$. Subtracting the error gives $\|C(p,q)^{-1}I\int_Q^P\omega\|_2>2^{2855}$. The cusp estimate and inverse period bound give an upper bound of $256CI/X^2$, so $X<2^{3904}$. The exact centered search through $X=2^{48000}$ with unrestricted $Y>X$ covers that range and $3\le X<32$. The sole pair is $(X,Y)=(7,8)$, with starts $(4,5)$ and common LCM $2520$. The blocks overlap, excluding ratio two for disjoint blocks.

Replay with PARI/GP and python-flint 0.9.0.

~~~powershell
gp -q genus_two_ranks/verify_677_genus2_ranks.gp genus_two_ranks/verify_677_genus2_collision_classes.gp cusp_bounds/verify_677_ratio_two_height.gp
python -B cusp_bounds/verify_677_ratio_two_lattice.py --workers 12 --matrix-out tmp/ratio-two-lattice.gp
gp -q tmp/ratio-two-lattice.gp cusp_bounds/verify_677_ratio_two_lattice.gp
~~~

#### Elliptic covers for the ratio $4/3$

All seven sextics are irreducible over $\mathbb Q$. Six have Galois group $S_6$. The group at ratio $4/3$ has order 72, and its sextic factors as $81g_3\overline{g_3}$ over $\mathbb Q(\sqrt{-5})$, where

$$g_3(t)=t^3+\frac{32-20\sqrt{-5}}{27}t^2+\frac{-56+8\sqrt{-5}}{27}t+\frac{-4+16\sqrt{-5}}{27}.$$

Over the degree-six field $K$ generated by a root of the sextic, the factor degrees are $1,2,3$. Form the quartic $g_4$ as the product of the linear and cubic factors. The [twist-class verifier](../verification/ratio_four_thirds/verify_677_cover_twist_classes.gp) now proves directly that $g_4(t)$ has the square class of $g_4(18/17)$. With $z=27t$ the sextic becomes monic and integral, the class of $g_4(t)$ lies in the 18-dimensional $K(S,2)$ for the 15 primes over $2,3,5,7,181$, and of its $2^{18}$ elements only that class meets the local images of $g_4$ at all of these primes. The original Magma script computed a fake two-Selmer set with the good-prime bound 30. This set contains every class from a rational point. It projects each representative to $K[t]/(g_4)$ and takes the norm, giving eight distinct square classes $\gamma$ in $K$. Because the norm of a rational scalar in this degree-four algebra is a fourth power, the square class of the norm is well defined on the fake Selmer set. Thus every finite rational coordinate of the genus-two curve lies on one of the eight covers $y^2=\gamma g_4(t)$ with $t\in\mathbb Q$. Each cover has a $K$-point at the root of the linear factor, so Magma certifies an elliptic model for each. [Magma handbook, two-cover descent and elliptic covers](https://magma.maths.usyd.edu.au/magma/handbook/text/1619)

For an LCM collision at ratio $4/3$, the defect table forces $n\equiv2,4,8,10\pmod{12}$ and $m\equiv3\pmod{12}$. Hence $n+3$ is a unit modulo 12 and $t=(m+3)/(n+3)\equiv6\pmod{12}$. The verifier partitions this condition into residue disks modulo $2^8$ and $3^5$. For a disk $t=t_0+p^j u$ and a prime $\mathfrak p$ above $p$, write $g_4(t)=c_0+c_1u+\cdots+c_4u^4$. If each nonzero $c_i$ with $i>0$ has valuation greater than $v_{\mathfrak p}(c_0)+2v_{\mathfrak p}(2)$, Hensel's lemma gives $g_4(t)/c_0$ square throughout the disk. A nonsquare $\gamma c_0$ at that prime then excludes the disk. Such tests leave three covers at 2 and one after testing 3. The remaining twist has $\gamma=g_4(18/17)$ up to a square in $K$. Magma constructed an integral elliptic model over the equivalent field defined by $u^6+16u^4-42u^3+4u^2+24u+6$.

#### A point of infinite order on the remaining cover

Write $r$ for the chosen root of $g_3$ and $h=\overline{g_3}$, so $g_4(t)=(t-r)h(t)$. At the prime 41, taking $\sqrt{-5}\equiv35$ gives a simple root $r\equiv35$ of $g_3$ and an irreducible reduction of $h$. By conjugation $g_3$ is irreducible over $\mathbb Q(\sqrt{-5})$, and the simple root gives an embedding $K\hookrightarrow\mathbb Q_{41}$. The same irreducible reduction proves $h$ irreducible over $K$. Thus the cover has no nontrivial $K$-rational 2-torsion.

Take $t_0=18/17$ and $\gamma=(t_0-r)h(t_0)$. The cover point $P=(t_0,\gamma)$ has Weierstrass coordinate $x=\gamma h(r)/(t_0-r)$ under the change of variables with origin at $(r,0)$. For a root $\beta$ of $h$, the corresponding root of the Weierstrass cubic is $\theta=\gamma h(r)/(\beta-r)$. The 2-descent class of $P$ in $K(\beta)^\times/K(\beta)^{\times 2}$ is

$$x-\theta=h(t_0)h(r)\frac{\beta-t_0}{\beta-r}.$$

At 29 the simple roots $\sqrt{-5}\equiv13$, $r\equiv14$, and $\beta\equiv17$ specify an embedding $K(\beta)\hookrightarrow\mathbb Q_{29}$. The class reduces to the nonzero nonsquare 26 when both evaluations of $h$ are scaled by 27. Therefore $P\notin2E(K)$. The torsion subgroup has odd order, so each torsion point is a double. This proves $\operatorname{rank}E(K)\ge1$. The [finite-field verifier](../verification/ratio_four_thirds/verify_677_cover_rank_lower.py) uses only Python's standard library.

Conversely, a finite rational coordinate on this particular cover gives a rational point on the original genus-two curve. The norm of $g_4(t)$ down to $\mathbb Q(\sqrt{-5})$ is $g_3(t)h(t)^3$. Its product with the norm of $\gamma$ must be a square. The norm of $\gamma$ is already a square since $81g_3(t_0)h(t_0)$ is a rational square, as the verifier checks. It follows that $81g_3(t)h(t)$ is a square in $\mathbb Q(\sqrt{-5})$. This value is a positive rational number, since the two cubics are complex conjugates and have no rational roots. A positive rational square in $\mathbb Q(\sqrt{-5})$ is a rational square.

#### Square classes for the remaining cover

The [class-group verifier](../verification/ratio_four_thirds/verify_677_cover_class_group.gp) computes the square-class space needed for a 2-descent on the remaining cover. Write $s=\sqrt{-5}$ and set

$$g_\pm(u)=u^3\pm2su^2+(-2\mp2s)u-1\mp s.$$

Their product is the smaller sextic defining $K$. A nonzero 2-torsion point of the elliptic cover corresponds to one of the other three branch points, since the selected branch point is the origin. Its coordinate field $L$ therefore contains a root $\alpha$ of $g_+$ and a root $\beta$ of $g_-$. The resultant of $g_+(u)$ and $g_-(u+w)$, multiplied by its conjugate over $\mathbb Q(s)$, is an irreducible polynomial of degree 18 in $w$ with only even powers. Thus $L=\mathbb Q(\beta-\alpha)$ and $F=\mathbb Q((\beta-\alpha)^2)$ has degree nine. Because $s\notin F$ and $[L:F]=2$, we have $L=F(\sqrt{-5})$.

The verifier proves that $F$ has class number one using the Minkowski bound. The quadratic extension ramifies at three real places and at one finite prime each over 2 and 5. The Hilbert symbols of a unit basis at these five places have binary rank two. Units are local norms at the unramified finite places, so the Hasse norm theorem gives norm index $2^2$. Chevalley's formula therefore gives $2^{5-1-2}=4$ fixed ideal classes in $L$. Conjugation acts by inversion on the class group because the norm of every class in $F$ is trivial. Its fixed classes are exactly the classes of order dividing two. [Lemmermeyer, A remark on Chevalley's ambiguous class number formulas](https://arxiv.org/abs/1412.1458)

Two explicit radicands in $F$ give independent unramified quadratic characters of $L$. The verifier checks their valuations and their local square classes at the dyadic primes of $F$. At the odd ramified place an odd valuation becomes even after base change to $L$. Frobenius values at primes above 3 and 7 distinguish all four unramified quadratic characters of $L$. It follows that inverting all primes over 3 and 7 leaves a class group of odd order.

The cover has bad reduction only above the rational primes $2,3,5,7,181$. Let $S$ contain the 33 primes of $L$ above these five rational primes. Every class in $L(S,2)$, the group of square classes with even valuation outside $S$, is represented by an $S$-unit because the localized class group has odd order. Dirichlet's theorem gives dimension $9+33=42$ over $\mathbb F_2$. The verifier uses Magma's faster class-group setting to find candidate generators and then certifies all 42 independently. It checks the valuations outside $S$ and proves independence by valuation parity at $S$ and local square tests at odd primes outside $S$. Those latter tests are characters on the candidates because their valuations are even. [Magma handbook, number-field Selmer groups](https://magma.maths.usyd.edu.au/magma/handbook/text/436)

The corresponding set $S_K$ in $K$ has 15 primes. Its localized class group also has odd order, since ideal-class extension followed by norm is cubing for $L/K$. Therefore $K(S_K,2)$ has dimension $3+15=18$. The norm from $L(S,2)$ is split surjective because the norm of an included element from $K$ is its cube. The kernel, which contains the classes from $E(K)/2E(K)$, has dimension $42-18=24$.

#### Local descent and the doubling coset

The [PARI/GP verifier](../verification/ratio_four_thirds/verify_677_cover_local_descent.gp) determines the local 2-descent images at all 15 primes of $K$ above $2,3,5,7,181$. It independently checks the 42 generators by valuation parity and local square characters, as in the preceding class-group calculation. Run `gp -q ratio_four_thirds/verify_677_cover_local_descent.gp` with PARI/GP 2.17.4 or later.

At every finite prime outside the support the curve has good reduction in odd residue characteristic. A rational point acquires a half over the maximal unramified extension by halving its reduction and lifting through the formal group, where doubling is an isomorphism. Its Kummer class is therefore unramified and has even valuation in every local factor of the division field. This is why the ambient square-class space contains every global Kummer class.

For each prime $\mathfrak p$ of $K$, let $m$ count the primes of $L$ above it. Over the completion $K_{\mathfrak p}$, the Weierstrass cubic has $m$ irreducible factors. The rational 2-torsion has dimension $m-1$. An open subgroup of $E(K_{\mathfrak p})$ is isomorphic via the formal logarithm to an open additive subgroup of $K_{\mathfrak p}$. Taking the kernel and cokernel of doubling on this subgroup and its finite quotient gives

$$\dim_{\mathbb F_2} E(K_{\mathfrak p})/2E(K_{\mathfrak p})=m-1+
\begin{cases}[K_{\mathfrak p}:\mathbb Q_2],&\mathfrak p\mid2,\\0,&\mathfrak p\nmid2.\end{cases}$$

For each local factor of $L$, the verifier records the valuation parity and the unit class modulo squares. Unit classes are determined in the residue field at odd primes. At a prime above 2 with ramification index $e$, units reducing to 1 modulo the $(2e+1)$-st power of the maximal ideal are squares by Hensel's lemma. The finite unit group's even-order cyclic coordinates therefore give the remaining square-class bits. For a candidate Weierstrass abscissa $x$, the verifier checks that the completed-square cubic is a nonzero local square and records the class of $x-\theta$. It finds as many independent classes as the dimension formula requires, so the witnessed classes span the full local image. The rank bounds after including the primes above $2,3,5,7,181$ in order are $17,13,10,5,4$. [PARI/GP handbook, general number fields](https://pari.math.u-bordeaux.fr/dochtml/html-stable/General_number_fields.html)

The verifier also certifies that $P$ at $t=18/17$ and a point $Q$ at $t=6$ are independent. A good degree-one prime over 43 has 55 points on the reduction, ruling out rational 3-torsion over $K$. The reductions at the two degree-one primes over 29 have orders 24 and 30. Multiplying by 8 and 10, respectively, projects to groups of order 3. With the image of $P$ as generator in each group, the rows for $(P,Q)$ are $(1,1)$ and $(1,2)$, up to the choice of sign of $Q$. They are independent over $\mathbb F_3$, so the global classes in $E(K)/3E(K)$ are independent. This raises the lower bound and gives $2\le\operatorname{rank}E(K)\le4$.

Restriction from the resulting four-dimensional space to the square classes above 2 is injective. Every finite rational coordinate of a disjoint collision at ratio $4/3$ lies in one of the two disks $t\equiv2,6\pmod8$. For the center $c$ of each disk, the verifier checks that $c-r$ and $c-\beta$ have valuation less than $v(2)$ in every local factor of $L$ at 2. When $t-c$ is divisible by 8, Hensel's lemma then gives square ratios $(t-r)/(c-r)$ and $(t-\beta)/(c-\beta)$. The class of $x(t)-\theta$ is therefore constant on each disk. The two classes agree with the class of the known point $P$ at $t=18/17$. Injectivity forces every collision point in the cover to belong to $P+2E(K)$. The rational-coordinate points in that coset still need to be determined.

The verifier solves the duplication equation to find $R$ with $2R=P-Q$. The local Kummer classes of $P$ and $R$ at 2 are independent. Thus the group they generate is 2-saturated in $E(K)$. Indeed if $2T=aP+bR$ for integers $a,b$, local independence forces both coefficients even, and the absence of rational 2-torsion then gives $T=(a/2)P+(b/2)R$.

#### Any new rational coordinate requires rank at least three

The [dyadic halving verifier](../verification/ratio_four_thirds/verify_677_cover_dyadic_halves.gp) shows that every new rational coordinate $t\equiv2\pmod4$ would produce a class of $E(K)/2E(K)$ independent of $P$ and $R$. Run `gp -q ratio_four_thirds/verify_677_cover_local_descent.gp ratio_four_thirds/verify_677_cover_dyadic_halves.gp`. This is the restriction and local halving method of Selmer-group Chabauty. [Stoll, Chabauty without the Mordell–Weil group, §§2–3 and 9](https://mathe2.uni-bayreuth.de/stoll/papers/ratpts-selmer-2016-12-07.pdf)

Let $v$ be the valuation of $K_{\mathfrak p}$ at 2, normalized by $v(2)=6$. The local division algebra is a degree-one and a degree-two factor over $K_{\mathfrak p}$, both with the same ramification index over $\mathbb Q_2$. In particular $E(K_{\mathfrak p})[2]$ has order two. An integral local Weierstrass model has $v(a_1)\ge3$. Write $E_m$ for the formal subgroup with parameter $-x/y$ of valuation at least $m$ on this model. Its doubling series has linear coefficient 2, quadratic coefficient $-a_1$, and integral higher coefficients. Dividing the series by 2 on $\mathfrak p^m$ for $m\ge4$ gives the identity plus a strict contraction, so doubling maps $E_m$ bijectively to $E_{m+6}$. The formal logarithm is an isometry on $E_{10}$ and hence extends isometrically to $E_4$ by doubling and dividing its value by 2.

Take $c=18/17$ or $6$, with corresponding point $P_c=P$ or $Q$. Choose the analytic sign of the ordinate on the disk $t\in c+8\mathbb Z_2$ that agrees with $P_c$. Write $D_c(u)=P(c+u)-P_c$, and take $u$ with $j=v_2(u)\ge3$. The verifier checks that the valuations of $c-r$ and all three $c-\beta_i$ are less than 6. Therefore the cover ordinate divided by its value at $c$ is the product of the square roots close to 1 of $1+u/(c-\tau)$ over the four branch roots $\tau$. On the original Weierstrass model the ordinate $Y(c+u)$ satisfies $v(Y(c+u)-Y(c))>v(Y(c))+6$. The abscissa difference is $-x_{\rm scale}u/((c+u-r)(c-r))$. Using these valuations in the addition formula, the verifier checks that the squared slope dominates, and that the abscissa of $D_c(u)$ has valuation $44-12j$. The change to the integral model subtracts an abscissa shift of valuation greater than 8 and divides by a factor of valuation 28. Hence $D_c(u)$ lies in $E_{6j-8}$.

On the cover the invariant differential of the integral model is $-a\,dt/(2y(t))$, where $a$ is the scale in the change of Weierstrass coordinates and $y$ is the cover ordinate. Its value at $c$ has coefficient $\lambda_c$ of valuation $-8$. Integrating the inverse square-root series gives

$$\log D_c(u)=\lambda_c u\,(1+\epsilon),\qquad v(\epsilon)\ge7\quad(j\ge4).$$

Indeed the degree-$n$ term relative to $\lambda_c u$, for $n\ge1$, has valuation at least $n(6j-17)+6-6v_2(n+1)\ge n+6$. This uses $\binom{-1/2}{k}=(-1)^k\binom{2k}{k}/4^k$ and evenness of the central binomial coefficient for positive $k$. The same estimate holds for increments of valuation at least 4 around any point in the disk. For $j=3$, it shows $D_c(u)-D_c(8)\in E_{16}=4E_4$. For $j\ge4$ it shows $D_c(u)-2^{j-4}D_c(16)\in E_{6j-2}=2^{j-1}E_4$, since $u-2^j\in2^{j+1}\mathbb Z_2$. Adding an element of $2^{n+1}E(K_{\mathfrak p})$ preserves the Kummer classes of all depth-$n$ halves. Thus the four samples $D_c(8)$ and $D_c(16)$ control the whole of both disks.

The computation solves for halves using the duplication formula on abscissae. For an approximated parent abscissa $A$ and duplicated abscissa $F(x)/G(x)$, it expands $F(x)-A G(x)$ around each proposed root. Bounds on the coefficients, including the precision of $A$, certify disjoint Hensel balls around two roots. Each ball has a constant square class for $x-\theta$ and the ordinate is locally square by the norm identity. The two roots exhaust the abscissae of halves because local 2-torsion has order two.

For both samples $D_c(16)$ the first halves have classes zero and outside the dyadic Selmer image, respectively. Their difference is the nonzero local 2-torsion point, which therefore has class outside that image and has no local half. At the terminal depth, one for $D_c(8)$ and two for $D_c(16)$, exactly one of the two remaining classes is in the dyadic Selmer image. It is the same class for all four samples and lies outside the span of $P$ and $R$.

For any global point in the disk, reduction to the dyadic Selmer image is injective modulo 2. A zero local class therefore allows division by 2 globally. When $j\ge4$, the comparison with $2^{j-4}D_c(16)$ makes these divisions automatic through depth $j-3$: the other choices at each depth can only differ by the local 2-torsion point, whose class is outside the image. At depth $j-2$ the sole class in the image is the terminal class. The comparison with $D_c(8)$ gives the same conclusion directly if $j=3$. This yields an independent third class in $E(K)/2E(K)$ unless the original point has $t=c$.

This identifies the additional class a collision would require. At $t=18/17$ the two possible values of $X^2$ are $289$ and $578/383$. The first gives the overlapping starts $14,15$ and the second is nonintegral. At $t=6$ the two values are $2/17$ and $1/49$, neither of which is an integer.

#### Cassels–Tate pairing on the surviving cover

The four-dimensional space computed above is the 2-Selmer group. The checks at the primes in the support impose the full local images. Away from the support the division algebra is unramified and the elliptic curve has good reduction in odd residue characteristic. If there are $m$ local factors, the unramified unit square classes have dimension $m$ and their norm has dimension one, since the norm of each finite residue-field unit group is surjective. Thus the unramified norm kernel has dimension $m-1$ and equals the local Kummer image by the dimension calculation above. The infinite completions are complex.

The [pairing verifier](../verification/supplementary/verify_677_cover_pairing.gp) tests Fisher's formula on the terminal dyadic class and a complementary class. The [certificate data](../verification/supplementary/length_five_cassels_tate_data.gp) give three binary quartics of the same invariants and the local parameters used for the evaluation. The verifier checks their cubic invariants in the division field, identifies the first two classes in the 2-Selmer group, and verifies that the third class is their sum. Together with the classes of $P$ and $R$, the first two quartics give a basis. One way to construct the quartics is to solve the conic obtained by setting the $\beta^2$ coefficient of $(\beta-r)d Z^2$ to zero for a Selmer representative $d$. Writing the product as $A+B\beta$ after parametrizing the conic gives the binary quartic $-(A+rB)/x_{\rm scale}$. The verifier checks the resulting quartics by exact invariants and square classes. [Fisher, On binary quartics and the Cassels–Tate pairing, Theorem 3.1](https://arxiv.org/abs/2208.14977)

The local Hilbert symbols multiply to $+1$. In this choice of models, the negative symbols occur at a prime over 5 and a prime over 109. All primes outside the verified support satisfy the good reduction criterion in Fisher's Remark 3.3. The classes from $P$ and $R$ lie in the radical, so the pairing vanishes on the entire 2-Selmer group. In particular the image of the 4-Selmer group in the 2-Selmer group contains the terminal class.

To replay the pairing with PARI/GP 2.19.1, run `gp -q ratio_four_thirds/verify_677_cover_local_descent.gp ratio_four_thirds/verify_677_cover_dyadic_halves.gp supplementary/length_five_cassels_tate_data.gp supplementary/verify_677_cover_pairing.gp` from `src/verification`.

#### Exact rank of the surviving cover

Local minimisation of the first and third binary quartics followed by lattice reduction yielded $K$-points on both. Lifting through their conic parametrisations gave two more points on $E$. The [rank verifier](../verification/ratio_four_thirds/verify_677_cover_rank.gp) checks their exact Weierstrass coordinates and the dyadic Kummer classes of these points together with $P$ and $R$. The four classes are independent. The rank upper bound from the local descent therefore gives $\operatorname{rank}E(K)=4$. The four points generate a subgroup of finite odd index because they span $E(K)/2E(K)$. Their $2$-adic logarithms span the logarithms of $E(K)$. [Cremona, Fisher, and Stoll, Minimisation and reduction of 2-, 3- and 4-coverings of elliptic curves](https://msp.org/ant/2010/4-6/ant-v4-n6-p05-s.pdf)

Run `gp -q ratio_four_thirds/verify_677_cover_local_descent.gp ratio_four_thirds/verify_677_cover_rank.gp` to verify the points and the rank.

#### Exclusion of product ratio $4/3$ at length five

The [Chabauty verifier](../verification/ratio_four_thirds/verify_677_cover_chabauty.gp) shows that $18/17$ and $6$ are the only rational coordinates on the surviving cover with $t\equiv2\pmod4$. Neither lifts to disjoint blocks. Together with the exclusion of the other seven twists above, this rules out a length-five collision at ratio $4/3$.

Compute the formal logarithms of the four generators on the integral model at 2. The verifier doubles each generator until its formal parameter has valuation $m\ge10$, then rounds the parameter modulo $\mathfrak p^{m+78}$. This preserves the logarithm to that precision: the coefficients of the formal differential are integral, so the $k$-th logarithm coefficient has valuation at least $-6v_2(k)$, and the difference of the $k$-th powers of two such parameters has valuation at least that of their difference plus $(k-1)m$. Keeping degrees through 24 and dividing the logarithm by $2^{\lfloor m/6\rfloor}$ gives the scaled logarithm modulo $2^{12}\mathcal O_{K_{\mathfrak p}}$. Indeed the omitted terms have valuation after scaling at least $25(m-6)-6\lfloor m/6\rfloor\ge90$. Since 2 has one prime above it in $K$, a global integral basis is a $\mathbb Z_2$-basis of this local ring.

Write the four scaled logarithms in that basis as a six-row matrix. The four points generate a finite-index subgroup, so the logarithm of every global point lies in the $\mathbb Q_2$-span of these columns. Appending such a logarithm as a fifth column makes all five-row determinants vanish. The verifier computes the cofactor of each entry of the fifth column modulo $2^{12}$. Thus each determinant is a linear test on the integral coordinates of any integral scalar multiple of a candidate logarithm.

Use the centers $c=18/17$ and $c=6$ and the branch $D_c(u)$ defined above. Write $f_c(u)=g_4(c+u)/g_4(c)$ and $f_c(u)^{-1/2}=\sum_{n\ge0}b_nu^n$, with $b_0=1$. For $u=2^j s$ with odd $s\in\mathbb Z_2$ and $j\ge3$, test the scaled logarithm

$$\frac{8\log D_c(u)}{u}=(8\lambda_c)\sum_{n\ge0}\frac{b_n2^{jn}}{n+1}s^n.$$

The valuations of the branch denominators give the lower bound $16+n(6j-17)-6v_2(n+1)$ for the coefficient of $s^n$ when $n>0$. This is at least 5 for $j\ge3$: if $k=v_2(n+1)$, then $n\ge2^k-1$ and $16+2^k-1-6k\ge5$. For $n\ge129$ one has $v_2(n+1)\le n/16$, so terms after degree 128 vanish modulo $2^{12}$. The verifier computes the coefficients by comparing powers in $2 f_c B'+f_c'B=0$ for $B=f_c^{-1/2}$. It applies all six determinant tests to every odd residue of $s$ modulo $2^{12}$ for $j=3,4$, lifting residues one bit at a time. Both shells are empty at both centers.

For $j\ge5$ every nonconstant coefficient has valuation at least $6j-7$ by the same bound and $v_2(n+1)\le n$. The candidate therefore agrees with the tangent $8\lambda_c$ modulo $2^3\mathcal O_{K_{\mathfrak p}}$. The least 2-adic valuation of the determinant tests on either tangent is 2. This excludes all deeper shells. The remaining centers have the lifts computed above, and the verifier checks the two quadratic factorizations and the overlap in the only integral lift.

Run `gp -q ratio_four_thirds/verify_677_cover_local_descent.gp ratio_four_thirds/verify_677_cover_dyadic_halves.gp ratio_four_thirds/verify_677_cover_rank.gp ratio_four_thirds/verify_677_cover_chabauty.gp` from `src/verification`.

### Length six

**Theorem.** Two disjoint blocks of six consecutive positive integers have different least common multiples.

Run `gp -q curve_models/verify_677_small_length_curves.gp` to certify the four curve models, Mordell–Weil bases, and height estimates. Then run `python length_six/verify_677_length_six.py` to certify the lattice inequalities and search the remaining range. The latter uses Python 3.9 or later and the included [lattice certificate](../verification/length_six/length_six_dual_vectors.json).

Pair the outer, middle, and inner factors in each block. With $U=(n+1)(n+6)$ and $V=(m+1)(m+6)$, the three paired factors are $U,U+4,U+6$ and $V,V+4,V+6$. A collision therefore gives an integral point on

$$aV(V+4)(V+6)=bU(U+4)(U+6).$$

The four projective cubics are smooth and each has the rational point $[0:0:1]$. Taking it as the origin, the verifier builds the map from the pencil of lines through the origin and Connell's quartic-to-Weierstrass transformation, checks it in the function field, and computes the minimal Weierstrass equation. It certifies the Mordell–Weil group as $\mathbb Z^3$ with the basis below: `ellrank` bounds the rank by the 2-Selmer rank, a complete point search gives a lower bound for the canonical height, Hermite's bound limits the index to less than 4, and `ellsaturation` removes the primes 2 and 3. The invariants are listed in the order $[a_1,a_2,a_3,a_4,a_6]$. [Magma documentation, Mordell–Weil certification flags](https://magma.maths.usyd.edu.au/magma/releasenotes/2/21/)

| $b/a$ | Minimal Weierstrass invariants | Basis |
| ---: | --- | --- |
| $2$ | $[0,-1,0,-65,261]$ | $(13,-38), (-4,21), (-1,-18)$ |
| $5/2$ | $[0,1,0,-1633,32963]$ | $(-7,210), (23,-90), (839/25,16338/125)$ |
| $5$ | $[0,-1,0,-408,6912]$ | $(12,-60), (-18,-90), (-3,-90)$ |
| $10$ | $[0,1,0,-1633,97763]$ | $(-13,342), (14,279), (-37,-330)$ |

For integral points on the original cubic, recover the starts using $4U+25=(2n+7)^2$ and $4V+25=(2m+7)^2$. Require $n\ge0$, $m\ge n+6$, and check the LCMs. In Weierstrass coordinates the cubic integrality condition involves the denominators of the inverse map. The verifier also computes the image of the unique real point $[1:\sqrt[3]{b/a}:0]$ at infinity, which is the point approached by the positive branch as $U\to\infty$. The general cubic elliptic logarithm method uses this image and a Mordell–Weil basis to bound the coefficients of integral points. [Stroeker and de Weger, Acta Arithmetica 87 (1999)](https://deweger.net/papers/%5B29%5DStdW-EllCubic-ActaArith%5B1999%5D.pdf)

#### An upper bound on the elliptic logarithm

Write $F(s)=s(s+4)(s+6)$ and let $\varphi$ be the map to the minimal Weierstrass equation. The invariant differential $dx/(2y)$ pulls back to $2\,dU/(a F'(V))$ in all four models. Both are regular differentials on a smooth genus-one curve, so the constant ratio can be evaluated at one point, here $(U,V)=(-4,-6)$ where $dV/dU=-2b/(3a)$. The verifier checks this ratio in exact arithmetic. It also verifies negative discriminant, so each real Weierstrass curve is connected.

Let $Q_\infty=\varphi([1:\sqrt[3]{b/a}:0])$ and $P=\varphi([U:V:1])$ with $V>U\ge6$. Integrating along the positive branch gives a real lift $L(P)$ of the elliptic logarithm difference from $P$ to $Q_\infty$. Along the branch, $F'(V)=3V^2+20V+24>3U^2$, so

$$0<L(P)=\int_U^\infty\frac{2\,ds}{a F'(V(s))}<\frac{2}{3aU}.$$

We have $V<4U$, since $V^3<F(V)=(b/a)F(U)\le10(10/3)U^3$. For integer $U,V$, the two homogeneous quadratic coordinates giving $x(P)$ can be scaled by a common denominator to have integer coefficients. Their values at $(U,V,1)$ have absolute value at most $H U^2$, where $H$ is the larger of their sums of absolute coefficients weighted by $4^{\deg_V}$ term by term. The resulting $H$ values for $b/a=2,5/2,5,10$ are $510,18417,5436,90618$, respectively. The forward map denominator is nonzero here since $F(V)/F(U)>V/U$. With $h_x$ the logarithmic rational height of $x(P)$, this gives

$$h_x(P)\le 2\log U+\log H,\qquad 0<L(P)<\frac{2\sqrt H}{3a}\exp(-h_x(P)/2).$$

#### Relating the upper bound to the group coefficients

For a nontorsion rational point with $x=A/B$ in lowest terms, use the homogeneous duplication polynomials $f_h(A,B),g_h(A,B)$ of degree four. They are obtained from $f(t)=t^4-b_4t^2-2b_6t-b_8$ and $g(t)=4t^3+b_2t^2+2b_4t+b_6$, where $b_i$ are the usual Weierstrass invariants. The verifier expresses $1,t^7$ in the basis $t^i f,t^i g$ for $0\le i\le3$ by rational matrix inversion. Clearing a common denominator $d$ gives identities expressing $dB^7,dA^7$ as combinations of $f_h,g_h$ with integral cubic coefficients.

Let $M=\max(|A|,|B|)$. The identities imply that the common gcd of the two duplication coordinates divides $d$. They also give a lower bound on the larger of their absolute values by comparing the identity for the larger of $|A|,|B|$ against the sums of absolute coefficients of the cubic multipliers. After dividing by the gcd, the resulting height lies between $M^4/2^q$ and $2^q M^4$. The upper bound uses the sums of absolute coefficients of $f_h,g_h$. The verifier obtains $q=33,56,48,60$ in the order of the table.

Thus $|h_x(2P)-4h_x(P)|\le q\log 2$. Define $h_\infty(P)=\lim_{j\to\infty}4^{-j}h_x(2^jP)$, twice the canonical height in the convention used here. Telescoping gives $|h_x(P)-h_\infty(P)|\le(q/3)\log 2$. At $j=5$ we estimate $h_\infty(P)/\log2$ using the binary length of the largest absolute reduced coordinate of $x(2^j P)$. The error is at most $\epsilon=(1+q/3)/4^j$. Apply this to the three basis points and their pairwise sums. The diagonal errors of the resulting rational height pairing matrix are at most $\epsilon$ and the off-diagonal errors are at most $3\epsilon/2$, so the operator norm of the error is at most $4\epsilon$. The verifier checks that subtracting $(4\epsilon+1/100)I$ from the estimated matrix leaves a positive definite matrix. It does so by testing the leading principal minors with rational arithmetic.

For $P=\sum_{i=1}^3 m_i P_i$, this proves $h_x(P)\ge(\sum_i m_i^2/100-q/3)\log2$. The preceding logarithm estimate therefore gives, uniformly for the four cubics,

$$0<L(P)<2^{18-\sum_i m_i^2/200}.$$

#### Applying David's lower bound

The real period $\omega$ is $\int_e^\infty dx/\sqrt{f(x)}$, where $e$ is the unique real root of $f(x)=x^3+a_2x^2+a_4x+a_6$. Write the other roots as $r\pm is$, with $s>0$. The [Python verifier](../verification/length_six/verify_677_length_six.py) certifies $e<100$, $|e-r|<200$, and $s>1$. Substituting $x=e+t^2$ gives

$$\omega=2\int_0^\infty\frac{dt}{\sqrt{(t^2+e-r)^2+s^2}}.$$

On $[0,20]$ the integrand including the factor 2 is at most 2, and for $t\ge20$ it is at most $4/t^2$. Thus $\omega<41$. For $x\ge100$, $f(x)<2x^3$, giving $\omega>\sqrt2/10$. In particular, $0<L(P)<1/9<\omega$. Choose real logarithms $\lambda_\infty,\lambda_1,\lambda_2,\lambda_3$ in $[-\omega/2,\omega/2]$ for $Q_\infty$ and the three basis points. Then $L(P)=\lambda_\infty-\sum_i m_i\lambda_i-m_0\omega$ for an integer $m_0$. With $M=\max_i |m_i|$ we have $|m_0|\le 4M+2$.

Use the model $y'^2=4x'^3-g_2x'-g_3$ of David's Theorem 2.1, with $x'=x+a_2/3$ and $y'=2y$. The invariant differential is unchanged. Apply the theorem with five terms, each logarithm divided by $128$, including the term $\omega/128$. The algebraic points for the divided logarithms are preimages under multiplication by $128$. Over the cubic field of $Q_\infty$, each preimage has degree at most $128^2$, because the fiber has $128^2$ points. Their common field therefore has degree $D\le3\cdot128^{10}<10^{22}$. The coefficient of the additive term is zero, and the five remaining coefficients are $1,-m_1,-m_2,-m_3,-m_0$. [David, Théorème 2.1](https://smf.emath.fr/system/files/filepdf/MSMF_1995_2_62__1_0.pdf)

Take $E=\exp(1)$ in that theorem, $\log V_i=300$ for all five terms, and $\log B=\max(300,\log(4M+2))$. The necessary height and period estimates are as follows.

- The verifier checks $|j|<5000$ and the rational heights of the short model. In particular $h=\max(1,h(j),h(1,g_2,g_3))<100$. For a reduced period basis $(\omega_1,\omega_2)$, with $\tau=\omega_2/\omega_1$ in the standard fundamental domain, the estimate $\Im\tau\le\log(|j|+1193)/(2\pi)$ used by David gives $\Im\tau<2$. Hence $|\tau|<3$ and $\sqrt{\Im\tau}>3/4$. At least one basis period has nonzero real part. Adding it to its conjugate produces a nonzero real period, so $\omega\le6|\omega_1|$. Each divided logarithm $u_i$ therefore satisfies $|u_i|\le\omega/128<1$ and $|\omega_1|\sqrt{\Im\tau}/(\sqrt{3\pi}|u_i|)>4$. These bounds give both the analytic term in condition (3) and the restrictions on $E$ in condition (4). [David, §6.5](https://smf.emath.fr/system/files/filepdf/MSMF_1995_2_62__1_0.pdf)
- For the algebraic height, the duplication bound with $q\le60$ extends to the absolute logarithmic height over number fields. At each archimedean place the degree-seven identities give a lower factor $d/A$, where $A$ is the maximum coefficient sum for the two integral multiplier lists. At each nonarchimedean place they give the lower factor $|d|_v$. After summing the local logarithms the product formula cancels the $d$ terms. The upper factor is the coefficient sum bound at the archimedean places and 1 elsewhere. Thus again $h_\infty\le h_x+(q/3)\log2$. For each basis point $h_x<\log1000$. The same holds for $Q_\infty$, since its $x$ coordinate is integral over $\mathbb Z$ and its conjugates have absolute value below 1000. The verifier checks this from the polynomial in $\rho=\sqrt[3]{b/a}$ using $|\rho|<3$ and the algebraic integer $a\rho$. On the model of David's theorem, $h(1,x',y')\le (5/2)h_x+O(1)$ by $x'=x+a_2/3$ and the cubic equation for $y'^2$. Taking the quadratic limit gives David's canonical height at most $(5/2)h_\infty<68$ for each undivided point. The height decreases by a factor $128^2$ on taking the preimages, and the point for $\omega/128$ is torsion.

These estimates satisfy all four conditions of Theorem 2.1. Its constant $C$ for five terms is less than $10^{160}$. Also $\log(DE)<53$. The theorem applied to the nonzero form $L(P)/128$ gives

$$-\log|L(P)/128|<
10^{439}(\log B+53)(\log\log B+153)^6.$$

Here $D^{12}<10^{264}$ and $\prod_i\log V_i<10^{15}$. If $M\ge10^{250}$, put $t=\log M$. Then $\log B+53<2t$ and $\log\log B+153<t$. The upper bound already obtained for $L(P)$ would force $M^2/500<2\cdot10^{439}t^7$. This inequality fails at $M=10^{250}$, using $t<1000$ there, and $e^{2t}/t^7$ is increasing for $t>7/2$. Thus every candidate has $M<10^{250}$.

#### Exact lattice separation and exhaustive search

Set $S=10^{1020}$ and use the normalized logarithms $\ell_i=\lambda_i/\omega$ and $\ell_\infty=\lambda_\infty/\omega$. The Python verifier computes the floors $A_i=\lfloor S\ell_i\rfloor$ and $A_\infty=\lfloor S\ell_\infty\rfloor$ with outward-rounded dyadic intervals. For the numerical formula, put $d=e-r$, $R=\sqrt{d^2+s^2}$, and $\mu=(1-d/R)/2$. In the period integral substitute $t/\sqrt R=\tan(\theta/2)$. It follows that the normalized logarithm of a point of coordinate $x$ is the sign of $-y$ times

$$\frac{1}{4K(\sqrt\mu)}\int_\theta^\pi (1-\mu\sin^2 u)^{-1/2}\,du,
\qquad \tan^2(\theta/2)=\frac{x-e}{R}.$$

The complete integral is $R_F(0,1-\mu,1)$. The incomplete integral from zero to $\theta$ for $\theta<\pi/2$, or from zero to $\pi-\theta$ for $\theta>\pi/2$, is $\sin\theta\,R_F(\cos^2\theta,1-\mu\sin^2\theta,1)$. The verifier encloses $R_F$ by repeated duplication and then bounds it between the inverse square roots of the largest and smallest arguments, by monotonicity and the equal-argument formula. Square roots and all rounding use integer arithmetic. [NIST DLMF, §19.25(i)](https://dlmf.nist.gov/19.25.i) · [NIST DLMF, duplication formula 19.26.18](https://dlmf.nist.gov/19.26.E18)

Consider the lattice in $\mathbb Z^4$ consisting of vectors $(m_1,m_2,m_3,\sum_i m_i A_i+m_0 S)$, with target $T=(0,0,0,A_\infty)$. The included certificate gives a multiplier $k$ for each ratio. Form a vector $\mathbf d$ whose last coordinate is $k$ and whose first three coordinates are the least absolute residues of $-k A_i$ modulo $S$. Its dot product with every lattice vector is a multiple of $S$. The verifier proves

$$\operatorname{dist}(k A_\infty,S\mathbb Z)^2>
(6\cdot10^{250})^2\|\mathbf d\|^2.$$

By Cauchy–Schwarz this puts the target at distance greater than $6\cdot10^{250}$ from the lattice. Magma's LLL algorithm was used to find the multipliers. Only the displayed integer inequality is needed to check them.

If $0<L(P)/\omega\le1/S$, rounding each normalized logarithm down gives a lattice vector with first three coordinates of absolute value at most $10^{250}$ and last coordinate within $2+3\cdot10^{250}\le5\cdot10^{250}$ of $A_\infty$. Its distance to $T$ would be less than $6\cdot10^{250}$. Therefore $L(P)>\omega/S$. Together with $L(P)<2/(3aU)$ and $\omega>1/10$, this gives $U<7S$, so $n<3\cdot10^{510}$.

The Python verifier checks the defect ratios and runs the exact continued-fraction search described below with earlier start $n\le 3\cdot10^{510}$ and unrestricted later start. It finds no collision. This completes the proof for length six.

### Lean reductions for lengths five and six

Two Lean reductions put the case analysis above into the Left to Solve proof tree. Lean checks that the hypotheses imply the open step. The hypotheses themselves are the curve statements proved above, which Lean does not check. The [Lean folder](../lean/README.md) lists the files and how to check them. Both compile against formal-conjectures `9097e2f90e66` with Lean 4.33.1, depend only on `propext`, `Classical.choice` and `Quot.sound`, and pass Left to Solve's `tools/lint.py`.

- **Length five**, `Erdos677.erdos_677.R2.H2.R1.H1.R1`. The parent step is the equation $R(n+3)P_5(m)\ne R(m+3)P_5(n)$ for $m\ge n+5$, where $R$ is the defect at the centre. The reduction proves that the reduced defect ratio is one of the seven ratios in the table above, and groups them into four hypotheses because the site allows at most four. `H1` covers $2$ and $4$, `H2` covers $3/2$, $6$ and $12$, `H3` covers $3$ and `H4` covers $4/3$. `H1` and `H2` are plain product equations, matching the lattice proofs, which treat every product solution. `H3` and `H4` keep the defect residues of the centres, since the proofs at those two ratios use them. [File](../lean/length-five/Erdos677.erdos_677.R2.H2.R1.H1.R1.lean)
- **Length six**, `Erdos677.erdos_677.R2.H2.R1.H2.R1`. The parent step covers all $k\ge6$. `H1` is the length-six case as the cubic equation $D_6(n)\,F(V)\ne D_6(m)\,F(U)$ with $U=(n+1)(n+6)$, $V=(m+1)(m+6)$ and $F(s)=s(s+4)(s+6)$, and `H2` is $k\ge7$. The file proves $D_6(n)=2^{2+[n\bmod4\ge2]}\cdot3\cdot5^{[n\equiv4\ (5)]}$ in Lean. With the parent's five-window formula $R\,M_5=P_5$, the defect is $\gcd(P_5,R(n+6))$, which divides $120R$ because $P_5+120=(n+6)(n^4+9n^3+31n^2+39n+40)$. A table of 2880 residues checked by `decide` gives its value. Product and defect equations together are equivalent to equal LCMs, so `H1` is exactly the statement proved in [the length-six proof](#length-six). [File](../lean/length-six/Erdos677.erdos_677.R2.H2.R1.H2.R1.lean)

Splitting the length-six `H1` into its four ratios $2,5/2,5,10$ needs a further reduction, which the site accepts only after this one is merged. Proving any hypothesis in Lean would need elliptic or genus-two logarithm bounds, Mordell–Weil bases, or Chabauty, none of which Mathlib has.

## Genus-six quotients at length seven

### Status of length seven

The exact search excludes earlier starts through $2^{134217728}$ for all 22 ratios. The length-five method would require a certified Mordell–Weil group of the genus-six quotient Jacobian at each ratio, followed by abelian logarithm bounds and lattice reduction. At ratio five the rank is at least eleven, above the standard affine Chabauty thresholds. The septic Jacobian has rank at least twenty. The [torsion modules](#irreducible-torsion-modules-at-ratio-five) are irreducible at $2$, $3$ and $7$. A rank upper bound and a finite-index subgroup are still needed for the logarithm calculation. The ratio-five three-division Runge class covers only one of at least $3^9$ classes and has [no computable cutoff](#size-of-the-three-division-runge-class). The [two-position approximation](#approximation-from-two-symmetric-positions-at-pell-lengths) needs an effective irrationality exponent below $14/5$ for $(b/a)^{2/7}$. Rescaled hypergeometric bounds reach $3.74$ at best within the tested range. The [sharp contact bound](#the-sharp-contact-bound-for-arbitrary-cusp-values) proves that every rational function on the septic has cusp contact per degree at most $14/5$, after the degree is divided by seven as in the two-position approximation.

For each of the [22 defect ratios](#exact-exclusion-through-a-larger-bound-at-length-seven), let $C$ be the projective closure of $aF(Y)=bF(X)$ with $F(X)=X(X^2-1)(X^2-4)(X^2-9)$. The points at infinity are the seven distinct points $[1:t:0]$ with $t^7=b/a$. A singularity on the affine chart would require $F'(X)=F'(Y)=0$. The polynomial of critical values, up to its leading scalar, is given by

$$R(z)=\operatorname{Res}_X(F'(X),F(X)-z)
 =823543z^6-8131898880z^4+5276639821824z^2-619173642240000.$$

The [PARI/GP check](../verification/length_seven_curves/verify_677_length_seven_curves.gp) certifies that $R(z)$ and $R((b/a)z)$ are coprime at one prime in $\{11,13,17\}$ for every ratio. These primes also preserve distinct points at infinity since $p\nmid 7ab$. Hence each septic is smooth over $\mathbb Q$, and the indicated prime gives good reduction. Its genus is $15$.

The involution $(X,Y)\mapsto(-X,-Y)$ fixes the origin and each of the seven points at infinity. Riemann–Hurwitz gives genus six for the smooth quotient $D$. Since the involution negates $X$ and fixes $t=Y/X$ and $u=X^2$, the latter generate the invariant field. They give the cubic model

$$ (at^7-b)u^3-14(at^5-b)u^2+49(at^3-b)u-36(at-b)=0.$$

Projection to $t$ has degree three. On $C$ a generic line $Y=tX$ meets the septic at the origin and six other points, which form three pairs under the involution. The 49 points with $X,Y\in\{-3,\ldots,3\}$ give 25 rational points on $D$, including the image $O$ of the origin. A collision requires a point on the quotient with $u$ an integer square and $t\sqrt{u}$ a positive integer. These two centers must also obey the gap and defect conditions. The finite-field models at the certified primes inherit the same tame involution.

The discriminant in $u$ has degree sixteen in $t$ and is squarefree for each ratio. Its roots account for the sixteen simple branch points of the trigonal map by Riemann–Hurwitz. The verifier factors it over $\mathbb Q$. It is irreducible for 21 ratios. At ratio $5$ it factors as $t+2$ times an irreducible polynomial of degree fifteen, up to a nonzero scalar.

Write $c=b/a$. The fiber at $t=c$ contains $O$ and the two rational points with $u=7/(c^2+c+1)$ and $u=7/(c^2-c+1)$. The factorization follows by setting $t=c$ in the cubic and taking out $u$. This gives two additional rational points whenever the corresponding $u$ is outside $\{1,4,9\}$. Four other split fibers, at $t=0,\infty,1,-1$, come from the grid.

The real positive branch of $aF(y)=bF(x)$ has $y>x$ for $x\ge4$ and $y/x\to\alpha=(b/a)^{1/7}$ as $x\to\infty$. Let $P$ be the quotient point with centers $X,Y$ on this branch and $Q$ the image of $[1:\alpha:0]$. The plane-curve adjunction differentials are $P_0(x,y)\,dx/(aF'(y))$ for monomials $P_0$ of total degree at most four. The two degree-one and four degree-three monomials give the six invariant differentials. In particular $\omega=x\,dx/(aF'(y))$ descends to $D$. Since $F'(y)>2y^6$ for $y\ge4$,

$$0<\left|\int_Q^P\omega\right|
 =\int_X^\infty\frac{x\,dx}{aF'(y(x))}
 <\frac{1}{8a X^4}.$$

The interval on the real branch fixes the logarithm of $[P-Q]$ in the Jacobian. This supplies the upper bound needed to adapt the [length-five Abelian logarithm argument](#effective-finiteness-for-five-length-five-ratios). The next arithmetic input is a certified rank and a finite-index subgroup of $\operatorname{Jac}(D)(\mathbb Q)$, starting with the classes of the 25 grid points relative to $O$. A numerical cutoff would also require certified height and period bounds in genus six.

### Simple Jacobians at all 22 ratios

At the good primes among $p=11,13,17,19$, the [point-count verifier](../verification/length_seven_curves/verify_677_length_seven_frobenius.cjs) computes $\#D(\mathbb F_{p^j})$ for $1\le j\le6$ by counting on the septic and its twist by the simultaneous negation. If $C'$ is that twist over $\mathbb F_q$, then $2\#D(\mathbb F_q)=\#C(\mathbb F_q)+\#C'(\mathbb F_q)$. Indeed the Frobenius action on a two-element fiber over an $\mathbb F_q$-point is either the identity or the swap. Each one-element fiber contributes one point to each count. For a nonsquare $\delta$, the affine twist replaces the polynomial $F(x)$ by $x(\delta x^2-1)(\delta x^2-4)(\delta x^2-9)$. The two projective curves have the same infinity equation $t^7=b/a$. A histogram of polynomial values counts the affine pairs, and the generator cycle verifies the finite-field representation.

The [PARI/GP check](../verification/length_seven_curves/verify_677_length_seven_curves.gp) recovers each Frobenius polynomial $f$ by the Newton identities and the reciprocal relation. For every ratio it finds two good primes with irreducible $f$ and no root-of-unity quotient among distinct eigenvalues. The latter test factors $\operatorname{Res}_x(f(x),f(zx))$ and checks that its only cyclotomic factor is $z-1$. This ensures that every positive power of the Frobenius has distinct eigenvalues and still generates the degree-twelve field $\mathbb Q(\pi)$, since its twelve conjugates remain distinct. By the Frobenius centralizer argument, the full geometric endomorphism algebra of the reduction is $\mathbb Q(\pi)$. Indeed every geometric endomorphism is defined over some finite extension, and each extension has the same centralizer. The reduction and hence the original Jacobian are geometrically simple.

At the two primes the Rosati-fixed fields $\mathbb Q(\pi+p/\pi)$ have degree six, normal closure group $S_6$, and distinct field discriminants. The geometric Rosati-symmetric endomorphisms of the original Jacobian embed into both fields by good specialization. A degree-six field with normal closure group $S_6$ has no proper nontrivial subfield, by maximality of the point stabilizer. The image is itself a subfield, since the geometric endomorphism algebra already embeds in a commutative field and Rosati is then an automorphism. Distinct discriminants rule out an isomorphism between the two degree-six fields. The common symmetric algebra therefore consists of scalars, and the geometric Néron–Severi rank is one at every ratio. In particular the quotient admits no direct map, even after a field extension, to a curve of positive genus below six. [Tate, Endomorphisms of abelian varieties over finite fields](https://pazuki.perso.math.cnrs.fr/index_fichiers/Tate66.pdf)

Rational torsion injects at each odd good prime over $\mathbb Q$, so its order divides the greatest common divisor of the computed reduction orders. The primes $11,13,17,19$ give trivial torsion for 18 ratios. At $12$, $4/3$, $20$, and $5/3$ they give bounds of $8$, $4$, $2$, and $2$, respectively. The [cover verifier](../verification/length_seven_curves/verify_677_length_seven_covers.py) adds the good primes $23$ and $29$ and obtains trivial torsion at all 22 ratios. For $c=5$ the orders at $11,13,17,19$ used below are $10494744$, $20803743$, $88811768$, and $120323308$. [Siksek, Jacobians of Curves, Corollary 5.1](https://samirsiksek.github.io/siksek.github.io/modcurves2.pdf#page=29)

### Two independent divisor classes at ratio five

Write $P_{x,y}$ for the image of a grid point $(x,y)$ on $D$, and set $A=[P_{2,0}-P_{1,0}]$ and $B=[P_{1,1}-P_{1,0}]$. The [rank verifier](../verification/length_seven_curves/verify_677_length_seven_ratio_five_rank.py) computes their orders after projecting each reduction to the 2-primary part by multiplication by $\#J(\mathbb F_p)/8$. The orders of $A,B$ are $4,8$ at $11$ and $2,1$ at $17$. If $mA+nB=0$ is a nonzero relation, torsion-freeness allows $(m,n)$ to be chosen primitive. The reduction at $17$ forces $m$ even and hence $n$ odd. At $11$, the projection of $nB$ has order eight and that of $mA$ has order at most four, a contradiction. Thus the Mordell–Weil rank is at least two.

The verifier uses Riemann–Roch arithmetic with $D_0=2H$, where $H$ is the sum of the seven cusps on $D$. In $L(jD_0)$ for $j=1,2,3$, use the even-total-degree monomials in $x,y$ of degree at most $4j$ and $y$-degree less than seven. These descend from the septic. Reduction by the monic relation in $y$ preserves the degree and parity bounds. The evaluation ring is the product of the order-four truncated local rings at the 24 nonorigin grid orbits. Each orbit is unramified in the double cover, so $x-x_0$ is a parameter on the branch with $y$ expanded by Hensel lifting. The total evaluation degree $96$ exceeds $\deg(6D_0)=84$, giving injectivity in all operations below. The effective representative for $[P-P_{1,0}]$ is $2E+P-P_{1,0}$, with $E$ the fiber $x^2=1$ on $D$. Indeed $\operatorname{div}(x^2-1)=E-H$.

Represent $[D_i-D_0]$ by $W_i=L(2D_0-D_i)$ for effective $D_i$ of degree $14$. The product space $W=W_1W_2=L(4D_0-D_1-D_2)$ uses surjectivity of multiplication for the two line bundles of degree $14\ge2g+1$. Select a nonzero $f\in L(3D_0)$ satisfying $fL(D_0)\subset W$. Since $L(D_0)$ is base point free, this condition is equivalent to $f\in L(3D_0-D_1-D_2)$. Put $D_3=\operatorname{div}(f)+3D_0-D_1-D_2$. The space of $g\in L(2D_0)$ with $gW\subset fL(3D_0)$ is $L(2D_0-D_3)$, by base point freeness of the line bundle defining $W$. It represents the negative of the sum. The zero test likewise asks for a nonzero $g\in L(D_0)$ with $gL(D_0)\subset W_i$, equivalent to $L(D_0-D_i)\ne0$. An upper rank bound remains necessary to turn independence into a finite-index certificate. [Khuri-Makdisi, §§2–3](https://arxiv.org/abs/math/0409209)

### Seven independent divisor classes at ratio five

Use the classes $[P_{x,y}-P_{1,0}]$ with $(x,y)=(2,0),(1,1),(1,2),(1,3),(2,1),(2,2),(2,3)$ in this order. Put $p=13$ and $N=\#J(\mathbb F_{13})=20803743$. Multiplication by $N$ followed by reduction modulo $p^2$ gives a homomorphism from $J(\mathbb Q)$ to the formal kernel $\ker(J(\mathbb Z/p^2)\to J(\mathbb F_p))$, identified with $H^1(D_{\mathbb F_p},\mathcal O_D)$. The seven images have rank six. Their space of relations over $\mathbb F_{13}$ is spanned by $(7,5,5,8,9,1,1)$.

For the tangent calculation, the verifier performs the section arithmetic above modulo $p^2$, using the same four-term jets. Row pivots are chosen modulo $p$ and the corresponding invertible block is inverted modulo $p^2$. The verifier checks that the resulting row basis spans the original rows over $\mathbb Z/p^2$, so every kernel calculation also accounts for the lifted equations.

Let $W_D$ represent a class reducing to zero. Over the residue field choose $h_D$ with divisor $D-D_0$ by solving for $h_D\in L(D_0)$ with $h_D L(D_0)\subset W_D$. Write $h=(x^2-1)^2$, with divisor $2E-D_0$. To normalize the representative, take the negative of the class by the section algorithm with $D_2=D_0$. Choose its section to reduce to $h_Dh$. The resulting effective divisor reduces to $2E$ and represents the negative class. At the seven points of $E$, put $z=x-1$. Each local cluster therefore deforms $z^2$ to $z^2+p(Az+B)$ modulo $p^2$. Substitution into the four-term sections of its ideal recovers $A,B$ uniquely. A section with $z^2$ coefficient a unit exists because the relevant degree-fourteen line bundle is base point free.

The relative local divisor gives the additive transition principal part $A/z+B/z^2$, up to the common orientation sign for the tangent of a divisor. By residue duality its pairing with $(w_0+w_1z+\cdots)\,dz$ is $Aw_0+Bw_1$. The verifier sums these pairings over $E$ for the six differentials $x,y,x^3,x^2y,xy^2,y^3$ times $dx/F'(y)$. This computes the six formal coordinates up to a common sign.

At $11$, multiply each reduction by $\#J(\mathbb F_{11})/13=807288$. The linear combination with the displayed coefficients has order $13$ in this projection, so no nonzero multiple of the tangent relation modulo $13$ can be a relation at both primes. A nonzero integral relation among the seven rational classes could be taken primitive by torsion-freeness, and would remain nonzero modulo $13$. Thus these classes are independent and the rank is at least seven. Replay both rank calculations with `python length_seven_curves/verify_677_length_seven_ratio_five_rank.py` with python-flint installed.

### Eleven independent divisor classes at ratio five

Let $G=J_H$ be the generalized Jacobian for the reduced modulus $H$, and write $J=\operatorname{Jac}(D)$. Its torus has rational points $K^\times/\mathbb Q^\times$ with $K=\mathbb Q[t]/(t^7-5)$. The torus element $\delta(a)$ is the class of $\operatorname{div}(g)$ for any $g$ with $g(H)=a$. Let $\Gamma\subset G(\mathbb Q)$ be generated by $[P-P_{1,0}]$ over the nonorigin grid orbits. Its image in $J(\mathbb Q)$ has rank at least eleven.

**Generalized Jacobian arithmetic.** In the section algorithm, keep the pair $(W_D,a)$ representing $[D-B]+\delta(a)$ with $B=2E$ and $h=(x^2-1)^2$. The coefficient of the maximal allowed pole of $f\in L(3D_0)$ at $H$ is the value $f_\infty=(s^6f)|_H$ for $s=1/x^2$. It is read off from the seven degree-twelve monomials as a polynomial in $t$. Choose a section for which $f_\infty$ is a unit. At every factor of the cusp algebra the degree-fourteen line bundle defining the sections is base point free. A linear combination that is nonzero at the factors already treated can be adjusted by a suitable multiple of a section nonzero at the next factor, since at most one scalar is excluded per factor and $p>7$. The resulting divisor $D_3$ stays away from $H$. The function $f/h^3$ has divisor $D_1+D_2+D_3-3B$ and value $f_\infty$ at $H$. The label for the negative sum is therefore $(a_1a_2 f_\infty)^{-1}$.

**Twelve formal directions at 13.** Put $N=\#J(\mathbb F_{13})=20803743$ and $e=13^2-1=168$. The factor degrees of the cusp polynomial are $1,2,2,2$, so multiplication by $eN$ kills reduction in $G(\mathbb F_{13})$. After multiplying by $N$, use the negative-sum algorithm with $D_2=B$ and choose $f$ to reduce to $h_Dh^2$, where $\operatorname{div}(h_D)=D-D_0$ in the residue field. The output effective divisor reduces to $B$. Its tangent modulo $13^2$ is computed by the seven order-two deformations above, now paired with the twelve odd-degree monomials of total degrees $1,3,5$ times $dx/F'(y)$. These logarithmic differentials span $H^0(D,\Omega^1(H))$ by adjunction on the septic and residue duality. At a cusp, the degree-five term $x^{5-j}y^jdx/F'(y)$ has residue $-t^{j+1}/70$ and the lower-degree terms have residue zero.

For the six regular and six logarithmic coordinates, multiply the deformation pairing by $e$ and add the torus pairing. With the orientation of the preceding section, the torus pairing for a differential $\omega$ is $-\operatorname{Tr}_{\mathbb F_{13}[t]/(t^7-5)/\mathbb F_{13}}(\operatorname{res}_H(\omega)(a^e-1)/13)$. The relative sign follows from the residue theorem applied to a principal divisor and its value at $H$. The verifier also checks that the grid sums for $\operatorname{div}(t\pm1)$ match their cusp labels and that the differences of the $x^2$ fibers have zero coordinates. The formal image of $\Gamma$ modulo $13^2$ has rank twelve. Three units of $K$ with norms of absolute value one also have independent toric logarithms modulo $13$.

**Four finite directions.** At $11$ project the ordinary Jacobian reduction to order $13$ by multiplication by $\#J(\mathbb F_{11})/13$. At $17$ and $53$, multiply the generalized reduction by $\#J(\mathbb F_p)$, which is prime to $13$. This leaves a torus element. Normalize its label to have value one at the linear cusp factor. The remaining factors have degrees $6$ at $17$ and $3,3$ at $53$. Raising to $(p^d-1)/13$ in the degree-$d$ factors projects onto groups of exponent $13$, with dimensions one and two respectively. All four maps are homomorphisms, with the signs at $17$ and $53$ fixed by the negative-sum normalization.

The [generalized rank verifier](../verification/length_seven_curves/verify_677_length_seven_generalized_rank.py) starts with the kernel of the twelve formal coordinates on the 23 generators. Two vectors have nonzero images at $11$ and $17$, with scaling factors $9$ and $6$ respectively from the first vector to the second. Two more vectors vanish at both primes and have independent images at $53$. The joint image has dimension sixteen over $\mathbb F_{13}$. There is no rational $13$-torsion in $G$: such torsion must map to zero in the torsion-free $J(\mathbb Q)$, and if $u^{13}\in\mathbb Q$ for $u\in K^\times$, then $N_{K/\mathbb Q}(u)^{13}=(u^{13})^7$ forces $u^{13}$ to be a rational thirteenth power. The real embedding then forces $u\in\mathbb Q$. This proves $\operatorname{rank}\Gamma\ge16$.

The [point-count verifier](../verification/length_seven_curves/verify_677_length_seven_ratio_five_trace.py) obtains $\#J(\mathbb F_{53})=38461617989$ and reproduces the earlier orders at $11,13,17,19$. Apply Harvey's trace formula to the cubic model in $(t,s)$ with $s=1/x^2$. For dilation $d$ of its Newton polygon, use the lattice points $(i,j)$ with $0\le j\le3d$ and $0\le i\le7d-2j$. The matrix entry at $(v,u)$ is the coefficient of index $pv-u$ in the $(p-1)d$ power of the model polynomial. Pack the two exponents into one with stride greater than its maximum $t$-degree to compute these coefficients without collisions. The coefficient ring is modulo $p^5$ at the four smaller primes and $p^4$ at $53$, so the difference between any two possible counts within the Weil interval is smaller than the modulus for all six extensions. Off the torus there are seven affine points with $xy=0$, and one point for each rational root of $t^7=5$. The latter include the cusps with nonzero $t$ and $s=0$. Newton identities and the reciprocal functional equation recover the Jacobian order from the six counts. [Harvey trace formula, Theorem 2.1 and Lemma 2.3](https://link.springer.com/article/10.1007/s40993-022-00398-7)

**At most five toric directions.** An element of $\Gamma\cap\ker(G\to J)$ comes from a rational function on $D$ whose divisor is supported on the affine grid. Its cusp values give the corresponding element of $K^\times/\mathbb Q^\times$. Pull the function back to the projective plane septic. At every prime $p\ne5,7$, the model is smooth near each cusp since the derivative of the slope polynomial is nonzero. The closures of the grid points avoid the cusps. Hence the valuation at each cusp is the multiplicity of the function along the unique special-fiber component through that cusp. Indeed, locally the only divisor of the function through the point is vertical, so after dividing by the appropriate power of $p$ the function is a unit.

The critical-value resultant at ratio five has prime support $2,3,5,7,61,2730239$. The [curve verifier](../verification/length_seven_curves/verify_677_length_seven_curves.gp) checks that at $61,2730239$ the critical-value polynomial is squarefree and its gcd with its rescaling by $5$ has degree two. Each common critical value therefore gives one ordinary node: the critical points are simple, each lies above a distinct critical value, and the two quadratic coefficients of the plane equation are nonzero. These special fibers are geometrically reduced, since all singularities are isolated. Geometric reducibility of a reduced degree-seven plane curve with only ordinary nodes would give at least six nodes, by Bézout applied to any component and the union of the others. Thus both fibers are geometrically irreducible. All other fibers outside $2,3,5,7$ are smooth and geometrically irreducible. Consequently the valuations at each such prime agree at every place of $K$ above it, and can be removed by rational scalars.

At $5$ and $7$ there is one place of $K$, by Eisenstein applied to $t^7-5$ at $5$ and to $(t+5)^7-5$ at $7$. Such valuations give rank zero modulo rational scalars. At $3$ the factor degrees $1,6$ give at most one direction. At $2$ the factor degrees are $1,3,3$, but the six nontrivial seventh-root slopes lie on one geometric component. In characteristic two the equation is $y^3(y+1)^4=x^3(x+1)^4$. The substitution $x=(w^3-1)/(1-w^7)$, $y=w^4 x$ satisfies it and passes through all six cusps as $w$ ranges over the seventh roots other than one. Smoothness at the cusps makes this the unique component there, so the two degree-three places have equal valuations. This leaves at most one valuation direction at $2$. The unit rank of $K$ is three by its signature $(1,3)$. The rank of the torus kernel of $\Gamma$ is thus at most five, and the ordinary image has rank at least $16-5=11$.

### Affine Chabauty thresholds for the length-seven quotients

Removing the seven cusps from $D$ gives an affine curve containing the images of every pair of integral centers. To retain these points on a regular model over $\mathbb Z$, take the closed projective image of the septic model under $[X:Y:Z]\mapsto[X^2:XY:Y^2:Z^2]$, then take a regular proper resolution that preserves the smooth model at the chosen odd good prime. An integral pair gives a section in the chart with last coordinate $1$, and properness extends its generic lift to a section of the regular model. The cusp closure maps into the hyperplane with last coordinate zero, so the lifted section avoids it. At a good odd prime the image model is the tame quotient, with seven distinct cusp points.

For every ratio, $a t^7-b$ is irreducible over $\mathbb Q$, since a nonzero prime valuation of $b/a$ is prime to $7$ and forces any extension containing a seventh root to have ramification index divisible by $7$ at that prime. There is one closed cusp, with one real embedding and three pairs of complex embeddings. Thus the affine boundary contribution $b$ in Leonhardt–Lüdtke–Müller's notation is $3$, and the rank parameter $\rho_f$ is $1$ by the geometric rank calculation. With $S=\varnothing$ and $g=6$, the modified linear criterion in Remark 1.4 is $9-r>0$, and the corresponding quadratic criterion is $10-r>0$. The lower bound $r\ge11$ at ratio five puts it outside both sufficient criteria. The bound also rules out the classical projective rank condition. [Leonhardt–Lüdtke–Müller, Theorem A and Remark 1.4](https://arxiv.org/html/2301.11193)

### Rank at least the genus at all 22 ratios

At every ratio the quotient Jacobian has Mordell–Weil rank at least six, its genus. So classical Chabauty–Coleman, which needs rank below the genus, fails at every ratio, not only at ratio five. The [rank-six verifier](../verification/length_seven_curves/verify_677_length_seven_rank_six.py) uses the seven classes $[P_{x,y}-P_{1,0}]$ with $(x,y)=(2,0),(1,1),(1,2),(1,3),(2,1),(2,2),(2,3)$. At a good prime $p\in\{11,13,17\}$ not dividing $ab$, it multiplies each class by $N=\#J(\mathbb F_p)$, obtained from the trace formula. It then computes the six formal coordinates modulo $p^2$ with the section arithmetic of the [seven-class calculation](#seven-independent-divisor-classes-at-ratio-five). The images have rank six over $\mathbb F_p$ at every ratio. Rational torsion is trivial at all 22 ratios, so a nonzero integral relation can be made primitive and would reduce to a nonzero relation over $\mathbb F_p$. Hence six of the classes are independent. The run takes about five minutes.

The same argument on the nine-dimensional Prym gives $\operatorname{rank}A(\mathbb Q)\ge9$ at every ratio, so the septic Jacobian has rank at least $15$, its genus. The [Prym rank verifier](../verification/length_seven_curves/verify_677_length_seven_prym_rank.py) uses the nine classes $[P-\iota(P)]$ of the [ratio-five Prym calculation](#the-ratio-five-prym-and-the-septic-jacobian). It multiplies each by $\#A(\mathbb F_p)$ from the odd trace block, at $p=11$ for 17 ratios, $p=13$ for $6/5$, $15/4$, $10$ and $20$, and $p=17$ for $12$. The formal images have rank nine over $\mathbb F_p$. This needs no torsion hypothesis, since the formal group is torsion-free for $p>2$. Thus classical Chabauty–Coleman fails on the septic as well as on the quotient at every ratio. The affine thresholds of Leonhardt, Lüdtke and Müller remain unverified away from ratio five. The run takes about 26 minutes.

### Lower-genus maps from the septics

At all 22 ratios the Prym $A=\operatorname{im}(1-\iota)$ is geometrically simple of dimension nine. The [trace verifier](../verification/length_seven_curves/verify_677_length_seven_ratio_five_trace.py) computes the first nine Frobenius power sums from the differences of the septic and quotient point counts. Only five reductions are needed. At a given prime, replacing the ratio $c$ by any of $c,-c,1/c,-1/c$ gives the same septic and involution up to isomorphism, by changing the sign of one coordinate or interchanging the coordinates. The [curve verifier](../verification/length_seven_curves/verify_677_length_seven_curves.gp) checks coverage of all 22 ratios using these identifications at $11,13,17$. At each representing reduction the Prym Frobenius polynomial is irreducible of degree eighteen and the only root of unity among eigenvalue ratios is one. The Frobenius centralizer argument used above for the genus-six quotient then gives geometric simplicity of every Prym.

Consequently the simultaneous-negation quotient is the only map from a length-seven septic to a smooth curve of intermediate positive genus, up to isomorphism of the target over $\overline{\mathbb Q}$. Indeed, a nonconstant map from the septic to a smooth curve of genus $0<h<15$ injects its Jacobian up to finite kernel into the septic Jacobian. The latter has precisely the two nonisogenous simple factors of dimensions six and nine, so $h\in\{6,9\}$. Genus nine would violate Riemann–Hurwitz since a map of degree at least two would require $2g(C)-2\ge32$. At genus six the degree must be two. Its deck involution acts by $+1$ on the six-dimensional factor and by $-1$ on the nine-dimensional factor, as does $\iota$. The canonical representation is faithful because the smooth plane septic is canonically embedded by sections of $\mathcal O_C(4)$. Thus its deck involution is $\iota$ and the map is the known quotient.

The same results determine the geometric automorphism groups. The endomorphism algebra of the quotient Jacobian is a field by the Frobenius centralizer calculation, and its Rosati fixed field is $\mathbb Q$. It has degree at most two, so the only primes that can occur as orders of its roots of unity are two and three. The degree-three pencil $t$ on $D$ is unique up to a target automorphism. Two distinct such pencils would give a birational model of bidegree $(3,3)$ and genus at most four. A degree-two pencil together with $t$ would likewise give genus at most two. Thus $D$ is nonhyperelliptic and its automorphisms act faithfully on the canonical differentials. A nontrivial automorphism of prime order acts on the Jacobian by a root of unity different from one, so its quotient has genus zero. Order two would make $D$ hyperelliptic, while order three would make the unique trigonal map cyclic, contrary to its simple branch points. Hence $D$ has trivial geometric automorphism group.

On $C$, any automorphism of prime order greater than three fixes the six-dimensional Jacobian factor pointwise. Its quotient would have positive genus, but the only such quotient has degree two. An order-three quotient would have to have genus zero. A generic fiber of a degree-three map to $\mathbb P^1$ fails to impose three independent conditions on the canonical sections by Riemann–Roch. On a smooth plane septic any three distinct points do impose independent conditions on $\mathcal O_C(4)$, by products of lines through the other points that avoid the chosen point. The same argument excludes degree two to $\mathbb P^1$. Thus the only involution is $\iota$. An order-four automorphism would square to $\iota$ and have genus-zero quotient, requiring total ramification degree $36$. Its ramification is supported on the eight fixed points of $\iota$, with contribution at most three per point. This excludes order four. A finite $2$-group of exponent two is abelian, so uniqueness of the involution gives $\operatorname{Aut}(C_{\overline{\mathbb Q}})=\{1,\iota\}$. In particular neither the quotient nor the septic has a Galois map to the projective line.

### The ratio-five Prym and the septic Jacobian

Write $\iota(x,y)=(-x,-y)$ on the septic $C$ and $A=\operatorname{im}(1-\iota)$ on $\operatorname{Jac}(C)$. This Prym has dimension nine, and $\operatorname{Jac}(C)$ is isogenous to $\operatorname{Jac}(D)\times A$. For the nine grid points $(1,y)$ with $-3\le y\le2$ and $(2,y)$ with $-3\le y\le-1$, the classes $[P-\iota(P)]$ are independent in $A(\mathbb Q)$. Their $11$-adic logarithms span the Lie algebra of $A$.

To compute Frobenius on $A$, use $z=1/x$ and substitute $s=z^2$ in the torus equation for $D$. This gives the torus chart $xy\ne0$ on $C$. In the trace matrices for this Laurent polynomial, the $z$-index parity is preserved because the polynomial is even in $z$ and $p$ is odd. The even block is precisely the matrix for $D$. In the odd block write the exponents as $(i,2j+1)$ with $0\le j<3d$ and $0\le i\le7d-2j-1$ in dilation $d$. The $(i,j),(u,v)$ matrix entry comes from the coefficient of $(pi-u,pj-v+(p-1)/2)$ in the $(p-1)d$ power of the original polynomial in $(t,s)$. Thus the odd traces count the difference of the torus point counts for $C$ and $D$. Off the torus, the cusps have the same counts at every extension and the affine grid with $xy=0$ contributes thirteen points on $C$ and seven points on $D$. The negatives of these full count differences are the Frobenius power sums for $A$. For $r\le9$ they have absolute value at most $18p^{r/2}$, so residues modulo $p^6$ uniquely determine them at $11$ and $13$. The order of $A(\mathbb F_{11})$ is $14118188352$. [Harvey trace formula, Theorem 2.1](https://link.springer.com/article/10.1007/s40993-022-00398-7)

The [Prym verifier](../verification/length_seven_curves/verify_677_length_seven_ratio_five_prym.py) computes the nine power sums at both primes. It then multiplies the grid classes by the order at $11$ and computes their tangent coordinates modulo $11^2$. For section arithmetic on the septic, $D_0=5H_C$, where $H_C$ is the sum of its cusps. Use all monomials of total degree at most $5j$ and $y$-degree at most six for $L(jD_0)$, and evaluate them at all 49 grid points with jets of length five. The total evaluation degree $245$ exceeds $\deg(6D_0)=210$. Each sum uses the section algorithm above, with $\iota$ used for negation because the computation stays in $A$. The product spaces and quotient kernels can be computed from any subset of the generators that reaches their known dimension modulo $p$.

The divisor used to normalize a formal class is $B=\sum_{i=-2}^2(x=i)$, a simple sum of 35 grid points, linearly equivalent to $D_0$. If $h=\prod_{i=-2}^2(x-i)$, choose the section of the negative-sum algorithm to reduce to $h_Dh$ with $\operatorname{div}(h_D)=D-D_0$ in the residue field. This gives a divisor reducing to $B$. Its local deformation at $(x_0,y_0)$ has equation $(x-x_0)+11a$ modulo $11^2$. Pair the resulting simple principal parts with $x^iy^jdx/F'(y)$ for $i+j=0,2,4$. These are the nine anti-invariant differentials by adjunction. The resulting matrix has rank nine. This proves $\operatorname{rank}A(\mathbb Q)\ge9$ and rules out a nonzero linear Chabauty differential from $A$ at $11$.

The [curve verifier](../verification/length_seven_curves/verify_677_length_seven_curves.gp) checks that the Prym Frobenius polynomial at $11$ is irreducible of degree eighteen. At $13$ its irreducible factors have degrees two and sixteen. At both primes the only root of unity among the eigenvalue ratios is one, so the same simple factor dimensions persist over every finite extension. Specialization at $11$ proves geometric simplicity of $A$. Specialization at $13$, followed by projection to the elliptic factor, embeds the division algebra $\operatorname{End}^0(A_{\overline{\mathbb Q}})$ into the geometric endomorphism algebra of that factor. It respects the Rosati involution because the specialized polarization has no cross term between the two nonisogenous factors. The symmetric endomorphisms of an elliptic curve span $\mathbb Q$, so $A$ has geometric Néron–Severi rank one. The quotient Jacobian and $A$ are geometrically simple of distinct dimensions, so the septic Jacobian has geometric Néron–Severi rank two and Mordell–Weil rank at least $11+9=20$. The same affine boundary contribution $3$ applies to the septic. Its standard affine linear and quadratic sufficient inequalities are $18-r>0$ and $20-r>0$, respectively, and neither holds at ratio five. [Leonhardt–Lüdtke–Müller, Remark 1.4](https://arxiv.org/html/2301.11193)

### Irreducible torsion modules at ratio five

A Selmer group for multiplication by a small prime $\ell$ could give an upper rank bound on $J(\mathbb Q)$. At ratio five the Frobenius polynomial of the quotient Jacobian is irreducible modulo $2$ at $71$, modulo $3$ at $19$, and modulo $7$ at $29$, $43$ and $53$. Frobenius then stabilizes no proper nonzero subspace of $J[\ell]$, so $J[2]$, $J[3]$ and $J[7]$ are irreducible Galois modules of dimension twelve. In particular no rational isogeny has kernel a nonzero proper subgroup of $J[\ell]$. The Frobenius polynomials can be recovered with the [point-count verifier](../verification/length_seven_curves/verify_677_length_seven_ratio_five_trace.py). The common critical values exclude $61$ from the good primes.

### The full 2-adic image at ratio five

The Galois image on the Tate module $T_2J$ is $\operatorname{GSp}_{12}(\mathbb Z_2)$. In particular over $\mathbb Q$ all nonzero $2$-torsion points form one orbit of size $4095$. The odd theta characteristics, viewed as odd quadratic refinements of the Weil pairing, form one orbit of size $2016$. These are the degrees of the corresponding étale algebras for a $2$-descent.

At $p=2730239$ the special septic has two ordinary nodes and is geometrically irreducible by the critical-value calculation above. The nodes are exchanged by simultaneous negation, so their quotient gives one nonseparating node on $D$. The [division verifier](../verification/length_seven_curves/verify_677_length_seven_ratio_five_division.py) checks that for the integer lifts $(x,y)=(1021005,1685585)$ of one node, both derivatives vanish modulo $p$ and $v_p(F(y)-5F(x))=1$. This makes the total space regular at the node. The tame quotient is étale at the two nodes, so the quotient node also has thickness one. The Picard–Lefschetz formula supplies a primitive inertia transvection on $T_2 J$. Its reduction on $J[2]$ is nontrivial. [Hall, An open image theorem for a general class of abelian varieties](https://arxiv.org/abs/0803.1682)

At $109$ the verifier finds an irreducible Frobenius polynomial of degree twelve modulo two, with root order $65$. At $97$ it finds two degree-six factors, each with root order $21$. Each of these Frobenius elements has cycles of one length on nonzero vectors, so the size of any Galois-stable set of such vectors is a multiple of $65\cdot21=1365$.

To close the transvection directions by an exact finite calculation, identify $V=J[2]$ with $\mathbb F_{4096}$ so that Frobenius at $109$ is multiplication by the class of $x$. The pairing may be taken to be $B(v,w)=\operatorname{Tr}_{\mathbb F_{4096}/\mathbb F_2}(v w^{64})$. Indeed this is an invariant nondegenerate alternating form. Another such form is obtained by inserting a scalar in $\mathbb F_{64}^\times$, since the linear map comparing the pairings commutes with the irreducible Frobenius and symmetry fixes the scalar under the $64$-power conjugation. A rescaling by a field element of the appropriate norm removes it. A quadratic refinement is $q(v)=\operatorname{Tr}_{\mathbb F_{64}/\mathbb F_2}(v^{65})$. There are $2080$ vectors with value one and $2015$ nonzero vectors with value zero.

The set of directions of transvections in the Galois image is stable under Frobenius and closed under $v+w$ when $B(v,w)=1$, by conjugation by the transvection in direction $v$. Starting with each of the $65$ orbits of the Frobenius at $109$, the verifier applies this rule until it reaches all $4095$ nonzero vectors if $q=0$ on that orbit, or all $2080$ vectors of value one if $q=1$. The inertia transvection supplies a starting orbit. If its closure first gives the $2080$ vectors, the divisibility by $1365$ forces at least one additional direction, which has value zero. This proves that the image contains every symplectic transvection, hence all of $\operatorname{Sp}_{12}(\mathbb F_2)$.

For the lift, write the primitive inertia transvection as $I+N$ with $N^2=0$. Its $2^k$-th power is $I+2^kN$. Conjugates realize every transvection direction modulo two. Their $2^k$-th powers span the graded congruence kernel at level $k$ because, under the pairing, the rank-one matrices $vv^{\mathsf T}$ span the symmetric matrices over $\mathbb F_2$. The closed subgroup generated by the conjugates therefore contains all of $\operatorname{Sp}_{12}(\mathbb Z_2)$. The multiplier is the $2$-adic cyclotomic character over $\mathbb Q$, which is surjective.

### The quotient torsion images at all 22 ratios

Every genus-six quotient has full $\operatorname{GSp}_{12}(\mathbb Z_2)$ image, and its $3$-, $5$- and $7$-torsion modules are irreducible. The [torsion verifier](../verification/length_seven_curves/verify_677_length_seven_torsion.py) supplies three witnesses for the $2$-adic statement at each ratio and certifies the odd-prime statements.

For the node witness write the critical-value polynomial as $R(z)=S(z^2)$. The resultant of $S(u)$ and $a^6S((b/a)^2u)$ has valuation one at the indicated prime $p>7$. These cubics have squarefree reduction and one common root, which is nonzero. Thus the original critical-value polynomials share two values, exchanged by negation. Each has one simple critical point on either side of the product equation. Lift the critical points over an unramified extension of $\mathbb Q_p$. The resultant valuation gives valuation one for the difference of the lifted critical values after scaling. The septic therefore has two nodes of thickness one, and no other singularities since the cusps are simple. The special fiber is geometrically irreducible by the same Bézout argument as at ratio five. The two nodes are exchanged by the involution, so each quotient has a primitive inertia transvection.

At the second witness the quotient Frobenius polynomial modulo two is irreducible of degree twelve and root order $65$. All such elements act as generators of the same norm-one subgroup after identifying the vector space with $\mathbb F_{4096}$ and the pairing with the trace pairing as above. Thus their orbits and their transvection closures are the same. If the image did not contain all transvections, the closure test would force the full set of transvection directions to be exactly the value-one locus of the norm quadratic refinement, of minus type. This would give a Galois-invariant quadratic refinement of minus type.

The third witness has squarefree Frobenius polynomial with no root at one. It therefore fixes exactly one quadratic refinement of the Weil pairing. Each pair of distinct reciprocal factors gives a hyperbolic summand, since the associated invariant isotropic subspaces have no nonzero invariant linear form and the quadratic refinement vanishes on both. On a self-reciprocal factor of degree $2d$, the invariant refinement has the form $v\mapsto\operatorname{Tr}_{\mathbb F_{2^d}/\mathbb F_2}(c v^{2^d+1})$ with $c\ne0$. It has $2^{2d-1}-2^{d-1}$ zeros, so it has minus type. The verifier checks an even number of those factors at the third witness. Its unique fixed refinement consequently has plus type, ruling out the invariant minus refinement. The conjugate transvections give the full symplectic group, and their powers give the full integral group as before.

For $\ell=3,5,7$, a proper invariant subspace would have dimension in the subset sums of the irreducible factor degrees, with multiplicities, for Frobenius at every good prime. The intersections are empty for proper nonzero dimensions using primes up to $73$. In particular none of the quotient Jacobians has a proper nonzero rational isogeny kernel in $J[\ell]$ at $\ell=2,3,5,7$. The mod-two image also forces all odd theta characteristics into one orbit of size $2016$ and all even ones into one orbit of size $2080$, for every ratio. Misme's explicit descent with arbitrary theta characteristics still requires number-field arithmetic in the chosen orbit fields. Its genus-five example uses smaller split orbits, a feature absent here. [Misme, Explicit generalized 2-descent on Jacobians of non-hyperelliptic curves of moderate genus, §§3 and 7](https://arxiv.org/abs/2611.35310)

### Cusp fibers of the 2-power division covers at ratio five

Let $Q$ be one cusp with field of definition $K=\mathbb Q(\sqrt[7]{5})$ and let $L$ be the splitting field of its slope polynomial. Put $B=[H-Q-6P_0]\in J(K)$, with $P_0=P_{1,0}$. The division verifier finds $B$ indivisible by three at the degree-one place of $K$ over $23$ with slope $7$, and indivisible by two at the degree-one place over $103$ with slope $65$. In section arithmetic the class $[Q-P_0]$ uses the effective representative $2E+Q-P_0$ in place of the grid representative. Evaluation at $Q$ only uses the coefficients of degree eight, in the polynomial $s^4g$ at $s=0$. Subtract $[Q-P_0]$ from $[H-7P_0]$ and multiply by the finite group order divided by two or three. The nonzero result proves the indicated indivisibility.

The halving obstruction persists over the composite $L\mathbb Q(J[4])$. At $103$ the Frobenius on $J[2]$ has characteristic factors $(x+1)^2$ and an irreducible of degree ten and root order $33$. Write $U$ for its two-dimensional generalized eigenspace of eigenvalue one. The nonzero projection of $B$ by the group order divided by two shows that the $2$-primary group of $J(\mathbb F_{103})$ is cyclic. Hence $U$ has a single Jordan block of size two. The lifted rank-two summand of $T_2J$ is symplectic, so its Frobenius determinant is $103$. Since the complementary summand has no factor at eigenvalue one modulo two and $4\mid\#J(\mathbb F_{103})$, the determinant of $1-F$ on the rank-two summand is zero modulo four. Therefore its Frobenius trace is $0\pmod4$ and Cayley–Hamilton gives $F^2=I\pmod4$ there. On the rank-ten summand $F^{33}=I\pmod2$, hence $F^{66}=I\pmod4$. The full order on $J[4]$ is $66$. The slope polynomial has factor degrees $1,6$ at $103$, so the composite has residue degree $66$.

Over $\mathbb F_{103}$, the Kummer class of an indivisible point is represented by a nonzero element of $J[2]/(F-1)J[2]$. On restriction to the degree-66 extension, it is multiplied by $1+F+\cdots+F^{65}$. On $U$, write $F=I+M$ with $M\ne0$ and $M^2=0$. The sum on $U$ is $M$, which maps the cokernel of $F-1$ injectively into $U$. The complementary summand has zero cokernel. Thus $B$ remains indivisible by two in the reduction over the composite. The class $[H-7Q]$ is congruent to $B$ modulo two, so it too has no half over $L\mathbb Q(J[4])$.

For any $a\in J(\mathbb Q)$, set $b=[Q-P_0]-a$. If $b$ had a half over $L\mathbb Q(J[4])$, all seven conjugates would have halves there. Their sum minus $7b$ is $[H-7Q]$, contradicting the obstruction. Choose compatible division points for $b$ and write the affine Galois action over $K$ on their coordinates in $T_2J$. There is an element $(A,v)$ with $A=I\pmod4$ and $v\ne0\pmod2$, because $b$ has no half over $L\mathbb Q(J[4])$. Its $2^j$-th power has linear part $I\pmod{2^{j+2}}$ and translation $2^j v\pmod{2^{j+1}}$, by repeated squaring. Modulo $2^{j+1}$ the translations from elements of this shape form a subspace of $2^jJ[2]$ invariant under the Galois action over $K$. That action is irreducible modulo two because it contains an order-$13$ element from the Frobenius at $109$. Such an element fixes the at most seven cosets of the subgroup for $K$ and is irreducible on a twelve-dimensional space over $\mathbb F_2$. Thus the translation subspace is full at every level. Induction gives transitivity on each $[2^m]^{-1}(b)$.

Consequently, for every rational translate of the Abel–Jacobi map, its pullback of $[2^m]$ has a single closed point above the degree-seven cusp, for every $m\ge1$. This prevents the usual Runge argument on these division covers, which would require more than one closed point at infinity over $\mathbb Q$. [Levin, Variations on a theme of Runge, §3](https://jtnb.centre-mersenne.org/item/10.5802/jtnb.634.pdf)

The same finite calculations rule out geometrically connected Kummer covers of degree two or three of the ratio-five affine quotient over any number field $L_0$ of degree at most thirteen. The mod-$2$ orbit has size $4095$, and Frobenius at $19$ has all nonzero mod-$3$ orbit lengths $146$, as certified by its irreducible polynomial and root order. Hence $J(L_0)$ has no two- or three-torsion. If the cusps remain a single orbit, a Kummer cover of either degree must be unramified, by the degree of its defining principal divisor. Otherwise the index of the image of $G_{L_0}$ in the slope splitting group is divisible by seven. In the given degree range this forces $[L_0:\mathbb Q]=7$ and $L_0$ a conjugate of $K$. Over that field the cusp orbits have degrees one and six. The degree constraint permits branching only on the six-point orbit. Such a cover would require $B$ to be divisible by two or three, respectively, which the finite reductions exclude.

### Quadratic covers of the ratio-five septic over small fields

The same halving obstruction excludes geometrically connected quadratic covers of the affine septic over number fields of degree at most thirteen. Write $\pi:C\to D$. Use $O_C,O_D$ for the origins and $Q_C,Q$ for a cusp and its image. The divisor of $x^2$ on $D$ is $2T_\infty+O_D-H$, with $T_\infty$ the three poles of $t$. Thus $[Q-O_D]\equiv-B\pmod{2J(K)}$, so $[Q-O_D]$ has no half over $K$.

For the ramified double cover $\pi$, the norm kernel $A$ is connected because the dual pullback $\pi^*$ is injective. If a pullback divisor is principal, its function is invariant or anti-invariant under $\iota$. An anti-invariant function is $x$ times a function on $D$, so it has odd orders at the ramification points, whereas a pullback divisor has even orders there. The invariant function descends, giving injectivity. The group $A[2]/\pi^*J[2]$ is the group of even subsets of the eight ramification points modulo complement. For an even subset $S$, subtract a pullback half of the norm of $[\sum_{P\in S}P-|S|O_C]$ to obtain a class in $A[2]$. Changing the half gives exactly the ambiguity of $\pi^*J[2]$. A principal function comparing two such classes has invariant divisor, so its parity at the ramification points is either even everywhere or odd everywhere, by the same invariant and anti-invariant argument. The ramification divisor is equivalent to $\pi^*(H-T_\infty)$ by the divisor of $x$ on $C$, so complementation gives the same class. The resulting group has size $2^6$, as does $A[2]/\pi^*J[2]$.

Over a field $L_0$ of degree at most thirteen, any rational two-torsion point on $\operatorname{Jac}(C)$ lies in $A[2]$, because its norm is in the trivial group $J(L_0)[2]$. If the cusps are one orbit, there is no invariant nonempty even subset after choosing the representative omitting $O_C$. If they split into orbits of degrees one and six, then $L_0$ is a conjugate of $K$, and the only nonzero invariant class is represented by $\{Q_C,O_C\}$. A rational lift of that class would have the form $[Q_C-O_C]-\pi^*h$ with $2h=[Q-O_D]$. Injectivity of pullback forces $h\in J(K)$, contradicting the halving obstruction. Thus the septic has trivial rational two-torsion over all these fields. This rules out a quadratic cover unramified on the compact septic. The only possible nonempty cusp branch divisor is the six-cusp orbit over $K$. A half of that branch divisor, after subtracting $6O_C$, would push forward to a half of $[H-Q-6O_D]$, which is congruent to $B$ modulo two. The branch case is excluded as well.

A single quadratic cover cannot satisfy the usual Runge inequality over any number field at ratio five. In degrees fourteen through twenty-seven, the base cusp is one orbit unless the field degree is fourteen or twenty-one. At fourteen the slope group has at most three orbits, since its subgroup of index fourteen fixes one slope and has two orbits of size three. At twenty-one it has at most four orbits, using the subgroup of index twenty-one. A quadratic cover gives at most twice these orbit counts, while there are at least seven and eleven archimedean places, respectively. In degrees at least twenty-eight there are at least fourteen archimedean places and at most fourteen geometric cusps on the cover. The usual criterion requires strictly more closed cusps than archimedean places.

### Division covers from the optimal Prym quotient at ratio five

Let $J_C=\operatorname{Jac}(C)$, $J=\operatorname{Jac}(D)$ and $P=J_C/\pi^*J$, with quotient map $q$. For every $a_0\in J_C(\mathbb Q)$ and $m\ge1$, the pullback of $[2^m]:P\to P$ along $R\mapsto q([R-O_C]-a_0)$ has one closed cusp over $\mathbb Q$. The translates include those needed to give rational lifts of all rational points of $C$: choose $a_0$ representing the class of $[R-O_C]$ in the image of $J_C(\mathbb Q)$ in $P(\mathbb Q)/2^mP(\mathbb Q)$. Thus these covers do not supply the extra closed cusp for the usual Runge inequality.

**Torsion and inertia.** Write $g:A\to P$ for $q|_A$ and $h:P\to A$ for the map induced by $1-\iota$. They satisfy $gh=[2]$ and $hg=[2]$. Use $U=J[2]$, identified with $\pi^*J[2]=\ker g$, and $V=\ker h$. The sequence $0\to V\to P[2]\xrightarrow{h}U\to0$ is exact. The branch-subset calculation identifies $V$ with even subsets of the eight ramification points modulo complement. Write $d_i=[Q_{C,i}-O_C]$, $v_i=q(d_i)\in V$ and $T_i=[Q_i-O_D]$. The seven $v_i$ are nonzero, they sum to zero, and they correspond to the pairs $\{Q_{C,i},O_C\}$.

Let $M=\mathbb Q(J[2])$, let $L$ be the slope splitting field, and let $F_2=\mathbb Q(P[2])$. Since $A$ is dual to $P$, the latter is also the field of $A[2]$. Over $LM$, a lift of $v_i$ to $A[2]$ has the form $d_i-\pi^*s_i$ with $2s_i=T_i$. Pullback is injective, so $F_2$ is $LM$ with all these halves adjoined. The image over $LM$ embeds in $\operatorname{Hom}(V,U)$ and is nonzero by the halving obstruction at $103$.

The group $\operatorname{Sp}_{12}(\mathbb F_2)$ is perfect. Its generating transvections are conjugate, and the product of the seven transvections from the nonzero vectors of an isotropic three-space is the identity, as their rank-one terms sum to zero. Its abelianization is therefore trivial. This gives $M\cap L=\mathbb Q$ because $L/\mathbb Q$ is solvable. The group of $L$ acts irreducibly on $V$. Indeed the cyclic subgroup of order seven splits the six-dimensional module into the two irreducible cubic factors of $1+x+\cdots+x^6$ over $\mathbb F_2$, and inversion exchanges the factors. The transvections on $U$ generate the full endomorphism algebra linearly under sums and products. Products of their rank-one terms give $u\otimes\langle w,-\rangle$ when $\langle u,w\rangle=1$, and the other pairs follow by adding two with pairing one. Consequently a nonzero submodule of $\operatorname{Hom}(V,U)$ under the product group contains $U\otimes W$ for a nonzero invariant subspace $W\subset V^\vee$, so it is the whole module. Thus the kernel over $LM$ is all $2^{72}$ shears. Dually it is $\operatorname{Hom}(U,V)$ on $P[2]$. A quadratic character of $\operatorname{Gal}(F_2/\mathbb Q)$ is zero on the shears, which have no invariant linear functional, and on the symplectic factor. Every quadratic subfield of $F_2$ therefore lies in $L$. In particular $\sqrt7\notin F_2$, since $L$ is unramified at $2$.

At $2730239$ the regular septic model has two thickness-one nodes, exchanged by $\iota$. Let $\delta_1,\delta_2$ be the corresponding primitive vanishing cycles on $T_2J_C$, with $\delta_2=\iota\delta_1$. The Picard–Lefschetz formula gives an inertia transvection on $T_2P$ in direction $q\delta_1$. Its form is the polarization pairing $\langle qx,qy\rangle_h=\langle (1-\iota)x,y\rangle_{J_C}$. The direction reduces outside $V$ because $h(q\delta_1)=\delta_1-\delta_2$ is primitive. The radical of the pairing modulo two is $V$, and its integral blocks can be taken to be unimodular on a lift of $U$ and twice unimodular on a lift of $V$, since $\ker h$ is killed by two. Write the resulting nondegenerate forms over $\mathbb F_2$ as $\langle\ ,\ \rangle_U$ and $\langle\ ,\ \rangle_V$. Conjugation over $K$ gives transvections $\tau_{u+w}$ with every direction $u+w$ where $u\ne0$ in $U$ and $w\in V$, because the Galois group over $K$ has the full symplectic projection and all the shears. The septic Jacobian has trivial geometric component group at this prime, since the regular special fiber is irreducible. Thus $a_0$, and hence $a=q(a_0)$, has division points of every $2$-power order over the maximal unramified local extension. Its Kummer cocycle on a conjugate inertia transvection $\tau_d$ modulo two is $\epsilon_d d$ with $\epsilon_d\in\mathbb F_2$. On $\tau_d^{2^j}$ the value modulo $2^{j+1}$ is $2^j\epsilon_d d$. This follows by comparing any chosen division point to one fixed by inertia and using the rank-one square-zero part of the transvection. [Illusie, Grothendieck and vanishing cycles](https://archive.numdam.org/articles/10.5802/afst.1667/) · [Arias-de-Reyna, Gajda and Petersen, Large Galois images for Jacobian varieties](https://orbilu.uni.lu/bitstream/10993/28486/1/Acta-Arithmetica-2016-OnlineFirst.pdf)

**First division by two.** Set $b_i=v_i-a$ and $r=\pi_*a_0$. The map $h$ takes $[2]^{-1}(b_i)$ onto $g^{-1}(b_i)$ with fibers under $V$. The latter is the torsor of halves of $T_i-r$, via $s\mapsto d_i-a_0-\pi^*s$. It is transitive over $K$ by the earlier cusp calculation on $J$. Over $F_2$ the Kummer cocycle of $b_i$ is a homomorphism to $P[2]$. If its image projects nontrivially to $U$, the projection is full by irreducibility, and invariance under all the shears then makes its image the whole of $P[2]$. Otherwise the image is in $V$. The projected cocycle of $a$ is the Kummer cocycle of $r$, by identifying $g^{-1}(a)$ with halves of $r$. The projection for $v_i$ vanishes over $F_2$, so in the remaining case the projected cocycle of $a$ factors through the mod-two Galois group. Its restriction to the shears is a homomorphism from $\operatorname{Hom}(U,V)$ to $U$. Equivariance under the slope group forces this to vanish, as there is no trivial quotient of $V$. The slope factor commutes with the symplectic factor and acts trivially on $U$, so its cocycle values are symplectic invariants and vanish. We obtain a cocycle on $\operatorname{Sp}(U)$.

In this case $\epsilon_{u+w}$ depends only on $u$, so write it $\epsilon(u)$. For independent orthogonal $u,u'$ the value $\theta=\epsilon(u)+\epsilon(u')+\epsilon(u+u')$ is independent of the pair. Under conjugation, the change in each $\epsilon$ is evaluation of one linear form, and the symplectic group is transitive on independent orthogonal pairs. For nonorthogonal pairs the transvection conjugation formula gives $\epsilon(u)+\epsilon(u')+\epsilon(u+u')=0$. When $\theta=0$, $\epsilon$ is linear and the cocycle is a coboundary. When $\theta=1$, subtract the cocycle of the torsor of quadratic refinements of the Weil pairing. For that torsor the coefficient at a transvection is $q_U(u)+1$ for a quadratic refinement $q_U$, so the resulting $\theta$ is zero. The theta-characteristic identification and Kummer injectivity show that the $\theta=1$ case occurs exactly when $r\equiv[K_D-10O_D]\pmod{2J(\mathbb Q)}$. [Mumford, Theta characteristics of an algebraic curve](https://www.numdam.org/articles/10.24033/asens.1209/)

For each $w\in V$, put $E_{u,w}=\tau_{u+w}\tau_u$. Modulo two this is the shear $z\mapsto z+\langle z_U,u\rangle_U w$. For independent orthogonal $u,u'$ the word $E_{u,w}E_{u',w}E_{u+u',w}$ fixes $P[2]$. Applied to a lift of $v\in V$, its correction modulo four is $2\langle v,w\rangle_V w$. Indeed each pair contributes $2\langle v,w\rangle_V (u+w)$ with its own $u$, and the orthogonality of the three unimodular directions makes the other shears fix the corrections modulo four. The [division verifier](../verification/length_seven_curves/verify_677_length_seven_ratio_five_division.py) also checks this word in the block pairing. The Kummer value of $a$ on the same word is $\theta w$. For $b_i$ this produces translations $(\langle v_i,w\rangle_V+\theta)w$. They span $V$ if $\theta=0$, and span $v_i^\perp$ if $\theta=1$.

**The theta case and the square class of seven.** For $y\in A(F_2)$ represented by a divisor $D_y$ with $\pi_*D_y=\operatorname{div}(f)$, the $h$-Kummer character paired with $v_i$ is the product of the residues of the quaternion symbol $(f,x^2)$ at $Q_i$ and $O_D$. Here a residue means its square class in $F_2$. To see this, lift a point of $h^{-1}(y)$ to a geometric divisor $E$ on $C$. Then $D_y-(1-\iota)E=\operatorname{div}(b)$ and we may scale $b$ to have norm $f$. At a branch point write $x^2$ with odd order $n$ and leading coefficient $c$ in a local parameter on $D$. If $m$ is the order of $f$, the leading coefficient of $b$ in the anti-invariant parameter on $C$ has square $(-1)^m f_0/c^m$, precisely the residue square class. For a Galois element fixing $F_2$, represent the invariant class of $\sigma E-E$ by an invariant divisor with parity subset $S$ at the branch points. Such a representative exists by the description of $V$ and $\ker q=\pi^*J$. If $\sigma E-E$ differs from it by $\operatorname{div}(b_1)$, then $\sigma b/b=\pm\iota(b_1)/b_1$. Its leading sign at a rational branch point is the common sign times $(-1)^{1_{Q\in S}}$. Multiplying the signs at $Q_i$ and $O_D$ cancels the common sign. This is pairing with $\{Q_{C,i},O_C\}$ by intersection parity. Intersection parity agrees with $\langle\ ,\ \rangle_V$: it is a nondegenerate invariant alternating form, and the slope group has endomorphism algebra $\mathbb F_2$ on $V$. Indeed the two cyclic cubic summands have endomorphism fields $\mathbb F_8$, the multiplier two restricts each to $\mathbb F_2$, and inversion exchanges them.

Take $a_{0,*}=\sum_{j=1}^3[(0,j)-O_C]$. Its norm is $r_*=[T_\infty-3O_D]$, congruent to $[K_D-10O_D]$ modulo two because $K_D\sim O_D+3T_\infty$. Put $\nu=x^3\,dx/F'(y)$ on $D$. Its divisor is $O_D+3T_\infty$, by the ramification formula for $\pi$. For a half $s$ of $T_i-r_*$ over $F_2$, with divisor representative $S_0$, take $y=d_i-a_{0,*}-\pi^*s$. The norm function has divisor $Q_i+2O_D-T_\infty-2S_0$. Thus $\nu/f$ has divisor $2E_0-Q_i-O_D$ for $E_0=2T_\infty+S_0$. By Riemann–Roch we may choose $E_0$ effective and avoiding both marked points. Indeed $2E_0\sim K_D+Q_i+O_D$ and $h^0(E_0)-h^0(E_0-Q_i-O_D)=1$. A section avoiding one of them must avoid the other, or the resulting differential would have just one simple pole. The residues of $\nu/f$ at the two points are therefore nonzero and opposite.

In the parameters $1/x^2$ at $Q_i$ and $x^2$ at $O_D$, the leading coefficients of $\nu$ are $-1/(14\alpha_i^6)$ and $-1/72$. The leading coefficients of $x^2$ in those parameters are one. The orders of $f$ are one and two, respectively. The opposite residues make the product of the quaternion residues the square class of the product of the two leading coefficients of $\nu$, namely $7$. For another theta-case $a_0$, the norm of $a_0-a_{0,*}$ is $2r'$ for some $r'\in J(\mathbb Q)$, so the corresponding points $y$ differ by the rational Prym point $y_0=a_0-a_{0,*}-\pi^*r'$. Its $h$-Kummer character cannot cancel the square class of seven on pairing with any one $v_i$. If it did, Galois conjugation would give the same nontrivial character on all seven $v_i$, inconsistent with their sum being zero. Hence the translations include a vector outside $v_i^\perp$ and fill $V$ in the theta case too. Together with transitivity on the halves in $J$, this proves that the first division fiber is irreducible.

**Higher division.** Fix a point at level $j\ge1$ and affine coordinates $z$ at that level using compatible halves. The action of $\tau_d^{2^j}$ on the next lifts is translation by $2^j d$ times

$$\langle v_i,w\rangle_V+\epsilon_d+\langle z_U,u\rangle_U,\qquad d=u+w,\quad u\ne0.$$

The term from $v_i$ follows by lifting it to the radical block of the Tate lattice and applying the transvection to half that lift. If the projected cocycle of $a$ vanishes over $F_2$, then $\epsilon_d=\epsilon(u)$. For each nonzero $u$ the directions giving coefficient one contain all $w$ with $\langle v_i,w\rangle_V=1+\epsilon(u)+\langle z_U,u\rangle_U$. Their span contains $v_i^\perp$ and surjects onto $U$. If it were proper, its image modulo $v_i^\perp$ would be the graph of a linear form on $U$. That form would have to agree with $1+\epsilon(u)+\langle z_U,u\rangle_U$ for all $u\ne0$. The sum of these values on $u,u',u+u'$ is one when $\langle u,u'\rangle_U=1$, so no such linear form exists. If instead the projected cocycle over $F_2$ is nonzero, conjugating $\tau_d$ by elements fixing $P[2]$ with arbitrary projected Kummer value toggles $\epsilon_d$ while keeping $d$ fixed. In that case every direction with $u\ne0$ is available. Thus the stabilizer of each level-$j$ point is transitive on its lifts, and induction gives one closed cusp at every level.

### Division by powers of two on the septic Jacobian

At ratio five, the pullback of $[2^m]$ on $J_C$ along $R\mapsto [R-O_C]-a_0$ has one closed cusp for every $m\ge1$ and $a_0\in J_C(\mathbb Q)$. This requires an independence calculation because the quotient Jacobian and Prym have common two-torsion in $J_C$.

For one cusp put $b=d_i-a_0$. Identify $U$ with $\pi^*J[2]\subset J_C[2]$. This is isotropic for the Weil pairing, with orthogonal complement $A[2]$ by adjointness of pullback and norm. There are coordinates $(t,w,z)$ on $J_C[2]$ with $t,z\in U$ and $w\in V$ such that the projection to $P[2]$ is $(t,w)$ and the pairing pairs the two copies of $U$ with each other and restricts to the symplectic pairing on $V$. The coordinate $t$ is the norm and the coordinate $z$ on its own is the copy of $\pi^*J[2]$. If an element has linear action $(t,w)\mapsto(t,w+s(t))$ on $P[2]$, then on $J_C[2]$ it acts by

$$ (t,w,z)\longmapsto(t,w+s(t),z+s^*(w)+B(t)) $$

for some $B:U\to U$, with $s^*$ the adjoint for the symplectic pairings. This follows from pairing a vector with only $t$ nonzero with vectors of $A[2]$. The map on $z$ alone is the identity because it is the same $J[2]$ action as on $t$. In particular an element fixing $P[2]$ has $s=0$, and its linear action commutes with those of all the shears.

Choose affine origins on the division fibers compatibly with $q$. The proof for $P$ gives elements $k$ fixing $P[2]$ whose affine translation in $P[2]$ is $(0,w)$ for any desired $w\in V$. Fix a rank-one shear $s(t)=\langle t,u\rangle_U w_0$ and choose a Galois lift $\sigma$ whose affine translation has zero $t$ coordinate. When the pure translations over $F_2$ project onto $U$, this is done by changing the lift by one such translation. In the other case the projected Kummer cocycle of $a=q(a_0)$ factors through $\operatorname{Sp}(U)$ and vanishes on the shears. The projected Kummer cocycle of $v_i$ at the shear is $s^*(v_i)$, as is seen by acting on $d_i-\pi^*s_i\in A[2]$ with $2s_i=T_i$. Thus taking any nonzero $w_0\in v_i^\perp$ gives a shear with the required zero affine $t$ coordinate.

The affine commutator $[\sigma,k]$ acts on the $[2]$ fiber over $b$ by pure translation by $(0,0,s^*(w))$. In fact the linear parts commute, so the difference between the translations of $\sigma k$ and $k\sigma$ is $(\sigma_{\rm lin}-1)c_k-(k_{\rm lin}-1)c_\sigma$. Both $c_k$ and $c_\sigma$ have zero $t$ coordinate, giving the formula directly. The images $s^*(w)$ include every vector of $U$ by varying $u$ and taking $\langle w,w_0\rangle_V=1$. Together with transitivity on the $P$ fiber this proves transitivity on the full $[2]$ fiber.

For higher divisions, write $(M,c)$ for one of these commutators on the Tate module and the compatible affine tower. It has $M\equiv I\pmod2$ and $c\bmod2\in U$. Both elements of the commutator fix $J[2]$, so their commutator fixes $J[4]$. Thus $(M-I)c\equiv0\pmod4$: write $c$ as an element of $\pi^*T_2J$ plus a multiple of two. Repeated squaring shows that $(M,c)^{2^j}$ fixes the $[2^j]$ fiber and translates the next lifts by $2^jc\pmod{2^{j+1}}$. This supplies every direction from $U$ on the next lifts.

In addition, the $2^j$-th powers of the conjugate inertia elements used in the Prym calculation fix the entire $[2^j]$ fiber on $J_C$. Their linear action is the product of the two transvections at the exchanged nodes, of the form $I+N$ with $N^2=0$. Their affine action also has this power property because $J_C$ has trivial component group and the cusp class has inertia-fixed division points over the maximal unramified extension. The projected translations of these powers for a given lift span $P[2]$ by the calculation on the Prym quotient. Combined with the directions in $U$, the translations span $J_C[2]$, which gives transitivity at every level by induction.

### Two-power division covers at all 22 ratios

For each ratio, every rationally translated two-power division cover on the quotient Jacobian, the optimal Prym quotient, or the full septic Jacobian has one closed cusp. The [halving verifier](../verification/length_seven_curves/verify_677_length_seven_halving.py) checks that $[H-Q_i-6P_0]$ is indivisible by two over the cusp field $K$ at one good degree-one place. It reduces the class and multiplies by half the finite Jacobian order. The nonzero result proves indivisibility. By $\operatorname{div}(x^2)=2T_\infty+O_D-H$, this class is congruent modulo two to $-T_i$ for $T_i=[Q_i-O_D]$. The same identity gives $\sum_i T_i=[H-7O_D]=2[T_\infty-3O_D]$.

Let $L$ be the slope splitting field and $M=\mathbb Q(J[2])$. Perfectness of the certified mod-two group gives $L\cap M=\mathbb Q$. The classes $T_i$ remain indivisible over $L$, since restriction from $K$ on Kummer classes is injective by $J(L)[2]=0$. If they became divisible over $LM$, their mod-two Kummer cocycles over $L$ would factor through $\operatorname{Sp}(U)$. At the node prime for each ratio the quotient Jacobian has trivial component group, so the cocycle at each conjugate inertia transvection has value in the transvection direction. The transvection calculation in the Prym proof classifies any such cocycle as either a coboundary or the class of the theta-characteristic torsor. Since each $T_i$ is indivisible over $L$, they would all represent the same nonzero theta class. Their sum is zero modulo two, which is impossible for seven copies of a nonzero class. Thus $T_i$ is indivisible over $LM$.

The indivisibility persists over $L\mathbb Q(J[4])$. If the Kummer cocycle vanished over that field, its restriction to $G_{LM}$ would be an equivariant homomorphism from the mod-four principal congruence kernel into $U$. The squares of the conjugate inertia transvections give the rank-one generators of the symplectic part of that kernel. The Kummer values on these squares are zero because at the node there is an inertia-fixed half. The remaining quotient of the kernel is at most the single multiplier bit, with trivial conjugation action. No equivariant map from that trivial module to $U$ is nonzero. So the cocycle would already vanish over $LM$, a contradiction.

For every ratio the even sum identity makes $[H-7Q_i]$ congruent to $-T_i$ modulo two, which gives the quotient Jacobian argument at every division level. The Prym proof uses the full mod-two image on $J$, the same local transvections at a pair of exchanged nodes, the slope action on the seven cusps, and this cusp indivisibility. The canonical differential, the norm of the three grid points at $x=0$, and the square class seven in the theta twist are uniform. Even when the slope field ramifies at two, it does not contain $\sqrt7$. The slope splitting group is $C_7\rtimes C_6$ with abelianization $C_6$, and its unique quadratic subfield is $\mathbb Q(\sqrt{-7})$. This supplies the same exclusion of $\sqrt7$ from the Prym two-torsion field. The commutator argument on the full septic Jacobian then applies over the same field at every ratio.

More generally a geometrically connected, geometrically Galois cover with abelian group of two-power order, étale on the compact quotient or septic and possessing a rational point, has one closed cusp. Use its rational point and its image as base points. The Abel–Jacobi map identifies the geometric abelian étale fundamental group with that of the Jacobian. The given cover is dominated by the rationally based pullback of $[2^m]$ for an exponent $2^m$ killing its deck group. The map is defined over $\mathbb Q$ because the chosen points split the arithmetic fundamental group sequence. The one cusp on the dominating cover maps onto the cusp set of the given cover, proving the statement.

The same obstruction applies to a geometrically abelian two-power cover of the affine quotient with cusp ramification index at most two if it has a rational lift of a collision. Pull it back along $C\to D$ and normalize. The two function fields are geometrically disjoint because $C\to D$ is quadratic and ramifies at the affine origin, where the proposed cover is étale. Since $C\to D$ has ramification index two at every cusp, the normalized pullback is étale there by Abhyankar's lemma. It is already étale elsewhere by base change. The proposed rational lift furnishes a rational point on this compact étale cover of $C$, so its unique closed cusp maps onto all cusps of the proposed cover.

### Ramified abelian covers of the affine quotient of two-power exponent

At every ratio, let a geometrically connected cover of $D\setminus H$ be geometrically Galois with abelian group of two-power order. If a rational point of the cover lies over a point from integral septic coordinates, its compactification has one closed cusp, including when the ramification index at the cusps is greater than two.

Let $G=J_{D,H}$ be the generalized Jacobian with reduced modulus $H$, and let $\phi$ be the Abel map from the affine quotient with origin $O_D$. For a rational affine point $R$ coming from integral septic coordinates, use $\phi(R)$ as the translation. The geometric abelian étale fundamental group of the punctured curve is identified by $\phi$ with that of $G$. As in the compact case, the existence of the rational lift over $R$ implies that the given cover is dominated over $\mathbb Q$ by the pullback of $[2^m]$ along $\phi-\phi(R)$, for sufficiently large $m$. It suffices to count cusps on these division covers. [Deligne, Théorie de Hodge III, §10](https://numdam.org/articles/10.1007/BF02685881/)

Fix a cusp $Q_i$ with field $K$ and use $G_i=J_{D,H-Q_i}$ over $K$. Forgetting the framing at $Q_i$ gives a quotient $G_K\to G_i$ with kernel a one-dimensional torus. A local parameter at $Q_i$ appears to order one in that removed framing of the Abel map, with unit framings at all other cusps. Thus the geometric inertia at $Q_i$ on the division cover is the full kernel of $G[2^m]\to G_i[2^m]$. The Abel map to $G_i$ extends over $Q_i$, giving the class $b_i=[Q_i-R]$ with its canonical framings at $H-Q_i$. Quotienting the geometric division fiber by cusp inertia consequently identifies the geometric cusps over $Q_i$, as a Galois set over $K$, with $[2^m]^{-1}(b_i)$ in $G_i$. For $m=1$ this set is transitive by the preceding compact pullback to $C$, since the ramification index is two and the cover has a rational point above $R$.

Put $U=J[2]$ and let $W$ be the two-torsion of the torus of $G_i$. The sequence $0\to W\to G_i[2]\to U\to0$ has dimensions $5,17,12$. Over $L\mathbb Q(J[2])$, the image on $G[2]$ is the full group of shears from $U$ to the six-dimensional two-torsion of the torus of $G$. In fact the Cartier-dual 1-motive is $[\operatorname{Div}^0(H)\to J]$, where the map takes a divisor to its class. Its two-torsion is obtained by taking halves of all differences $[Q_i-Q_j]$, together with $J[2]$. If all differences had a half over $L\mathbb Q(J[2])$, the even sum identity for the seven $[Q_i-O_D]$ would give a half of each of them there, contradicting the cusp calculation. The irreducibility argument for the 72-dimensional shear module in the Prym calculation now gives the full shear group. Passing from $G_K$ to $G_i$ gives all of $\operatorname{Hom}(U,W)$, and the image over $K$ still surjects onto $\operatorname{Sp}(U)$. [Barbieri-Viale and Srinivas, Albanese and Picard 1-motives, §1](https://numdam.org/issues/MSMF_2001_2_87__1_0/)

Use the thickness-one node prime of this ratio. Over the strict henselization at a place of $K$ there, the markings are disjoint smooth sections and the regular quotient model has irreducible nodal special fiber. The integral septic point maps to a section away from the markings, so $[Q_i-R]$ extends to the degree-zero relative Picard scheme with framings at the other six sections. This smooth group scheme has special fiber an extension of the genus-five Jacobian of the normalization by a torus of dimension six, with five dimensions from the framings and one from the node. Multiplication by $2^m$ is surjective on the geometric special fiber and étale, so $b_i$ has compatible inertia-fixed division points. The same lifting for the special-fiber torsion gives inertia invariants of rank at least sixteen in the rank-seventeen Tate module of $G_i$. For an inertia generator acting on $T_2J$ as a primitive transvection, the rank of its difference from the identity on $T_2G_i$ is therefore exactly one. If the compact transvection direction is $u$, its rank-one term is

$$N(z)=\langle \bar z,u\rangle d,\qquad \bar d=u,$$

where bars denote projection to $T_2J$. Indeed the rank-one image projects injectively over $\mathbb Q_2$ to the compact direction, and the pairing functional is integral and primitive, so $d$ is integral. In particular $N^2=0$. In an affine coordinate system on the division tower the action has the form $z\mapsto z+N(z)+\epsilon d$ for some $\epsilon\in\mathbb Z_2$, by comparison with the inertia-fixed division points. The same description holds for all $K$-Galois conjugates, with the pairing possibly scaled by a unit, which does not affect the reduction modulo two. Modulo two their directions include every $d\in G_i[2]$ with nonzero image in $U$, by the full shear and symplectic images. [SGA 7 I, Exposé IX, §12](https://grothendiecksga.com/read/sga7/en/9-12.html)

At a point $z$ of the affine mod-two fiber, call a direction active if some conjugate with that direction moves $z$. There is an active direction at every $z$. Otherwise the subgroup generated by the conjugates would fix its image in the compact mod-two fiber over $[Q_i-R]$. That subgroup is normal and its linear projection is all of $\operatorname{Sp}(U)$, so it can have at most one common fixed point in the compact fiber. Such a point would be fixed by the entire Galois group, contradicting compact division transitivity.

The active directions span $G_i[2]$. For if a nonzero linear form $f$ vanished on their span, choose an active $d'$ and a direction $d$ with $f(d)=1$ and $\langle\bar d,\bar d'\rangle=1$. The latter two linear conditions are consistent because both nonzero forms take the prescribed value one. The conjugate with direction $d$ fixes $z$. Conjugating it by an active one of direction $d'$ gives direction $d+d'$ and moves $z$ by that direction, by the affine transvection formula. This contradicts $f(d+d')=1$.

On the lifts of any point of the $[2^j]$ fiber for $j\ge1$, the $2^j$-th power of a conjugate fixes that entire lower fiber and acts at the next level by translation by $2^j(\langle \bar z,u\rangle+\epsilon)d$ modulo $2^{j+1}$. This follows by squaring the affine inertia formula and using $N(d)=0$. The active-direction span argument gives all translations at the next level. By induction from $m=1$, there is one orbit at each $m$ over $K$. The seven base cusps are conjugate over $\mathbb Q$, proving the assertion.

### Division covers of degree a power of three at ratio five

Use the same $C,D,J,A,P,q$ and $L$ as above. For $a_0\in J_C(\mathbb Q)$ and $m\ge1$, put $t=\max\{0\le j\le m:q(a_0)\in3^jP(\mathbb Q)\}$. The pullback of $[3^m]$ along $R\mapsto q([R-O_C]-a_0)$ has exactly $t+1$ closed cusps. The same count holds for the pullback along $R\mapsto [R-O_C]-a_0$ on $J_C$. For pullbacks on $J$ along rational translates of the Abel–Jacobi map from $D$, there is always one closed cusp.

**Transvections modulo three.** The [division verifier](../verification/length_seven_curves/verify_677_length_seven_ratio_five_division.py) checks irreducible mod-three Frobenius polynomials of degree twelve at $19$ for $J$ and degree eighteen at $73$ for $P$, with eigenvalue orders $146$ and $19684$ respectively. Their powers give elements of prime order $73$ and $37$. Both powers lie in the images over $L$, since $[L:\mathbb Q]=42$ is prime to their orders. They act irreducibly because the orders of $3$ modulo those primes are twelve and eighteen. The thickness-one transvections at $2730239$ on both Tate modules are nontrivial modulo three and come from inertia over $L$, as $L$ is unramified there. For the Prym this follows from the same pairing as at two. Its polarization has degree a power of two and its vanishing direction is primitive.

Here is an elementary generation argument in characteristic three. For either module, take conjugates of the inertia transvection by the irreducible element of prime order $r$. Their directions span the module. The graph on the $r$ directions, joining pairs with nonzero pairing, is connected. It has an edge by nondegeneracy, and the translates of that edge under the $r$-cycle connect every vertex because $r$ is prime. For a direction $v$ already obtained, both nonzero parameters of $T_v(c):z\mapsto z+c\langle z,v\rangle v$ are available by taking powers. A pair of nonorthogonal directions generates $\operatorname{SL}_2$ on its plane $H$, fixing $H^\perp$. Writing a direction as $w+h$ with $w\in H^\perp$, $h\in H$, conjugation by the sign change on $H$ gives $w-h$. Thus $T_{w+h}(1)T_{w-h}(1)T_h(-2)=T_w(2)$ gives the projection to $H^\perp$. Repeating in the complement gives an orthogonal decomposition into symplectic planes with their full groups. For any original direction, its projection onto two of these planes is again available by dropping the other plane components. When this projection is nonzero on both planes, their symplectic groups give all mixed directions, hence the full symplectic group on their sum. The graph joining planes linked in this way is connected, since otherwise the original graph of directions would be disconnected. The same argument joins a sum of planes to a neighboring plane, using transitivity of the symplectic group on nonzero vectors. All transvections are obtained. It follows that the mod-three images over $L$ contain $\operatorname{Sp}_{12}(\mathbb F_3)$ and $\operatorname{Sp}_{18}(\mathbb F_3)$. Lifting the conjugate transvections by taking $3^j$-th powers gives every rank-one direction in the $j$-th congruence quotient, for $j\ge1$. These span the symplectic Lie algebra, identified with symmetric tensors by the pairing. Hence each image contains its full symplectic group over $\mathbb Z_3$.

The joint mod-three image has both symplectic factors independently. Its commutator projects onto each symplectic group by perfectness. By Goursat's lemma this gives their product, as their simple quotients by the centers are nonisomorphic and neither group has an abelian quotient. In particular the simultaneous $(-I,-I)$ lifts to the exact central element $(-I,-I)$ on $T_3J\oplus T_3P$. The $3^j$-th powers of any lift tend to this element because the residual kernel of the ambient linear group is pro-$3$. [Taylor, The Geometry of the Classical Groups, Chapter 8](https://www.maths.usyd.edu.au/u/don/papers/gcg.pdf)

**Cusp translations.** Put $F_\infty=L(J[3^\infty],P[3^\infty])$. A class in $J(L)/3J(L)$ or $P(L)/3P(L)$ stays nonzero over $F_\infty$. Indeed, a Kummer cocycle trivial over $F_\infty$ would factor through the linear image over $L$. Commuting its central $-I$ with each group element shows that the cocycle is a coboundary, because $-2$ is invertible modulo three. Also restriction from $K$ to $L$ on the Kummer classes is injective: inflation–restriction has zero kernel because each torsion module has no invariants over $L$.

Write $H$ for the cusp divisor on $D$. The verified class $[H-Q_i-6P_0]$ is indivisible by three over $K$ and is congruent to $[H-7Q_i]$ modulo three. Thus $[H-7Q_i]$ remains indivisible over $F_\infty$. For any rational translate $b_J=[Q_i-O_D]-r$, a third of $b_J$ over $F_\infty$ would give thirds for all seven conjugates. Subtracting $7b_J$ from their sum would give a third of $[H-7Q_i]$. Consequently the pure Kummer translations for $b_J$ over $F_\infty$ project nontrivially onto $J[3]$. They fill $T_3J$: their closed subgroup is a $\mathbb Z_3$-submodule, its reduction is invariant under the irreducible mod-three image over $L$, and surjectivity modulo three implies equality.

On $P$ the cusp image $v_i$ has order two, so subtracting $v_i$ on the division fiber identifies the Galois action over $K$ with that on the $3^m$-division points of $a=q(a_0)$, up to negation. If $t<m$, write $a=3^ta'$ with $a'\in P(\mathbb Q)\setminus3P(\mathbb Q)$. Its class remains nonzero over $K$ by restriction and corestriction, since $[K:\mathbb Q]=7$, and then over $F_\infty$ by the preceding argument. The pure translations fill $T_3P$ for $a'$, hence $3^t T_3P$ for $a$. Over $K$ the residual action at level $t$ is linear after choosing a rational $3^t$-division point. If $t=m$ this last observation applies directly at level $m$. The $\operatorname{Sp}(\mathbb Z_3)$ action on $P[3^t]$ has $t+1$ orbits, one for zero and one for each nonzero exact order. In fact any primitive vector in the Tate lattice extends to a symplectic basis. This gives the asserted cusp count on $P$. It also proves the count on $J_C$: the isogeny $(\pi_*,q):J_C\to J\times P$ has degree a power of two. The pure Kummer translations on its two factors are independent when $t<m$, by using the primitive pair $(b_J,a')$. Its joint translation subgroup surjects onto each mod-three factor, and invariance under the independent symplectic images makes the reduction the full direct sum. If $t=m$, the pure translations on $J$ suffice. The seven base cusps are conjugate, so counting orbits over $K$ on one fiber counts closed cusps over $\mathbb Q$.

In particular the untwisted Prym cover for $m=1$ has two closed cusps. Its degree is $3^{18}$ and it is geometrically connected since $q$ has connected kernel and the Abel–Jacobi map induces the full first homology of the septic. An integral pair whose image under $R\mapsto q([R-O_C])$ is in $3P(\mathbb Q)$ gives a rational point integral in the inverse image of the affine model. The normalization of that affine model in the cover is finite, and the lift of an integral pair extends to a section by properness. Runge's theorem over $\mathbb Q$ therefore gives effective finiteness in this congruence class. The other classes each have one closed cusp on the corresponding twist. The [next section](#size-of-the-three-division-runge-class) explains why this class does not lead to a numerical cutoff. [Levin, Variations on a theme of Runge, §3](https://jtnb.centre-mersenne.org/item/10.5802/jtnb.634.pdf)

### Size of the three-division Runge class

The Runge class above gives effective finiteness for one congruence class only, and it does not give a usable numerical bound.

**Coverage.** The Prym quotient $P$ is isogenous to $A$, so $\operatorname{rank}P(\mathbb Q)\ge9$ and $P(\mathbb Q)/3P(\mathbb Q)$ has at least $3^9=19{,}683$ classes. Runge applies only to collisions whose class $q([R-O_C])$ is zero. For the image $a$ of a twist $a_0$ with $a\notin3P(\mathbb Q)$, the count $t+1$ above gives one closed cusp at every level $3^m$. For any odd prime $\ell$ we have $v_i=\ell v_i$. If $w$ is a point of the cusp fibre over $K$, then $\ell(v_i-w)=a$, so $a\in\ell P(K)$. Conversely $a\in\ell P(\mathbb Q)$ gives such a point. This is the only mechanism known here for splitting the cusp. Changing $\ell$ therefore again reaches only the class of zero. The 49 grid points already give nine independent classes in $A(\mathbb Q)$, so rational points meet many nonzero classes. Nothing known places integral points in the zero class.

**Size of the cover.** The untwisted cover $Y\to C$ is the pullback of $[3]$ on the nine-dimensional $P$. It is étale over the compact septic and has degree $3^{18}=387{,}420{,}489$. Riemann–Hurwitz gives genus $14\cdot3^{18}+1=5{,}423{,}886{,}847$. Its two closed cusps have degrees $7$ and $7(3^{18}-1)$. A Runge argument needs one function with poles only on the degree-seven cusp, for points near that cusp. It needs a second function with poles only on the large cusp, for points near one of the $3^9-1$ real nonzero lifts of the real cusp. Riemann–Roch guarantees the first function only with pole degree about the genus. An explicit Runge bound needs explicit functions with known poles and controlled heights. On modular curves Bilu and Parent obtain these from modular units. On $Y$ neither the functions nor a model can be computed. Writing down $Y$ needs the $3$-division points of a nine-dimensional abelian variety, whose field has Galois group containing $\operatorname{Sp}_{18}(\mathbb F_3)$ by the section above. Thus the class has no computable cutoff to compare with the exact search through $2^{33554432}$. [Bilu and Parent, Runge's method and modular curves](https://arxiv.org/abs/0907.3306)

**Why the logarithm method still needs a basis.** For every collision the real-branch estimate puts $q([R-O_C])$ within $O(X^{-1})$ of the real two-torsion point $v_1$, using the anti-invariant differentials $x^iy^j\,dx/F'(y)$ with $i+j\le4$. The canonical height of $q([R-O_C])$ is comparable to $\log X$. Thus the upper bound for the logarithm is exponentially small in that height. A lower bound for a single abelian logarithm, with periods, is also exponentially small in the height of the algebraic point. Its constant far exceeds the available ratio, so the comparison gives no bound. The length-five argument avoids this by writing the point in a Mordell–Weil basis. The canonical height then grows quadratically in the coefficients, while Baker–David bounds depend only logarithmically on them. The same conversion is what a length-seven cutoff needs. Its missing input remains a provable finite-index subgroup of $J(\mathbb Q)$ or $A(\mathbb Q)$, with a rank upper bound.

<a id="obstruction-to-rational-kummer-covers-at-ratio-five"></a>

### Obstruction to rational Kummer covers at length seven

Put $P_0=P_{1,0}$. The class $T=[H-7P_0]$ is represented by $\sum_{y=-3}^3[P_{1,y}-P_0]$ because $H$ is linearly equivalent to $E$. For each ratio the [cover verifier](../verification/length_seven_curves/verify_677_length_seven_covers.py) finds a nonzero multiple $[\#J(\mathbb F_p)/7]T$ at a good prime $p$. This multiple would vanish on every class divisible by seven. Thus $T\notin7J(\mathbb Q)$ for all 22 ratios. The witness is $19$ at ratio five, $101$ at ratio twenty, and $151$ at ratio thirty.

Suppose $f\in\mathbb Q(D)^\times$ and $w^\ell=f$ defines a geometrically connected Kummer cover of prime degree $\ell$ that is étale off the cusps. The affine valuations of $f$ are multiples of $\ell$. Since $H$ is a single closed point, write $\operatorname{div}(f)=mH+\ell B$ with $B$ a rational divisor. The degree condition gives $\ell\mid 7m$. If $\ell=7$ and $m$ is prime to seven, then $mT=-7[B+mP_0]$, contradicting cusp indivisibility. In every other case $\ell\mid m$. Then $\operatorname{div}(f)$ is $\ell$ times a rational divisor of degree zero, and trivial rational torsion forces that divisor to be principal. It follows that $f$ is a constant times an $\ell$-th power, which gives a geometrically disconnected cover. The argument excludes every nontrivial rational Kummer cover of $D-H$ because one of composite degree would give a geometrically connected prime-degree subcover.

### Rational Galois covers of the affine quotients

For all 22 ratios, a nontrivial geometrically connected Galois cover over $\mathbb Q$ of $D-H$ must have a perfect Galois group. Here the deck transformations are defined over $\mathbb Q$. It suffices to exclude a cyclic cover of prime degree $\ell$, because a nontrivial abelianization would give such a quotient cover.

Compactify a proposed cyclic cover by normalization. If it ramifies at the closed cusp, the inertia has order $\ell$. The unique point above the cusp then has the same residue field $K$ as the cusp. The inertia acts faithfully by scalars on its tangent line, since a finite-order automorphism in characteristic zero with derivative one at a fixed point is the identity. The field $K$ embeds in $\mathbb R$, so this cannot occur for odd $\ell$. When $\ell=2$, all seven conjugate cusps would ramify, in contradiction to the parity of the ramification degree for a double cover by Riemann–Hurwitz. Thus the compactified cover would be étale.

Over $\overline{\mathbb Q}$ the eigensheaves for the cyclic action on the direct image of the structure sheaf are line bundles of order dividing $\ell$, and multiplication corresponds to multiplication of characters. The line bundle for any nontrivial character has order exactly $\ell$ by geometric connectedness. Galois acts on these bundles through its action on the roots of unity in the characters. Hence they give a subgroup scheme $\mu_\ell\subset J$. The dual of the quotient isogeny by this subgroup has kernel the constant group $\mathbb Z/\ell$. This would give rational $\ell$-torsion on an abelian variety isogenous to $J$. Good reduction and the Frobenius polynomials at the primes in the torsion certificate are invariant under isogeny. The greatest common divisor of the reduction orders is one, which excludes this possibility. [Milne, Abelian Varieties, dual isogenies](https://www.jmilne.org/math/CourseNotes/AV.pdf)

More generally, a geometrically cyclic prime-degree cover defined over $\mathbb Q$ that ramifies at $H$ would be Kummer. The geometric deck group has a Galois character $\chi\colon G_{\mathbb Q}\to\mathbb F_\ell^\times$. The tangent action at the unique ramified point identifies its restriction to $G_K$ with the cyclotomic character. The ratio of the two characters would therefore cut out a Galois subfield of $K$. The only such subfield is $\mathbb Q$ because $[K:\mathbb Q]=7$ and $K$ is not Galois. Hence the deck group is $\mu_\ell$ and the cover is excluded by the Kummer calculation. Covers that acquire their deck transformations over extensions can still be étale over the compact curve.

### Reciprocity for the residual cusp quadratics

Write the trigonal polynomial in $u=X^2$ as $A_3u^3+A_2u^2+A_1u+A_0$, with the coefficients in the order given above. At $t=\alpha=(b/a)^{1/7}$ the finite part of the fiber on the quotient $D$ consists of the roots of $A_2u^2+A_1u+A_0$. Put $\Delta=A_1(\alpha)^2-4A_2(\alpha)A_0(\alpha)$ and $K=\mathbb Q(\alpha)$. The [reciprocity verifier](../verification/supplementary/verify_677_length_seven_reciprocity.gp) finds a rational prime greater than seven at which $N_{K/\mathbb Q}\Delta$ has valuation one for each ratio. In particular both $\Delta$ and its norm are nonsquares.

**Brauer classes from the trigonal base.** Any class in $\operatorname{Br}(\mathbb Q(t))[2]$ whose pullback to $D$ is unramified off the cusps is constant on the base. Indeed, in a degree-three fiber there is a point with both an odd ramification index and odd residue degree, since the sum of the products is three. Except at the fiber containing the cusp, this forces the base residue to vanish by restriction and corestriction. At $t=\alpha$ the residual affine point has field $K(\sqrt\Delta)$ and ramification index one, so the only possible nonzero residue is $\Delta$ modulo squares. With every other residue zero, the Faddeev relation would require its norm to be a square. The verifier excludes this, and the unramified Brauer group of the rational base is the constant group. This argument includes the pole fiber $t=\infty$. [Colliot-Thélène and Skorobogatov, The Brauer–Grothendieck Group, §1.5](https://wwwf.imperial.ac.uk/~anskor/brauer.pdf)

For the septic $C$ the projection has degree six. One can classify the base classes whose residues are supported on the trigonal branch locus and the cusp fiber, and whose pullbacks are unramified on the affine septic. At a trigonal branch value the double root $r$ contributes even ramification index. If $v$ is the third root, the two septic points above it have coordinate $X=\pm\sqrt v$, so the only possible nonzero residue there is the square class of $v=-A_0/(A_3r^2)$. This is the class of $-A_0/A_3$. At the cusp value the finite part of the septic fiber is the even quartic obtained by putting $u=X^2$ in the residual quadratic. The norm of the product of the two roots in $u$ has rational square class $14(1+(b/a)^2+(b/a)^4)$, which the verifier checks is nonsquare. Thus neither root can be square in $K(\sqrt\Delta)$ and the quartic is irreducible. In a biquadratic root field an involution $\sigma$ lifting the other embedding of $K(\sqrt\Delta)$ would make $X\sigma(X)$ fixed by the whole group, so the product of the two roots in $u$ would be square in $K$. Hence $K(\sqrt\Delta)$ is the only quadratic subfield and $\Delta$ is the only possible nonzero residue at the cusp value.

The norms of the possible residues at the trigonal branch values multiply to $N_{K/\mathbb Q}\Delta$ modulo squares, as the verifier checks by resultants. The branch divisor has one irreducible factor except at ratio five. At ratio five its two factors give independent norm classes $19$ and $15332133771259$. The Faddeev relation therefore permits either all these residues and the cusp residue together or none. With $\delta(t)$ the discriminant of the trigonal polynomial, the symbol $(\delta,-A_0/A_3)$ has the all-residue pattern. At $t=b/a$ the cubic is split and separable, and the valuations of both entries at $\infty$ are even. Over the septic one of the three roots is $X^2$, so $-A_0/A_3$ modulo squares is the product of the other two roots. That product is a norm from the quadratic splitting field of those two roots, which is defined by the cubic discriminant. Thus the symbol splits after pullback. The base classes tested here give only constants on the affine septic.

**Reciprocity on primitive centers.** An integral solution also gives a norm condition on its primitive centers even though the original affine symbol has ramification at the origin. Put $g=\gcd(X,Y)$, $x=X/g$ and $y=Y/g$. Outside the primes dividing $2\cdot3\cdot5\cdot7ab$, $N_{K/\mathbb Q}(a\alpha-b)$, or $N_{K/\mathbb Q}\Delta$, all local Hilbert symbols $(y-\alpha x,\Delta)_w$ are one. To see this, at an odd place where both entries are units there is nothing to check. If $y-\alpha x$ vanishes in the residue field, $x$ is a unit by primitivity. If the place lies over a prime dividing $g$, dividing the product equation by $g$ and reducing gives $ay-bx=0$, contrary to the exclusion of the norm of $a\alpha-b$. Thus $X$ is a unit, and $u=X^2$ reduces to a root of the residual quadratic in $u$. Its discriminant is then a unit square locally by Hensel's lemma.

At ratio five there is a second condition from the branch value $-2$. Direct substitution gives

$$F(-2X)-5F(X)=-7X(X^2-1)^2(19X^2-36).$$

Outside $2,3,5,7,19$, the symbols $(y+2x,19)_p$ are one. If $19$ is nonsquare modulo $p$ and $p\mid y+2x$, the product equation first implies $p\nmid g$ by reduction after division by $g$. The displayed factorization forces $X^2\equiv1\pmod p$. The divided difference of $F$ between $Y$ and $-2X$ is a unit, since $F'(\pm2)=-120$. The other factor $19X^2-36$ is a unit too. Its only possible exceptional prime is $17$, where $19$ is square. Hence $v_p(y+2x)$ is even at every relevant nonsplit prime. Equivalently, the prime factors to odd exponent of the primitive linear form outside this fixed set all split in $\mathbb Q(\sqrt{19})$.

These reciprocity identities allow every admissible pair of defect residues. For each ratio the verifier finds a prime $p>7$ with $v_p(N\Delta)=1$. There is one place over $p$ at which $\Delta$ is a nonunit, of residue degree one and valuation one. The grid pair $(0,1)$ gives symbol one, while the verifier finds $(1,y_0)$ for which $y_0-\alpha$ is a unit at all places over $p$ and is nonsquare at that degree-one place. The product of the symbols over $p$ is then minus one. Both grid pairs have primitive representatives and admit nearby local solutions preserving the signs. At $2,3,5$ any required residue class has an exact local solution near a grid pair with those residues, by the nonzero derivatives of $F$ at its roots. With the other local choices fixed, the witness prime switches the reciprocity sign independently of the defects. At ratio five the pair $(1,-3)$ instead of $(0,1)$ switches both products at $19$ and switches only the cusp product at $15332133771259$. These two choices suffice to satisfy both reciprocity identities simultaneously for any prescribed defect class.

### No nonconstant units on the affine curves at any ratio

Let $L$ be the splitting field of $at^7-b$, so all seven cusps on $D$ are defined over $L$. At every good prime among $11,13,17,19$, $b/a$ is a unit and $7$ is prime to $p-1$. The slope polynomial has a unique root over $\mathbb F_p$ and splits over $\mathbb F_{p^e}$ with $e=\operatorname{ord}_7(p)$. Its roots are simple, so $L$ is unramified there and this is its residue field. Since the ramification index is one and $p>2$, torsion in $J(L)$ injects at each such prime. If $f$ is the Frobenius polynomial, the corresponding reduction order is $\operatorname{Res}_x(f(x),x^e-1)$, the product of $1-\pi_i^e$ over its twelve roots. The [PARI/GP verifier](../verification/length_seven_curves/verify_677_length_seven_curves.gp) bounds $|J(L)_{\mathrm{tors}}|$ by intersecting these orders.

For 18 ratios the bound divides four. At any cusp $\tau$, $s=1/X^2$ is a local parameter and $t-t(\tau)$ has a simple zero. To see the second statement, use the equation in $s$ with constant term $at^7-b$ and linear term $-14(at^5-b)s$. Both the $t$ derivative of the constant term and the linear coefficient in $s$ are nonzero at $\tau$. The differential $\eta=X^3\,dX/(aF'(Y))$ is nonvanishing at $\tau$, as is seen by substituting $s$ in the real cusp expression, or by the same formal substitution at every cusp. Each $(t-t(\tau))^j\eta$ for $0\le j\le3$ is regular globally by the degree-three adjunction basis and has vanishing order $j$ at $\tau$. Thus $1,2,3,4$ are gaps at $\tau$. No difference of distinct cusps can have order dividing four, since that would give a function with a single pole of one of those orders.

For $10$, $12$, $4/3$, and $15/2$, the respective torsion bounds are $16$, $64$, $16$, and $416$. At the respective good split primes $211$, $29$, $71$, and $379$, the [cusp verifier](../verification/length_seven_curves/verify_677_length_seven_cusp_units.py) checks that the bound $m$ does not annihilate the difference of two distinct cusps. Let their reductions be $P,Q$. To seek a function with divisor $m(P-Q)$, use the basis $X^{2k-j}Y^j$ of $L(mH)$ for $0\le k\le m$ and $0\le j\le\min(2k,6)$. These monomials are independent by the relation monic in $Y$, and their number $7m-5$ equals the dimension by Riemann–Roch. Multiply the function by $s^m$, so a monomial becomes $s^{m-k}t^j$. Vanishing to order $2m$ at $P$ and to order $m$ at the other five cusps besides $P,Q$ imposes $7m$ linear conditions. The computed matrices have full column rank in all four cases.

For each curve there is consequently a cusp difference of infinite order. The rational vector space of degree-zero divisors on the seven cusps is irreducible under a Galois $7$-cycle, which exists by transitivity and has augmentation polynomial $\Phi_7$. The kernel of its map to $J(L)\otimes\mathbb Q$ is invariant under that cycle. The nontorsion difference makes the map nonzero, hence injective. In particular a function on $D$ with divisor supported on the cusps must be constant, even over $\overline{\mathbb Q}$. The same holds on the septic $C$, since the norm down to $D$ pushes forward the divisor and the seven points at infinity map bijectively to the seven cusps. Thus neither affine model supplies a nonconstant unit for a direct Baker–Bilu argument. A nontrivial finite étale cover can still change the unit group. [Landesman–Poonen, §1](https://arxiv.org/html/2306.11799)

The two general effective criteria do not settle these curves. Bilu's theorem for Galois coverings needs $\overline{\mathbb Q}(C)/\overline{\mathbb Q}(x)$ to be Galois. By the automorphism calculation above, neither curve has a Galois map to $\mathbb P^1$. Passing to the Galois closure of $X$ does not help either. The lift of an integral point is defined over the splitting field of the fibre, which varies with $X$. Baker–Bilu needs a finite étale cover of the affine curve with a nondegenerate map to $\mathbb G_m^2$. Landesman and Poonen prove that removing a single point outside a countable set leaves no such cover with even one nonconstant unit. Their theorem gives no test for a particular boundary. The checks available here are the rational Kummer, solvable Galois and abelian two-power exclusions above. Covers with nonabelian geometric monodromy remain untested. [Bilu, Quantitative Siegel's theorem for Galois coverings](https://core-prod.cambridgecore.org/core/services/aop-cambridge-core/content/view/AB122815987867C6DD4F8BA5473C52FB/S0010437X97000225a.pdf/quantitative-siegels-theorem-for-galois-coverings.pdf) · [Landesman–Poonen, Theorems 1.1–1.2](https://arxiv.org/html/2306.11799)

### Hilbert modular families on the affine curves

A non-isotrivial family of abelian varieties of $\mathrm{GL}_2$-type with good reduction on the affine septic would give a different route to an effective integral-point calculation. Alpöge's effective theorem over $\mathbb Q$ applies after spreading such a family out over $\mathbb Z[1/N]$, since its specialization at every integral point then has good reduction outside a fixed set. The map to moduli must be nonconstant so that the fibers over its finitely many specialized moduli points are finite. [Alpöge, Modularity and effective Mordell I, Theorems 1.1 and 1.2](https://arxiv.org/abs/2109.07917)

**Small residual images at ratio five.** If a number field $N$ has degree divisible only by $2,3,5$, neither the original septic nor the quotient minus its cusps has a geometrically connected cyclic étale cover of degree $2$, $3$, or $5$ over $N$ with deck transformations defined over $N$. To prove this, first note that the seven cusps still form one orbit, since $[N:\mathbb Q]$ is prime to seven. This remains true after adjoining the relevant roots of unity, which increases the degree by a divisor of four or two. Over the resulting field the proposed cover is Kummer. Its divisor has valuations divisible by $\ell$ off the cusps, so the degree condition makes the common cusp valuation divisible by $\ell$ as well. The cover is therefore étale on the compact curve and would supply rational $\ell$-torsion on its Jacobian.

There is no such torsion. A Galois element of prime order $r\notin\{2,3,5\}$ in a residual representation has a conjugate in the image over $N$, by counting fixed cosets in its action on the cosets of that image. In particular an element with no fixed nonzero vector still rules out rational torsion after restriction. Use the order-$13$ Frobenius on $J[2]$ and the prime-order elements on $J[3]$ and $P[3]$ above. For five, Frobenius on $J[5]$ at $11$ has two irreducible factors of degree six, both of eigenvalue order $7812$. On $P[5]$ at $19$ it has two irreducible factors of degree nine, both of order $1953124$. Taking powers gives elements of order $31$ with no fixed nonzero vector in each module. The [Hilbert modular verifier](../verification/supplementary/verify_677_length_seven_hilbert.py) checks these fifth-torsion calculations. For odd torsion the septic Jacobian is the product of the two factors up to a power-of-two isogeny. Any rational septic two-torsion must belong to $A[2]$ because its norm belongs to $J[2]$. Its image in the branch-subset quotient is zero, as there is no invariant nonzero even subset modulo complement when all seven cusps are conjugate. The remaining subgroup is $\pi^*J[2]$.

Consider an abelian scheme over either affine curve at ratio five with an action by a number field $E$ of degree equal to the relative dimension. At a prime $\lambda$ of $E$ above $\ell$ its Tate module gives a rank-two representation over $E_\lambda$. It has an invariant $\mathcal O_{E_\lambda}$-lattice, obtained by taking the span of the integral Tate lattice over that ring. A rational origin splits the affine fundamental group into its geometric subgroup and the absolute Galois group. Pass to the field $N$ cut out by the specialization of the residual representation at the origin. Its degree divides the order of the residual general linear group. Over $N$ the image modulo $\lambda$ thus consists of the geometric image. If the residue field is $\mathbb F_2$ or $\mathbb F_3$, the general linear group is solvable of order six or forty-eight. Any nontrivial geometric image would give a cyclic quotient of order two or three and a cover just excluded. For $E=\mathbb Q(\sqrt5)$ and $\ell=2$ the field is $\mathbb F_4$, and $[N:\mathbb Q]$ divides $180$. For a polarization with self-adjoint $E$-action the geometric determinant is one, by the alternating $E_\lambda$-valued pairing obtained from the polarization using the trace. The group $\operatorname{SL}_2(\mathbb F_4)\cong A_5$ has only solvable proper subgroups. Any nontrivial proper geometric image would again give an excluded cyclic quotient.

If the geometric residual image is trivial, the whole geometric $\lambda$-adic image is trivial. In fact, once the image is trivial modulo $\lambda^j$, the next congruence quotient is additive and the arithmetic section over $N$ acts trivially on it by conjugation. A nonzero quotient would give a homomorphism from the geometric group onto $\mathbb Z/\ell$ invariant under this section, hence a cyclic cover defined over $N$. This proves the claim by induction. Since the corresponding Betti monodromy is $E$-linear, triviality at one completion implies it is trivial over $E$. The polarized period map then lands in the bounded realization of Siegel space, extends over the compactification by removability, and is constant. Thus a non-isotrivial family requires residue degree at least two at every prime over two and three. In particular there is no such elliptic family, and a family with real multiplication by $\mathbb Q(\sqrt5)$ must have the full geometric $A_5$ image on its two-torsion.

**The affine chart at discriminant five.** For all 22 ratios neither affine curve admits a nonconstant morphism into the Elkies–Kumar chart with regular coordinates $(g,h,z)$ and everywhere invertible $h$. Indeed, the absence of units makes $h$ constant. At fixed $h\ne0$ the equation $z^2=2(6250h^2-4500g^2h-1350gh-108h-972g^5-324g^4-27g^3)$ has a genus-two normalization except at $h=2/3125$ and $27/3125$. The verifier computes the resultant of the quintic with its derivative. At the two nonzero exceptional values the quintic is a square linear factor times a squarefree cubic, giving genus one. A nonconstant morphism would extend to the projective curve and induce a map onto a genus-one or genus-two target, excluded by the certified geometric simplicity results. A map meeting the complement of the chart is still possible. [Elkies–Kumar, K3 surfaces and equations for Hilbert modular surfaces, Theorem 16](https://arxiv.org/abs/1209.3527)

### Families with residue fields of order two or three at all 22 ratios

At every ratio, let an abelian scheme over the affine septic or the affine quotient have an action by a number field $E$ of degree equal to its relative dimension. If $E$ has a prime of residue field $\mathbb F_2$ or $\mathbb F_3$, the family is isotrivial. In particular neither affine curve carries a non-isotrivial elliptic scheme over $\mathbb Q$. This extends the ratio-five statement above.

The [elliptic-family verifier](../verification/length_seven_curves/verify_677_length_seven_elliptic_families.py) finds, for each ratio, Frobenius elements on $J[2]$, $J[3]$ and $P[3]$ with squarefree characteristic polynomials. Each element has a power of prime order $r\ge7$ with no nonzero fixed vector. Such a power exists exactly when every eigenvalue order has the full $r$-part of their least common multiple. The primes $r$ found are $7$, $13$, $19$ and $73$.

Let $\lambda$ be the prime of $E$ with residue field $\mathbb F_\ell$, $\ell\in\{2,3\}$. Let $N$ be the field cut out by the residual representation at the rational origin, and adjoin $\mu_\ell$. The resulting field $N'$ has degree dividing $2|\operatorname{GL}_2(\mathbb F_\ell)|$, which is supported on $2$ and $3$. For any Galois module $M$, the image of $G_{N'}$ has index $[F\cap N':\mathbb Q]$ in the image of $G_{\mathbb Q}$, where $F$ is the field of $M$. This index divides $[N':\mathbb Q]$, so it is prime to $r$. Counting fixed cosets of an element of order $r$ therefore puts a conjugate of the fixed-point-free power in the image of $G_{N'}$. Thus $J(N')[2]$, $J(N')[3]$ and $P(N')[3]$ vanish. The septic Jacobian has no $N'$-rational two-torsion, since such torsion lies in $\pi^*J[2]$ when the seven cusps are conjugate. It has none of order three, since it is isogenous to $J\times P$ by a two-power isogeny.

The degree of $N'$ is prime to seven, so the cusps form one orbit over $N'$. A geometrically connected cyclic cover of degree $\ell$ of either affine curve, with deck group over $N'$, is Kummer. Its cusp valuation is divisible by $\ell$ because the principal divisor has degree zero. The cover is then étale on the compact curve and gives a nonzero $N'$-rational point of order $\ell$ on the Jacobian, which we have excluded. The residual geometric image is solvable, as a subgroup of $\operatorname{GL}_2(\mathbb F_\ell)$. Any nontrivial image would give such a cyclic cover of degree two or three. The ratio-five argument above now applies unchanged: triviality modulo $\lambda$ propagates to the whole $\lambda$-adic geometric image, and the period map is constant. Run `python -B length_seven_curves/verify_677_length_seven_elliptic_families.py` with python-flint. The run takes about two minutes.

This closes the elliptic case of the effective route through modularity at every ratio. Families whose coefficient field has residue degree at least two at every prime over $2$ and $3$, such as $E=\mathbb Q(\sqrt5)$, remain open. At ratio five such a family with $E=\mathbb Q(\sqrt5)$ would need the full geometric $A_5$ image on its two-torsion.

## Product ratios that are perfect powers

Fix $k\ge5$. If the reduced product ratio is $b/a=(u/v)^e$ for $e>1$ dividing $k$, an explicit bound on the earlier start reduces the entire ratio case to a finite search. The [verifier](../verification/supplementary/verify_677_power_ratios.py) rules out all 54 eligible length and ratio pairs through length thirty. In particular it excludes ratio $8$ at length nine and ratios $4,9,36,9/4$ at length ten. These exclusions hold for the product equation itself with disjoint blocks.

Write $x=n+1$, $y=m+1$, $d=k/e$, and $F(x)=x(x+1)\cdots(x+k-1)$. Let $G$ be the polynomial part of the expansion of $F(x)^{d/k}$ at positive infinity. It is monic of degree $d$ with rational coefficients, since $F(x)=x^kf(1/x)$ for an integer polynomial $f$ with $f(0)=1$. The verifier computes the coefficients through degree $d$ of $f(z)^{d/k}$ from the differential equation $kf\Phi'=df'\Phi$. Let $A=DG$ with $D$ a positive common denominator of the coefficients of $G$.

For the error bound, take $B=2(k-1)$ and write $f(z)^{d/k}=\prod_{j=1}^{k-1}(1+jz)^{d/k}=\sum_{i\ge0}c_i z^i$. Each generalized binomial coefficient in these factors has absolute value at most one because $0<d/k<1$. At $z=1/B$, the sum of the absolute terms of each factor is bounded by the geometric series $1/(1-j/B)\le2$. Thus $|c_i|\le 2^{k-1}B^i$. Summing the tail from $i=d+1$ for $x\ge2B$ gives

$$|DF(x)^{d/k}-A(x)|\le \frac{D\,2^k B^{d+1}}{x}.$$

Put $C=D\,2^k B^{d+1}$. Since $F(y)^{d/k}=(u/v)F(x)^{d/k}$ at a solution, the integer $vA(y)-uA(x)$ has absolute value at most $(u+v)C/x$. It must vanish once $x>(u+v)C$. Comparing the lower coefficients of $A$ with its leading term also gives an explicit bound beyond which $A(x)\ge Dx^d/2$.

If it vanishes, then $F(y)^d/A(y)^k=F(x)^d/A(x)^k$. The derivative of this ratio, where $F$ and $A$ are positive, has the sign of $dF'A-kFA'$. This polynomial is nonzero. There is a simple root of $F$ that is not a root of $A$, because $d<k$. Evaluating there leaves the nonzero term $dF'A$. For $x\ge1$ beyond the sum of the absolute values of the lower coefficients divided by the absolute leading coefficient, the derivative has constant nonzero sign. The ratio is then strictly monotone for both $x$ and $y$. Since $y>x$, this contradicts equality and finishes the bound.

The verifier lists every possible perfect-power ratio using the defect exponents. For each prime $p<k$, the $p$-adic exponent of the defect at start $n$ is

$$\sum_{p^j<k}\left(\left\lfloor\frac{n+k}{p^j}\right\rfloor-\left\lfloor\frac{n}{p^j}\right\rfloor-1\right).$$

Each term counts the multiples in the block after subtracting the one copy already in the LCM. Powers at least $k$ contribute zero. This exponent depends only on $n$ modulo the largest power $p^j<k$. These moduli are pairwise coprime, so all local choices for the two starts can be combined by the Chinese remainder theorem. A ratio is an $e$th power exactly when $e$ divides every exponent difference. For each listed ratio, the verifier uses the [centered continued-fraction search](#continued-fraction-search-for-lengths-five-through-twelve) through the computed bound and tests the product equation exactly. Run `python supplementary/verify_677_power_ratios.py` or pass `--max-length` to check a different range.

## Continued-fraction search for lengths five through twelve

An exact search found no collision for $5\le k\le12$ with earlier block $n+1,\ldots,n+k$ and $n\le10^{250}$. The later start is unrestricted. This also excludes every gap $d\le10^{247}$ at these lengths. The period tables give $kb/(b-a)\le396$ for every admissible product ratio $b/a$. With $\alpha=(b/a)^{1/k}$, the inequality $1-\alpha^{-k}<k(\alpha-1)$ and the fixed-gap bound below give $n+1<396d$.

Run [the centered search](../verification/search_677_centered.py) with Python 3.9 or later. The default checks through $10^{100}$. For the full run, pass `--max-start` followed by the decimal integer $10^{250}$. A separate direct LCM enumeration with $n\le50{,}000$ reproduced the check and matched all 96 overlapping equal-LCM pairs when overlaps were allowed as controls.

### Bounding the difference between the centers

Write $X=2n+k+1$, $Y=2m+k+1$, and let $J=\{k-1,k-3,\ldots\}\cap\mathbb Z_{>0}$. The centered block product satisfies

$$2^k P_k(n)=X^kG(X),\qquad G(X)=\prod_{j\in J}(1-j^2/X^2).$$

Here $P_k(n)=\prod_{i=1}^k(n+i)$. At a collision with reduced product ratio $b/a$, set $u=Y/(\alpha X)$. The function $G$ increases and stays below $1$ on $X\ge k+1$. Thus $u^k=G(X)/G(Y)<1$ and $u^k\ge G(X)\ge 1-H/X^2$, where $H=\sum_{j\in J}j^2$. Since $1-u\le1-u^k$, we have $0<\alpha X-Y\le\alpha H/X$. For $X^2\ge 2H$ the bound improves to $2\alpha H/(kX)$ because $1+u+\cdots+u^{k-1}\ge k/2$.

### Enumerating all candidates in each interval

The program obtains rational bounds $t/S\le\alpha<(t+1)/S$ by comparing integer powers. For each dyadic interval $L\le X\le U$, it chooses a continued-fraction convergent $p/q$ to $t/S$ with $q\le L$. If $C$ is an integer with $\alpha X-Y<C/X$ throughout the interval, then the integer $z=pX-qY$ satisfies

$$\left(p-q\frac{t+1}{S}\right)X<z<\left(p-q\frac{t}{S}\right)X+\frac{qC}{X}.$$

The left bound is linear in $X$ and the right bound is convex. Evaluating both at the endpoints bounds every possible $z$. Adjacent convergents have determinant $\pm1$, so the previous convergent supplies a particular integral solution of $pX-qY=z$. Adding multiples of $(q,p)$ gives the entire progression. The implementation chooses $S$ to be a power of two with $S\ge4X_{\max}^2$ for exact dyadic interval arithmetic. It checks the product equation along each progression modulo 1009, where it is periodic in the progression index with period dividing 1009. For the retained centers the program checks disjointness, the defect ratio, and equality of the two LCMs. The endpoint inequalities certify coverage using exact rational arithmetic even when a convergent gives poor bounds.

For each fixed $k\ge5$, Rakaczki’s Theorem 2 gives finiteness even for rational solutions of each reduced block-product equation. The theorem gives no explicit height bound that would make this search exhaustive beyond its stated range. [Rakaczki, Acta Arithmetica 110 (2003)](https://www.impan.pl/shop/en/publication/transaction/download/product/83210)

## Every defect class survives a fixed-modulus test

Fix a length $k\ge2$, a modulus $A$, and any two start residues $n_0,m_0$ modulo the defect period $T=\operatorname{lcm}(1,\ldots,k-1)$. There are disjoint blocks in these classes whose LCMs are both multiples of $A$.

For each prime power $p^e$ in $A$, write $v=v_p(T)$. Choose indices $i,j\in\{1,\ldots,k\}$ with $n_0+i\equiv m_0+j\equiv0\pmod{p^{\min(e,v)}}$. They exist because $p^{\min(e,v)}\le k$. Impose the congruences $n\equiv-i$ and $m\equiv-j$ modulo $p^e$. These are compatible with the two prescribed classes modulo $T$. The Chinese remainder theorem combines the constraints, and translating within the resulting classes makes both starts nonnegative and the blocks disjoint. For every $p^e$ in $A$, each block then contains a multiple of $p^e$.

Consequently, each compatible defect ratio and pair of start residues has witnesses to $M_k(n)\equiv M_k(m)\pmod A$ for every fixed $A$. These witnesses also solve the reduced product equation modulo $A$, since $P_k(n)=D_k(n)M_k(n)$. A sieve based on such congruences can reject individual candidates, while ruling out a whole defect class requires an additional restriction.

## Every pair of entries needs a prime-power link

At lengths five, seven, eight, nine and ten, any collision requires a retained edge at every pair of positions at the cutoffs below. Thus the number of distinct prime bases with maximal powers above the cutoff is at least the number of pairs. The method extends to any fixed $k\ge5$ and cutoff $C\ge k-1$, with a computable start bound for the exclusions.

| Length | Cutoff $C$ | Order parameter $s$ | Start bound for a missing edge | Required edges |
| ---: | ---: | ---: | ---: | ---: |
| 5 | 150 | 3 | $2^{1862}$ | 25 |
| 7 | 100 | 1 | $2^{5424}$ | 49 |
| 8 | 78 | 1 | $2^{8218}$ | 64 |
| 9 | 100 | 1 | $2^{14832}$ | 81 |
| 10 | 100 | 1 | $2^{23479}$ | 100 |

Run `python length_seven_search/verify_677_all_edges.py` for length five. Pass `--length 7 --cutoff 100 --decay 1`, `--length 8 --cutoff 78 --decay 1`, `--length 9 --cutoff 100 --decay 1`, or `--length 10 --cutoff 100 --decay 1` for the other cases. The optional `--workers` flag parallelizes the auxiliary polynomial and resultant calculations and the searches by ratio.

In particular, a length-nine collision would use every shift from $-8$ to $8$. Each of the nine equal-position pairs needs its own prime base, and all nine corresponding powers divide the gap $m-n$.

At length ten the exact search covered all 37 admissible ratios through $n=2^{23479}$, inclusive, with unrestricted later start and gap at least ten. It found no collision. The missing-link bound therefore forces all 100 links with maximal prime powers greater than 100. To replay just the search, run `python -B -c "from verify_677_all_edges import find_collision; print(find_collision(10, 2**23479, 12))"`. It returns `None`.

As in the graph construction below, assign every maximal prime power of the common LCM exceeding $C$ to its unique pair of entries. The retained factors are pairwise coprime. Their products at each entry divide that entry, and the product of the residual factors on either side divides $D_k(n)\operatorname{lcm}(1,\ldots,C)$ on the earlier side and $D_k(m)\operatorname{lcm}(1,\ldots,C)$ on the later side. Write $B=\max D_k\cdot\operatorname{lcm}(1,\ldots,C)$ and $T=\operatorname{lcm}(1,\ldots,k-1)$.

### An auxiliary polynomial for one pair of positions

Fix positions $(i,j)$, and let $z=n+i$, $w=m+j$, and $F_i(z)=\prod_{u=1}^k(z+u-i)$, with the same definition for $F_j(w)$. The product equation is $P(z,w)=0$ for

$$P(z,w)=F_j(w)-(b/a)F_i(z).$$

Fix an integer $s\ge1$ and put $N=k(s-1)+\binom{k}{2}+1$. Because $F_j'(0)\ne0$, there is a unique truncated series $r(z)\in z\mathbb Q[z]/(z^N)$ with $P(z,r(z))\equiv0\pmod{z^N}$. Its coefficients are computed successively from the simple root at zero. In the same quotient ring form

$$G(z,w)=\frac{F_j(w)-F_j(r(z))}{w-r(z)}.$$

This difference quotient is monic of degree $k-1$ in $w$. Choose a nonzero $h(z)$ of degree less than $N$ such that $H(z,w)=h(z)G(z,w)\bmod z^N$ has total degree at most $N-s$. For each $w$-degree $v=0,\ldots,k-1$, this imposes $s+v-1$ homogeneous linear equations on the $N$ coefficients of $h$. There are $N-1$ equations altogether, so a nonzero choice exists. The $w^{k-1}$ coefficient of $H$ is $h$, which ensures $H\ne0$. Rescale $h$ and $H$ so that $H$ has integral coefficients. The construction gives

$$(w-r(z))H(z,w)\equiv h(z)P(z,w)\pmod{z^N}.$$

Write $g_1=F_j'(0)$ and $S=a g_1^2 T$. The coefficient of $z^u$ in $r$ has denominator dividing $(a g_1^2)^u$. Indeed $F_j(g_1 v)/g_1^2$ has integer coefficients and linear term $v$, so its formal inverse has integer coefficients. Composing that inverse with $(b/a)F_i(z)/g_1^2$ and multiplying by $g_1$ gives the claimed series. In particular $E=(a g_1^2)^N$ clears the denominators of $r$ and $(b/a)h$. The polynomial $h$ is integral as the leading $w$ coefficient of $H$.

For a retained prime power $p^e$ at position $(i,j')$ with $j'\ne j$, we have $p^e\mid z$ and $w\equiv j-j'\pmod{p^e}$. Multiplying the congruence by $E$ gives $p^{Ne}\mid E(w-r(z))H(z,w)$ at a collision. If $e>v_p(S)$, every term of $r(z)$ has valuation at least $v_p(T)+1$, while $v_p(w)=v_p(j-j')\le v_p(T)$. This shows $v_p(E(w-r(z)))\le v_p(ET)\le N v_p(S)$. If $e\le v_p(S)$, then $Ne\le N v_p(S)$ directly. Each prime occurs on just one edge.

Let $W$ be the product of retained powers at $(i,j)$, with $W=1$ for a missing edge. Write $R_i$ for the residual factor of $z$, so $R_i\le B$. Keeping the possible denominator contributions from $W$ and this residual gives

$$\operatorname{denom}\bigl(H(z,w)/z^N\bigr)\ \mid\ (R_iSW)^N.$$

The smallest of the factors $(m+u)/(n+u)$ is the one at $u=k$, so $m+k\le(b/a)^{1/k}(n+k)$. With any integer $\beta>(b/a)^{1/k}$ we have $w\le k\beta z$. Put $A=\sum |H_{u,v}|(k\beta)^v$, where $H_{u,v}$ are the coefficients of $z^u w^v$. Then $|H(z,w)/z^N|\le A/z^s$. If $H(z,w)$ is nonzero, these two estimates force

$$z^s\le A(BSW)^N.$$

### Eliminating the zeros of the auxiliary polynomial

The polynomial $P$ is irreducible by Rakaczki's Theorem 4, since $k\ge5$ and $b/a>1$. Because $H$ has $w$-degree less than $k$, the resultant $\operatorname{Res}_w(aP,H)$ is nonzero. The $k$ roots of the monic $P$ in $w$ lift the distinct roots $j-j'$ of $F_j$, for $1\le j'\le k$, to power series in $z$. At every root except $r$, the factor $w-r(z)$ in the congruence for $H$ is a unit in $\mathbb Q[[z]]$. Thus $H$ vanishes modulo $z^N$ at those $k-1$ roots. The product formula for the resultant gives a factor $z^{N(k-1)}$. [Rakaczki, Theorem 4](https://www.impan.pl/shop/en/publication/transaction/download/product/83210)

At large $|z|$, every root $w$ of $P$ has size $O(|z|)$ directly from $F_j(w)=(b/a)F_i(z)$. Thus the degree of the resultant is at most $k(N-s)$. After removal of $z^{N(k-1)}$, its degree is at most $N-ks=(k-1)(k-2)/2$. The verifier recovers this polynomial from exact Sylvester determinants at distinct positive integers and bounds its roots by the Cauchy bound. This gives a computable upper bound on $z>0$ whenever $H(z,w)=P(z,w)=0$.

The verifier constructs the truncated root in the scaled coordinate $z=(a g_1^2)Z$, where its coefficients are integers. It also uses $F_{k+1-i}(z)=(-1)^kF_i(-z)$ to reflect both positions at once, or either position independently at even length. Applying the same sign changes to $H$ preserves its coefficient bound and the absolute values of the resultant coefficients. Thus each representative calculation covers its reflected positions.

For a missing edge take $W=1$ and use the larger of the two bounds for $z$ over all ratios and positions. For each row of the table, the exact continued-fraction search checks up through the largest bound, with unrestricted later start, and finds no collision. For a fixed $k$ and $C$, allowing larger $s$ gives a further restriction on all the edge products. For any $\epsilon>0$, there are effective positive constants $c_1,c_2$ and a start threshold such that beyond it every edge product in a hypothetical collision satisfies

$$c_1(n+1)^{1/k-\epsilon}\le W\le c_2(n+1)^{1/k+\epsilon}.$$

In fact $s/N$ tends to $1/k$ from below. The lower bound follows from $z^s\le A(BSW)^N$ above the exceptional threshold. The product of the $k$ edge weights in a row divides $n+i$, so applying the lower estimate to the other $k-1$ entries in the row gives the upper bound after choosing $s$ large enough.

For odd $k$ the centers $X=n+(k+1)/2$ and $Y=m+(k+1)/2$ are entries of the blocks. Their gcd is at least the retained product in the central cell. Consequently the reduced denominator $q$ of $Y/X$ is at most a constant times $X^{1-1/k+\epsilon}$. The centered estimate above gives $0<(b/a)^{1/k}-Y/X\ll X^{-2}$. Together these give effective bounds $0<(b/a)^{1/k}-Y/X\ll q^{-\eta}$ for any $\eta<2k/(k-1)$, above a computable start threshold. At length five this permits any exponent below $5/2$. An explicit lower approximation bound with a smaller exponent for one of the seven fifth roots would give an upper bound for the start in that ratio class.

### Approximation from two symmetric positions at Pell lengths

Suppose $k\ge5$ and $k^2-3u^2=1$ for an integer $u>0$. The first such lengths are $7,26,97$. For a collision with product ratio $b/a$, set $X=2n+k+1$, $Y=2m+k+1$, and $\alpha=(b/a)^{1/k}$. The product of the doubled entries is

$$P_k(Z)=\prod_{j=1}^k(Z+2j-k-1)=Z^k-\frac{k(k^2-1)}6 Z^{k-2}+O_k(Z^{k-4}).$$

Its $2/k$ power satisfies $P_k(Z)^{2/k}=Z^2-u^2+O_k(Z^{-2})$ by Taylor expansion. Write $S=k(k^2-1)/6$. For $Z^2\ge4S$, the terms of degree two and above in $1/Z^2$ in $P_k(Z)/Z^k$ have total absolute value at most $2S^2/Z^4$. Also $3/4\le P_k(Z)/Z^k\le1$, so the second derivative of $w^{2/k}$ on that interval has absolute value below $2$. These bounds give $|P_k(Z)^{2/k}-(Z^2-u^2)|\le3S^2/Z^2$. Since $P_k(Y)=\alpha^k P_k(X)$, the resulting rational approximation satisfies

$$\left|\alpha^2-\frac{Y^2-u^2}{X^2-u^2}\right|\ll_k X^{-4},$$

where the implied constant can be computed by bounding the Taylor remainder and using the finite list of ratios at length $k$.

The Pell equation gives $u\le k-1$ and $u\equiv k-1\pmod 2$, so $X-u$ and $X+u$ are twice two entries of the earlier block. The same two positions give $Y-u$ and $Y+u$ in the later block. The four edge products between these positions are pairwise coprime and their product divides both $X^2-u^2$ and $Y^2-u^2$. The edge lower bounds above therefore give $q\ll_{k,\epsilon}X^{2-4/k+4\epsilon}$ for the reduced denominator. In terms of $q$, the approximation error is $O_{k,\eta}(q^{-\eta})$ for any $\eta<2k/(k-2)$, with effective constants. At length seven this permits every exponent below $14/5$. To turn the estimate into a start bound for an individual ratio, it suffices to have an effective lower bound for rational approximations to $(b/a)^{2/k}$ with an exponent below $2k/(k-2)$.

### Exact exclusion through a larger bound at length seven

The defect values at length seven are $12\cdot 2^{e_2}3^{e_3}5^{e_5}$. Here $e_2$ is $0,2,1,2$ in order for $n\bmod 4$, $e_3=1$ exactly for $n\equiv2\pmod3$, and $e_5=1$ exactly for $n\equiv3,4\pmod5$. This follows by counting multiples of $2,4,3,5$ in the block and subtracting the first at each power. The Chinese remainder theorem makes the three choices independent. The admissible ratios are the 22 products $2^i3^j5^\ell>1$ with $-2\le i\le2$ and $-1\le j,\ell\le1$, and the largest is $60$.

Use the undoubled centers $X=n+4$ and $Y=m+4$, and put $F(X)=X(X^2-1)(X^2-4)(X^2-9)$. If $z=X^2-4$, then

$$F(X)^2=z^7 W(z),\qquad W(z)=1-\frac{42}{z^2}-\frac{44}{z^3}+\frac{465}{z^4}+\frac{900}{z^5}.$$

For $z\ge12$, we have $0<1-W(z)<46/z^2$ and $W(z)>2/3$. Also $W'(z)>0$, since its numerator over $z^6$ is $84z^3+132z^2-1860z-4500$. On $[2/3,1]$ the derivative of $w^{1/7}$ is at most $3/14$. Write $\beta=(b/a)^{2/7}<4$ and $p/q=(Y^2-4)/(X^2-4)$ in lowest terms. The product equation gives

$$0<\beta-\frac pq
 =\beta\left(1-\left(\frac{W(X^2-4)}{W(Y^2-4)}\right)^{1/7}\right)
 <\frac{40}{(X^2-4)^2}.$$

Apply the [49-link certificate](#every-pair-of-entries-needs-a-prime-power-link) to the four pairs between the offsets $-2,2$ on the two sides. Four pairwise coprime powers greater than $100$ divide both $X^2-4$ and $Y^2-4$. Thus $X^2-4\ge Gq$ with $G=101^4$, and $0<\beta-p/q<40/(G^2q^2)$.

Fix a center bound $H$ and a dyadic denominator $S>H^4$. The exact dyadic $r=\lfloor S\beta\rfloor/S$ differs from $\beta$ by less than $1/S$. A collision with $X\le H$ would have $q\le(H^2-4)/G$, so $|r-p/q|<41/(G^2q^2)<1/(2q^2)$. Legendre's criterion puts $p/q$ among the convergents of $r$. The verifier checks that the reduced denominator of $r$ exceeds $(H^2-4)/G$, so $p/q$ would be an earlier convergent. If $A$ is the largest partial quotient of $r$, every earlier convergent has error at least $1/((A+2)q^2)$ by the complete-quotient formula. Hence $41(A+2)\le G^2$ rules out the collision.

The verifier replays the 49-link result, then checks the two dyadic conditions for every ratio with $H=2^B+4$. It can batch exact Euclidean steps when continued fractions of two bounds from the leading bits agree. For the full range, run the [verifier](../verification/length_seven_search/verify_677_length_seven.py) with `--exponent 134217728 --workers 4 --flint --flint-cfrac-library FILE`, using the path to a 64-bit FLINT shared library for `FILE`. That option uses the half-GCD algorithm to obtain the continued fraction and reconstructs the exact dyadic before taking the largest partial quotient. The verified run used python-flint 0.9.0 and its FLINT 3.6.0 library. It found the largest partial quotient $20{,}820{,}542{,}277$ at ratio $3$ and excludes all earlier starts through $n=2^{134217728}$ with the later start unrestricted. The run took 40 minutes with four workers. The earlier bounds $2^{67108864}$, $2^{33554432}$, $2^{16777216}$ and $2^{1048576}$ yielded maxima of $3{,}849{,}863{,}444$ at ratio $4$, $946{,}898{,}870$ at ratio $6$, $2{,}917{,}447{,}737$ at ratio $5/4$ and $70{,}874{,}162$ at ratio $6$, respectively, for their different dyadic approximations. Without the optional library, the verifier retains the exact batched Euclidean path. [FLINT, Continued fractions](https://flintlib.org/doc/fmpq/cfrac.html)

The approximation would give a global cutoff with an effective irrationality exponent strictly below $14/5$. Direct substitution of the 22 ratios into Voutier's Theorem 2.1 with the smaller tabulated $D_7$ gives no such exponent. The lowest exponent from these substitutions is greater than $4.25$, at $6/5$. This leaves larger starts open. [Voutier, Theorems 2.1–2.2 and Table 1](https://arxiv.org/pdf/2111.01044)

The direct substitution can be improved by rescaling. Voutier's theorem applies to $(A/B)^{m/7}$ with $m\in\{1,2,3\}$, and $(A/B)^{m/7}$ is a rational multiple of $\beta^{\pm1}$ whenever $A/B\in r^k\mathbb Q^{\times7}$ with $km\equiv\pm2\pmod7$. The theorem needs $(\sqrt A-\sqrt B)^2<N_{d,7}/D_7$, so $A/B$ must be a very close seventh-power rescaling of a power of $r$. A [search over convergents](../verification/supplementary/search_677_length_seven_voutier.py) of $r^{-k/7}$ and all denominators below $3000$, for $k=1,2,3$, finds the best exponent $\kappa+1\approx3.74$ at ratio $12$, from $144/2^7=9/8$. Ratio $5$ reaches $4.29$. Twelve ratios have no admissible rescaling in the search. An exponent below $14/5$ would need $|A-B|$ below roughly $0.3A^{0.22}$, a seventh-power approximation of quality about $5.45$.

The holonomy method of Calegari, Dimitrov and Tang gives effective measures for $r$th roots only asymptotically in $r$, with constants left implicit and proofs sketched. For $r=7$ their displayed bounds are near $6$ or $7$, so they do not supply the exponent below $14/5$ either. [Calegari–Dimitrov–Tang, §3.2](https://arxiv.org/abs/2510.04156)

### Line and conic sections supported on the grid

For every ratio, the fourteen entry lines and $Y-X=0$, $X+Y=0$ meet the septic only at grid points. The two lines $X+Y=\pm1$ have the same property at ratios $4/3$, $5/2$ and $6$. This is the complete set of rational lines with that property. The rational conics supported on the grid are products of two such lines, allowing repetitions, and the following nonsingular conics.

| Ratio | Additional conic sections |
| ---: | --- |
| $3/2$ | $X^2-XY+Y^2-7=0$ |
| $2$ | $X^2+XY+Y^2-7=0$ |
| $3$ | $X^2-XY+Y^2-7=0$, $2X^2+XY+Y^2-8=0$ |

The [grid divisor verifier](../verification/supplementary/verify_677_length_seven_grid_divisors.py) tests the lines through any two distinct grid points and the tangent at each grid point. This list suffices because a line supported on only one point has intersection multiplicity seven there. The cusps have degree seven over $\mathbb Q$, so no rational line or conic can meet them. The test uses the total order seven along the local series for $Y$ in the parameter $X-X_0$.

For the conic classification use one of $11,13,17$ at which the septic has good reduction. The 49 grid points remain distinct and smooth. A grid-supported rational conic reduced from a primitive integral equation has all fourteen intersections at the corresponding grid points with the original orders. Each order is at least the original order by reduction of the local series. Bézout bounds their sum by fourteen since the reduced septic is smooth and geometrically irreducible. A degree drop would put a line at infinity in the reduced section, which is impossible with all fourteen intersections already at the grid. The verifier enumerates projective conic coefficients over the finite field and keeps the incidence patterns with total order fourteen. It imposes each pattern on the exact rational Taylor coefficients of $1,X,Y,X^2,XY,Y^2$. Any nonzero conic section realizing a pattern has exactly that zero divisor. Two such sections are proportional because they have the same divisor on the compact curve, so each rational nullspace has dimension at most one. Solving these systems gives the table and the products of lines. The last conic at ratio three is tangent to the septic at six grid points and meets it simply at $(\pm2,0)$.

### Quadratic reciprocity between the 49 shared factors

There is a simultaneous Jacobi-symbol test using the fourteen entries, $d=Y-X$, $S=X+Y$, and the additional lines and nonsingular conics in the classification above. Products of lines already follow from the individual line characters and bilinearity. The [reciprocity verifier](../verification/supplementary/verify_677_length_seven_edge_reciprocity.py) proves that these systems admit a choice of small-prime states and characters at every one of the 22 ratios.

For each form $G$, determine its vanishing order $e_{G,c}$ and first nonzero coefficient $l_{G,c}$ in $X+i$ at the grid point $c=(-i,-j)$. Include $2,3,5,7$ and the prime factors of all these coefficients in a set $\mathcal S$. In particular $\mathcal S$ includes the primes dividing $ab(b-a)(b+a)$, from the derivatives of the entries, the gap and the sum. At a prime outside $\mathcal S$, the local orders at all grid points are preserved since $aF'(-j)$ and the leading coefficients are units. They sum to the full intersection number $7\deg G$, so these reductions are all the intersections. For Bézout here, the reduced septic and $G$ have no common component. At each grid point the local intersection is finite. Any component of the reduced septic meets a row $X=i$ because the row is ample, and the entire row section is on the grid. Hence a common component would give a nonfinite intersection at one of these points. The valuation of $G$ at a prime assigned to cell $c$ is therefore $e_{G,c}$ times the exponent of that prime in the shared factor $W_c$.

Write $G=a_G U_G$ with $a_G$ supported on $\mathcal S$. The square characters of $U_G$ are products of those of the $W_c$ with incidence exponents $e_{G,c}$. For a pair $G,H$ the bits of their Hilbert symbols outside $\mathcal S$ sum to the Jacobi-character bit of $(-1)^{e_{G,c}e_{H,c}}l_{G,c}^{e_{H,c}}l_{H,c}^{e_{G,c}}$ at each $W_c$, summed over $c$. The local unit from the parameter $X+i$ contributes a square and disappears. All the forms are positive at positive disjoint centers. Hilbert reciprocity therefore equates this sum with the sum of the symbols at $\mathcal S$. Both the incidence-character equations and these pairwise equations are linear in the character bits of the cells. For each prime in $\mathcal S$ the verifier constructs an exact local solution near grid roots whose derivative valuations differ by the required product ratio. The two maximum valuations are both $16$. Hensel lifting gives the entry and form unit classes, and the assembled right side lies in the column space for each ratio.

These tests also give compatibility with individual directed Jacobi bits. Let $E=(e_{G,c}\bmod2)$ and let $T_{c,G}$ be the Jacobi-character bit of $l_{G,c}a_G$ at $W_c$. The matrix of directed bits from the other cells in each form must satisfy $B E^{\mathsf T}=T$ after allowing a free diagonal in $B$ for the character of the local parameter after removing its full shared power. If $s_c$ is the character bit of $-1$ at $W_c$, reciprocity requires $B+B^{\mathsf T}=ss^{\mathsf T}+\operatorname{diag}(s)$. The only relation among the incidence rows is the sum of the fourteen entries. The product equation for their leading coefficients and their smooth factors makes the same relation hold for $T$. Thus $T$ prescribes a well-defined action on the span of the incidence rows. The pairwise Hilbert tests are exactly the compatibility of its symmetric part on this span. Indeed $\sum_{p\in\mathcal S}h_p(G,H)$ is $s(U_G)s(U_H)$ plus the Jacobi bits of $a_G$ at $U_H$ and of $a_H$ at $U_G$, by reciprocity on smooth factors. The matrix can now be completed by extending a basis of that span and choosing one entry of every remaining symmetric pair. The surviving systems concern character compatibility. An actual collision would still have to realize the multiplicative factorizations as integers.

### Monomials in the edge-divisible linear forms

A retained weight $W_{ij}$ divides $X+i$ and $Y+j$, hence also $d+(j-i)$ and $S+(i+j)$ with $S=X+Y$. Consider a monomial $M$ of total degree zero in these $40$ linear forms, with $-3\le i,j\le3$ and $-6\le\delta,\sigma\le6$. Along the real branch, $M$ tends to a constant $\kappa=\alpha^{e_B}(\alpha-1)^{e_D}(\alpha+1)^{e_S}$, where $e_B,e_D,e_S$ are the exponent sums on the later entries, the gaps and the sums. If $\log M$ is constant to order $X^{-T}$, then $|M-\kappa|\asymp X^{-T}$ unless the next coefficient vanishes. With uniform weights $X^{1/7}$, cancelling every $W_{ij}$ leaves a reduced denominator of size $X^{h+o(1)}$. Here $14h$ is the sum of $|w_{ij}|$ over the $49$ cells plus $|\delta|$ times the absolute exponent of each gap and sum form. The integer $w_{ij}$ is the net exponent of $W_{ij}$ in $M$. A rational $\kappa$ would force $M=\kappa$ beyond an effective start whenever $h<T$, and the remaining relation could be eliminated against the product equation. If $\kappa$ is irrational, Liouville gives the same conclusion when $7h<T$.

The [monomial search](../verification/supplementary/search_677_length_seven_monomials.py) computes the branch to order $T\le6$ in $\mathbb Q(\alpha)$, takes the integer lattice of exponents meeting the vanishing conditions, and evaluates $h$ on LLL-reduced vectors and their small combinations. Rational $\kappa$ requires $e_D=e_S=0$ and $7\mid e_B$, since the conjugates of $\alpha-1$ and $\alpha+1$ have unequal absolute values. At ratios $5$, $6/5$ and $60$ the smallest heights found are $h=T$ for $T=2,3,4$. The value $h=T$ is attained by functions of one variable, such as $(d-1)(d-5)/(d(d-6))$, so it only matches the Liouville boundary. For irrational $\kappa$ the best quotient $T/h$ found is $14/5$, from $dS/((Y-2)(Y+2))$ at $T=4$. This is the symmetric Pell approximation above in another form. The search is not exhaustive. Within its range, no Runge-type identity in these forms improves on the two-position approximation.

Adding the tangent forms does not change this. Near a prime of $W_{ij}$, the point $(X,Y)$ lies on the branch of the septic through $(-i,-j)$. Taylor expansion at that grid point shows $W_{ij}^2\mid aF'(j)(Y+j)-bF'(i)(X+i)$, since $F$ is odd and $F^{(k)}/k!$ has integer coefficients.

### Functions with poles at grid points

The monomials above are rational functions on the septic $C$, and the barrier is a degree inequality. Let $f\in\mathbb Q(C)$ have poles only at grid points, of total order $N$, and regular values at the cusps. For an integral point $P$, $f(P)$ is $p$-integral at every prime outside a finite set unless $P$ reduces to a pole of $f$ modulo $p$. A pole at $(-i,-j)$ is approached exactly at the primes of $\gcd(X+i,Y+j)$, which agrees with $W_{ij}$ up to a factor bounded in terms of $k$. With edge weights $X^{1/7+o(1)}$ the denominator of $f(P)$ is therefore $X^{N/7+o(1)}$. If $f-f(Q)$ vanishes to order $T$ at the real cusp $Q$, then $|f(P)-f(Q)|\asymp X^{-T}$.

The seven cusps are Galois conjugate, so $f-f(Q)^\sigma$ vanishes to order $T$ at the conjugate cusp $Q^\sigma$. For rational $f(Q)$ this gives $7T\le N$, so Liouville can never force $f(P)=f(Q)$. For irrational $f(Q)$, Riemann–Hurwitz on the genus-fifteen septic gives $7(T-1)\le28+2N$, and the approximation exponent satisfies

$$\frac{7T}{N}\le2+\frac{35}{N}.$$

A cutoff would follow from an effective irrationality measure for $f(Q)$ below $7T/N$. When $f(Q)$ is a rational multiple of $\alpha^k$, the rescaled Voutier bounds above give such measures for some ratios. At ratio $5$ the bound $4.29$ applies to $\alpha$, $\alpha^2$ and $\alpha^3$, so one would need $N\le15$ and $T>0.61N$. Every function with simple poles in a set $R$ of rows has the form $g/\prod_{i\in R}(x+i)$ with $\deg g\le|R|$, by projective normality of the smooth plane septic. The [contact search](../verification/supplementary/search_677_length_seven_contact.py) solves for $g$ modulo $2^{61}-1$ with $f(Q)\in\mathbb Q^\times\alpha^k$ and then maximizes the number of cancelled poles. Through five rows at ratio $5$, three rows at ratio $12$, and rows together with columns through three lines at ratio $5$, the largest value of $7T/N$ is $14/5$. It is attained by $(y^2-4)/(x^2-4)$, its inverse and multiples. The next value is $7/3$ from $y/x$. Ratio $12$ would need $7T/N>3.74$. The pole-cancellation step imposes at most three vanishing conditions, so the search bounds no function rigorously.

### Exact contact bound for seventh-root cusp values

For each of the 22 ratios, every rational function $f$ on the septic with a finite cusp value proportional over $\mathbb Q$ to $\alpha^j$, $1\le j\le6$, satisfies $7T/N\le14/5$. Here $N$ is the degree of $f$ and $T$ is the order of $f-f(Q)$ at the real cusp $Q$. The bound holds for arbitrary poles. The grid-pole function $(y^2-4)/(x^2-4)$ attains equality. The conclusion also holds for rational fractional-linear transforms of the same cusp values, since degree and contact order are unchanged by such a transform.

Suppose $7T/N>14/5$. The involution $\iota$ fixes all seven cusps, so $f-f\circ\iota$ vanishes to order at least $T$ at each of them. Its poles have total degree at most $2N$, which is smaller than $7T$. Thus $f=f\circ\iota$ and descends to a function on $D$. Write $d=N/2$ for its degree on $D$ and $e=T/2$ for its order of contact. Riemann–Hurwitz now gives $7(e-1)\le10+2d$. Since $7e/d>14/5$, this implies $d\le21$.

The trigonal map $t=y/x$ is unramified at the cusps and is the only degree-three map up to a change of target coordinate. Two independent degree-three maps would give a birational model of bidegree $(3,3)$, of arithmetic genus four, while maps factoring through a common degree-three map differ only by a fractional-linear transform. Degree two is ruled out by the same genus argument with bidegree $(2,3)$. A degree-four map together with $t$ would give a smooth model of bidegree $(4,3)$ in $\mathbb P^1\times\mathbb P^1$, because the arithmetic genus is six and the degrees are coprime. With $T_\infty$ the pole divisor of $t$, adjunction on that model gives $K_D-3T_\infty=\mathcal O(-1,1)|_D$. This has no section by the restriction sequence and $H^1(\mathcal O(-5,-2))=0$. On our curve, the three points of $T_\infty$ have $x=0$ and $y\ne0$, and $x^3 dx/F'(y)$ is a regular differential vanishing to order three at each. This supplies a section and rules out degree four.

It remains to test $5\le d\le21$ and the integer contact orders satisfying the two displayed inequalities. Normalize the cusp value to $\alpha^j$ by scaling $f$. If $A$ is its pole divisor and $k=\lceil(d+6)/7\rceil$, the space $L(kH-A)$ has dimension at least $7k-d-5$ by Riemann–Roch. Each $h$ in it gives a pair $(g,h)=(fh,h)$ in $L(kH)^2$ satisfying

$$s^k(g-\alpha^j h)\equiv0\pmod{s^e},\qquad s=1/x^2,$$

where $\alpha$ is the value of $t$ at $s=0$. The map from $h$ to the pair is injective. Use the basis $x^{2m-r}y^r$ for $0\le m\le k$ and $0\le r\le\min(2m,6)$. After multiplication by $s^k$, a basis term has series $s^{k-m}t(s)^r$. The branch $t(s)$ is obtained by solving the cubic-model equation in $s$ successively in $\mathbb Q[\alpha]/(\alpha^7-b/a)$, with derivative $7\alpha^6$ a unit at $s=0$. The coefficients are integral at $101$. Taking the seven coordinates of each of the first $e$ series coefficients gives a rational linear system whose rank is at least its rank modulo $101$.

The [interpolation verifier](../verification/length_seven_curves/verify_677_length_seven_cusp_contact.py) checks all 15 degree and order pairs, all six powers, and all 22 ratios. In each of the 1,980 tests the dimension upper bound is smaller than $7k-d-5$. For example, at degree six and contact four the interpolation space already has dimension zero modulo $101$, whereas a map of that degree would require three independent pairs. The upper bound $14/5$ follows. The Pell quotient has four common grid zeros in its numerator and denominator on the septic, leaving degree ten, and its expansion at the cusp has order four by the nonzero $z^{-2}$ term of $W(z)$. This verifies attainment.

### The sharp contact bound for arbitrary cusp values

The same bound $7T/N\le14/5$ holds for every nonconstant rational function on the septic, without a condition on its cusp value. An infinite value may be made finite by inversion. Rational finite values satisfy $7T\le N$ because the same value occurs at all seven conjugate cusps. For nonrational values, the involution and degree arguments above apply verbatim and leave the same fifteen pairs $(d,e)$ on the quotient. In each pair, $d/e<5/2$.

**Reduction of the cusp values.** Use a good prime $p\in\{11,17\}$. The cusp algebra has factor degrees $1,3,3$ at $11$ and $1,6$ at $17$. A nonrational cusp value generates the degree-seven slope field, so at a nonrational factor it generates the full local field as well. Scale and translate by rationals so that at one such factor the residue is nonrational over $\mathbb F_p$. In an integral basis of the unramified local ring containing $1$, subtract its scalar coordinate to the needed $p$-adic precision and divide by the common power of $p$ in its other coordinates. At that entire Frobenius orbit the values now reduce outside $\mathbb P^1(\mathbb F_p)$.

Extend the degree-$d$ pole line bundle to the smooth proper model over $\mathbb Z_p$ and scale the sections defining the map together so that they do not both reduce to zero. For a cusp value $[a_i:b_i]$ written with integral homogeneous coordinates, the section $b_i g-a_i h$ vanishes to order at least $e$ at that cusp, and the vanishing persists on reduction. If the reduced sections were proportional, their common ratio would belong to $\mathbb P^1(\mathbb F_p)$. Each cusp in the chosen nonrational orbit would then impose at least $e$ zeros on the same nonzero reduced section, totaling at least $3e>d$. Thus the reduced ratio is nonconstant and has degree at most $d$. Now every reduced projective value occurs at most twice among the geometric cusps, by applying the same zero bound to the section for that value. Send the value at the unique rational cusp to infinity using a rational fractional-linear transformation invertible modulo $p$. Every remaining factor has at least three cusps, so its value is finite. An element of residue degree $j$ on a factor of degree $k$ occurs $k/j$ times, whence $2j\ge k$. Using the affine transformations that preserve infinity, normalize the first nonconstant coefficient of one nonrational factor value to one and its constant coefficient to zero.

**Exhaustive interpolation.** Over $\mathbb F_p$, signs and inversion of the ratio correspond to sign changes or interchanging the two center coordinates. The two primes therefore give four models, with $(p,b/a)=(11,2),(11,3),(17,2),(17,5)$. The [verifier](../verification/length_seven_curves/verify_677_length_seven_arbitrary_contact.py) enumerates the normalized residue values on the nonrational factors. For each value it uses the earlier pairs $(g,h)$ in $L(kH)^2$, requiring $h$ to vanish to order $e$ at the rational cusp and $g-\beta h$ to vanish to that order on the other factors. Reduction of the saturated lattice of generic interpolation pairs has dimension at least $7k-d-5$, and every nonzero pair in that reduction represents the same nonconstant reduced map. It suffices to keep the largest degree for each common $(k,e)$, since it gives the smallest dimension threshold. The verifier tests six systems for each of $209{,}160$ normalized value tuples.

Only four systems reach their threshold, at degrees eight and twelve on each of the two models over $\mathbb F_{11}$. In each, the nullity equals the threshold, so every reduced interpolation pair would represent the hypothesized reduced map. On the septic take the resultant in $y$ of the curve equation with the numerator of one pair, and likewise with its denominator. The degree of the first resultant after removing its gcd with the second is a lower bound on the degree of the map on the septic. Indeed, the resultants count the finite zeros of the sections in each fiber of $x$, and a common divisor accounts for at least all cancellation there. The bounds are $28$ at ratio $2$ and $26$ at ratio $3$, greater than the permitted septic degrees $16$ and $24$. This excludes the four systems and proves the bound. The same Pell quotient attains it for every ratio.

## Bounds on the number of low-degree entries

Any counterexample at length $5\le k\le12$ would need the following numbers of distinct prime bases in its common LCM, even after discarding small maximal prime powers. Here the degree of an entry counts how many distinct entries in the opposite block are linked to it by retained powers.

| Block length | Discard maximal powers at most | Minimum distinct primes retained |
| ---: | ---: | ---: |
| 5 | 150 | 16 |
| 6 | 120 | 20 |
| 7 | 100 | 25 |
| 8 | 78 | 30 |
| 9 | 66 | 35 |
| 10 | 52 | 40 |
| 11 | 42 | 45 |
| 12 | 31 | 50 |

On either side there can be at most one entry of degree at most two, three of degree at most three, and six of degree at most four. Together with the minimum degree two proved below, these caps give the table by summing the degrees on one side and filling lower degrees first. For instance at length twelve the minimum is $2+2\cdot3+3\cdot4+6\cdot5=50$. The exact constants are reproduced by `python supplementary/verify_677_degree_bounds.py`. The finite start check uses [the centered search](../verification/search_677_centered.py) with `--max-start` equal to the decimal integer $10^{700}$.

### Canceling the growing terms in the entry quotients

Fix one side, whose start is $b_0=n$ or $m$, and write $Z=2b_0+k+1$ and $e_i=2i-k-1$. Suppose that $v=1+\binom h2$ distinct positions on this side have degree at most $h$, where $2\le h<k$. If position $i$ has degree $h_i$, give its numerator degree $h$ by setting

$$A_i(d)=d^{h-h_i}\prod_{\delta\text{ on an edge at }i}(d+\delta)
=\sum_{\ell=0}^{h} a_{i,\ell}d^{h-\ell}.$$

Each edge weight divides its factor $d+\delta$. If $x_i$ is the residual factor of entry $b_0+i$ after removing the retained edge weights, then $A_i(d)/(b_0+i)$ is a rational with denominator dividing $x_i$. As in the graph proof below, the product of all residual factors on one side is at most $B=D_{\max}\operatorname{lcm}(1,\ldots,C)$ for cutoff $C$.

There are $\binom h2$ constraints

$$\sum_i \lambda_i a_{i,\ell}(-e_i)^q=0
\qquad (\ell,q\ge0,\ \ell+q\le h-2).$$

They admit a nonzero integer vector $(\lambda_i)$. Take a maximal independent set of rows and use alternating minors on a set of columns of size one more than the rank. Expansion of those minors, using $|a_{i,\ell}(-e_i)^q|\le\binom h\ell(k-1)^{\ell+q}$, bounds $\sum_i |\lambda_i|$ by

$$S=v\left(\binom h2\right)!\prod_{\ell+q\le h-2}\binom h\ell(k-1)^{\ell+q}.$$

The rational $R=\sum_i \lambda_i A_i(d)/(b_0+i)$ has denominator at most $B$. Since $b_0+i=(Z+e_i)/2$, expand $(Z+e_i)^{-1}$ as a geometric series in $-e_i/Z$. With $u=d/Z$, all terms of degree $d^{h-1-\ell-q}$ for $\ell+q\le h-2$ cancel identically, before approximating $u$. The constant term in this expansion is

$$F(u)=2\sum_{\ell+q=h-1}\left(\sum_i\lambda_i a_{i,\ell}(-e_i)^q\right)u^{q+1}.$$

For the earlier side set $u_0=(\alpha-1)/2$, and for the later side set $u_0=(1-\alpha^{-1})/2$, where $\alpha=(b/a)^{1/k}$. The centered identity gives $|u-u_0|<1100/d^2$ at the tested lengths. In fact $\alpha X-Y$ is at most $\alpha H/X$, with $H=\sum_{e_i>0}e_i^2\le726$ and $d<X<Y$ for $\alpha<3$. The differences $u_0-u$ on the earlier and later sides are $(\alpha X-Y)/(2X)$ and $(\alpha X-Y)/(2\alpha Y)$, respectively.

All conjugates of $u_0$ have absolute value at most two. Thus $|F(u_0)|$, and the absolute value at every conjugate, are at most $L=2S(k-1)^{h-1}3^h$. The tail with $\ell+q\ge h$ is bounded by $2^{h+2}S(k-1)^h/d$ for $d\ge2k$, by summing the geometric series starting at $q=h-\ell$ for each $\ell$ and using $|u|<1$. On $|u|\le1$, the derivative of $F$ is bounded by $hL$. Thus for $d\ge1100h$,

$$|R-F(u_0)|\le G/d,\qquad G=2^{h+2}S(k-1)^h+L.$$

### Forcing equality and eliminating the gap variable

Write $R=p/q$ in reduced form. Take $a_0=a$ on the earlier side, and $a_0=b$ on the later side. Then $2a_0 u_0$ is an algebraic integer, since $a\alpha$ and $b/\alpha$ have integral $k$th powers. Hence $q(2a_0)^h(R-F(u_0))$ is an algebraic integer in a field of degree at most $k$. For $d>G$, the other conjugate differences are bounded by $3L$. A nonzero norm gives

$$|R-F(u_0)|\ge [B(2b)^h]^{-k}(3L)^{1-k}.$$

Beyond $G[B(2b)^h]^k(3L)^{k-1}$ this forces exact equality, including when $F(u_0)$ is rational. In the equality case $|p|\le BL$, $q\le B$, and clearing the entry denominators gives the polynomial relation

$$q\sum_i\lambda_i A_i(d)\prod_{j\ne i}(b_0+j)
-p\prod_i(b_0+i)=0.$$

It is nonzero as a polynomial in $(b_0,d)$, since substituting $b_0=-i$ leaves a nonzero polynomial whenever $\lambda_i\ne0$. Its degree in $d$ is at most $h$. The full product equation, after the invertible change to $(b_0,d)$, is absolutely irreducible by Rakaczki's Theorem 4 and has degree $k$ in $d$. Thus the two polynomials are coprime and their resultant eliminating $d$ is nonzero. [Rakaczki, Acta Arithmetica 110 (2003), Theorem 4](https://www.impan.pl/shop/en/publication/transaction/download/product/83210)

The sums of absolute coefficients of the full and partial polynomials are at most

$$U=2b(k+2)^k,\qquad V=B\big[S k^h(k+1)^{v-1}+L(k+1)^v\big].$$

The Sylvester determinant then has coefficient sum at most $(k+h)!U^h V^k$. Its integer roots satisfy $|b_0|\le1+(k+h)!U^h V^k$ by the Cauchy bound. The verifier checks both this bound and the start implied by the gap threshold using $n+1<\theta d$ and $\theta<kb/(b-a)$. All the exclusions for $h=2,3,4$ at lengths five through twelve fit inside the earlier-start check through $10^{700}$.

### Consequence for general lengths

For every fixed $k\ge5$ and cutoff $C$, the same argument is effective beyond a computable earlier start for all $2\le h<k$. One can use $1<\alpha<k$, $|u|$ and all conjugates of $u_0$ bounded by $k$, and $|u-u_0|\le k^6/d^2$ in the expansion. For example, with $L=2S(k-1)^{h-1}(k+1)^h$, the tail is bounded by $2^{h+2}S(k-1)^h k^{h+1}/d$ for $d\ge2k(k-1)$. For $d\ge h k^6$ the difference between the two constant terms again contributes at most $L/d$. The norm and elimination then apply with these modified constants. If $\binom h2\ge k$, the degree cap already holds by counting vertices. Run `python supplementary/verify_677_degree_bounds.py --bound K C` to obtain a common threshold for all degree caps, including the earlier graph bound which gives minimum degree two.

For such starts, at most $\binom h2$ entries on one side have degree at most $h$, also using the minimum degree two below for $h=0,1$. Summing the counts of entries with degree greater than $h$ for $0\le h<H$ gives at least $Hk-\binom H3$ edges, for $H=\lfloor\sqrt{2k}\rfloor$. Thus the number of distinct retained prime bases is at least $\bigl(2\sqrt2/3-o(1)\bigr)k^{3/2}$ along any sequence of hypothetical collisions with $k\to\infty$ whose starts exceed these computable bounds.

## Every entry needs two distinct prime-power links

For lengths $5\le k\le12$, any collision would have a common LCM with **at least $2k$ distinct prime bases**. This bound holds even after discarding full prime powers at most the following cutoffs:

| Block length | Discard prime powers at most | Minimum distinct primes retained |
| ---: | ---: | ---: |
| 5 | 150 | 10 |
| 6 | 120 | 12 |
| 7 | 100 | 14 |
| 8 | 78 | 16 |
| 9 | 66 | 18 |
| 10 | 52 | 20 |
| 11 | 42 | 22 |
| 12 | 31 | 24 |

More precisely, assign each retained full prime power to a pair of entries that it divides, one in each block. For every such assignment, the bipartite graph on the $2k$ entries is connected and has no bridge, meaning that deleting a single edge keeps the graph connected. In particular, every entry has at least two distinct neighbors. The edge construction uses the transport matrix of Danesh and Bianchetti. The calculations below are reproduced by `python supplementary/verify_677_owner_graph.py` and use the earlier-start certificate through $10^{370}$. [Transport matrix and residual budget, Proposition 4](https://ijmttjournal.org/archive/IJMTT-V72I9P101)

### Product ratios across a cut

For cutoff $C$, take the weight $W_{ij}$ of an edge to be the product of all retained maximal prime powers assigned to that pair. Then $W_{ij}\mid d+j-i$ and the nonunit weights are pairwise coprime. Factoring them out of each entry leaves integer residuals whose product on either side is its defect times the product of the discarded prime powers. The latter divides $\operatorname{lcm}(1,\ldots,C)$.

Consider a nonempty proper set of vertices, with earlier positions $I$ and later positions $J$, and at most one crossing edge. If it has one, take the side of the cut containing that edge's earlier endpoint, and write $W$ for the weight of the edge and $\delta$ for its shift. If there is no crossing edge, use $W=1$ and $\delta=0$. Canceling the internal edge factors gives

$$R=\frac{\prod_{j\in J}(m+j)}{\prod_{i\in I}(n+i)}=\frac{y}{xW},$$

where $x,y$ are products of the selected residuals. Write $D_{\max}=\max_n D_k(n)$ and $B=D_{\max}\operatorname{lcm}(1,\ldots,C)$, so $1\le x,y\le B$. Also $D_{\max}\le(k-1)!$. For each prime, after removing a term of maximal valuation at position $i$, the remaining valuations sum to at most the valuation of $(i-1)!(k-i)!$, by taking differences from that position.

Put $r=|I|$, $s=|J|$, $X=2n+k+1$, $Y=2m+k+1$, $t=1/X$, $w=Y/X$, $\alpha=(b/a)^{1/k}$, and $e_i=2i-k-1$. The period tables verify $1<\alpha<3$ and the irrationality of both $\alpha$ and $\alpha^2$. Set $U_I=\prod_{i\in I}(1+e_i t)$ and $V_J=\prod_{j\in J}(w+e_jt)$. Then $R=(X/2)^{s-r} V_J/U_I$.

The centered bound gives $0<\alpha-w<2200t^2$ because $H=\sum_{e_i>0}e_i^2\le726$. For $X>10^4$, telescoping the factors gives $|U_I-1|<3\cdot10^5t$ and $|V_J-\alpha^s|<10^9t$. Also $1/2<U_I<2$, with each factor in $V_J$ between $1/2$ and $4$. In particular,

$$10^{-5}< V_J/U_I<10^8,\qquad |V_J/U_I-\alpha^s|<10^{12}t.$$

For $r<s$ this gives $R>B$ at $X/2>10^{370}$, contrary to $R=y/(xW)$. For $r\ge s+2$, it gives $R<10^8/(X/2)^2$, whereas $W\le d+k-1<3X/2$ gives $R>1/(3B(X/2))$. Both comparisons use $3\cdot10^8 B\le10^{370}$.

If $r=s+1$, then $z=(d+\delta)/W$ is an integer. With $\lambda=x/y$ it satisfies

$$z=\lambda(w-1+2\delta t)V_J/U_I,
\qquad |z/\lambda-(\alpha-1)\alpha^s|<10^{13}t.$$

Take the resultant of $a v^k-b$ and $yZ-x(v-1)v^s$ with respect to $v$. It has leading coefficient $a^{s+1}y^k$ in $Z$ and roots $\lambda(\alpha\xi-1)(\alpha\xi)^s$ for $\xi^k=1$. Each root is irrational by the two-circle argument below: if $v^k$ and $(v-1)v^s$ are rational, conjugates of $v$ have fixed distances from $0$ and $1$, and a nonreal conjugate pair would force $\alpha^2$ to be rational. Therefore the resultant at the integer $z$ has absolute value at least one. Its factor at the real root has size less than $\lambda 10^{13}t$ and every other factor has size less than $\lambda 10^7$, since $s\le11$. This gives an upper bound $a^{s+1}x^k10^{13+7(k-1)}/X$, less than one for the certified $C$.

### Equal-size cuts require matching first and second moments

The remaining sizes satisfy $r=s\in\{1,\ldots,k-1\}$. Disjointness gives $R>1$, so $xW<y\le B$. Write $R=p/q$ in reduced form with $q\le B$. From $|R-\alpha^r|<10^{12}/X$, the mean-value theorem gives

$$|a^r R^k-b^r|
< a^r k(3^{k-1}+1)^{k-1}10^{12}/X.$$

Any nonzero value has absolute value at least $B^{-k}$. The cutoff ensures that the displayed upper bound is smaller, so $R=\alpha^r$. In particular, $\alpha^r$ is rational.

Let $T_I=\sum_{i\in I}e_i$ and $S_I=\sum_{i<i'\in I}e_ie_{i'}$, with $T_J,S_J$ defined in the same way. The centered product identity gives

$$\big|w-\alpha+c t^2\big|<10^{22}t^4,
\qquad c=\frac Hk(\alpha-\alpha^{-1}).$$

Indeed, if $F(t)=\prod_{e_i>0}(1-e_i^2t^2)$, the identity is $w^kF(t/w)=\alpha^k F(t)$. The terms of $F$ after $1-Ht^2$ are bounded in absolute value by $10^{13}t^4$ using $(1+121)^6<10^{13}$. Expanding $w^k$ and $w^{k-2}$ at $\alpha$ with $|w-\alpha|<2200t^2$ bounds the total error in
$k\alpha^{k-1}(w-\alpha)=H(\alpha^{k-2}-\alpha^k)t^2+\text{error}$ by $10^{22}t^4$. Division by $k\alpha^{k-1}>1$ gives the estimate.

Thus $V_J-\alpha^r U_I=0$ gives

$$0=\alpha^{r-1}(T_J-\alpha T_I)t
+\alpha^{r-2}(S_J-\alpha^2 S_I-r\alpha c)t^2
+\varepsilon,\qquad |\varepsilon|<10^{40}t^3.$$

For the error bound, expand each factor of $V_J$ as $\alpha+e_j t+(w-\alpha)$. Its perturbation is at most $12t$ for $t<10^{-4}$. The linear terms use the estimate for $w-\alpha$, the error in each quadratic product after removing $e_i e_jt^2$ is at most $5\cdot10^4t^3$, and the higher products together are bounded by $15^{12}t^3$. The same bound on the higher products covers $\alpha^r U_I$ after including a factor $3^r$, with ample room below the stated $10^{40}$ coefficient.

If $T_J-\alpha T_I\ne0$, the integer $aT_J^k-bT_I^k$ is nonzero. Bounding its other $k-1$ factors by $528$ gives $|T_J-\alpha T_I|>10^{-40}$, since $a\le(k-1)!<10^8$. This contradicts the expansion for $X>10^{370}$, as the second coefficient has absolute value below $10^{20}$. Thus $T_I=T_J=0$ by irrationality. The remaining coefficient, after removing the factor $\alpha^{r-2}/k$, equals

$$ (k S_J+rH)-\alpha^2(k S_I+rH). $$

The two integers in parentheses have absolute value below $10^6$. Factoring $a^2 U^k-b^2 V^k$ for those integers $U,V$ bounds any nonzero coefficient before removal by more than $10^{-96}$, because all other factors have size below $10^7$. The remainder forces the coefficient to vanish. Irrationality of $\alpha^2$ then gives $k S_I=k S_J=-rH$.

The two subsets must therefore have offset sum zero and mean squared offset $2H/k$, the mean for the full block. For all 392 ratios the verifier checks the possible proper sizes $r$ using prime exponents of $b/a$. Only sizes three and six at length nine and size five at length ten can have rational $\alpha^r$. Enumerating those subsets finds none with the required moments. This rules out every nonempty proper cut with at most one edge. The graph is connected and has no bridge, so every vertex has degree at least two and there are at least $2k$ edges. Each edge contains a different retained prime base.

### The remaining weight across a cut grows with the start

The same argument gives a quantitative restriction on the full graph before discarding any prime powers. For any nonempty proper cut, remove its largest crossing weight $W$ and let $S$ be the product of the other crossing weights. In the ratio across the cut, absorb those other weights into $x$ or $y$ according to their orientation. This leaves $R=y/(xW)$ with $x,y\le D_{\max}S$.

Let $a_{\max}$ be the largest reduced coefficient $a$ at length $k$. The verifier's coefficient is

$$A_k=\max\left\{6\cdot10^8,\,
a_{\max}^{k-1} k(3^{k-1}+1)^{k-1}10^{12},\,
a_{\max}^{k}10^{13+7(k-1)}\right\}.$$

If $A_k(D_{\max}S)^k<X$, all the cut contradictions above still apply. Thus $S\ge D_{\max}^{-1}(X/A_k)^{1/k}$ for every proper cut of a hypothetical collision. In particular, for each entry the product of the weights linking it to the opposite block must satisfy this lower bound even after removing its largest such weight.

### Effective extension to any fixed length

For every $k\ge5$ and fixed cutoff $C$, the graph obtained by discarding full prime powers at most $C$ is connected and has no bridge for any collision with sufficiently large earlier start. There is an explicit bound independent of the two defects and of the cut. Put

$$B=(k-1)!\operatorname{lcm}(1,\ldots,C),\qquad M=(4k)^{2k},\qquad D=4kM,$$

using the empty LCM $1$ if $C=0$. It suffices that the earlier start $n$ exceed the maximum of

$$
2k^4,\quad 2^{k+2}B,\quad 4Bk(k+1)^k,\quad
D(4k^k)^{k-1}B^{2k},\quad
B^{2k} k(k^{k-1}+1)^{k-1}M,\quad
1+(2k)!\bigl[2B(k+1)^k\bigr]^{2k}.
$$

For any $k\ge5$, the defect valuations give $1<\alpha<k$ and irrationality of $\alpha^2$. Indeed, the absolute value of a nonzero prime exponent in $b/a$ is at most $\lfloor\log_2(k-1)\rfloor<k/2$. The centered bound now gives $|\alpha-w|<k^4/X^2$. With $X>2k^4$, the same telescoping estimate gives $2^{-k-1}<V_J/U_I<2(k+1)^k$ and $|V_J/U_I-\alpha^s|<M/X$. The latter follows from $|U_I-1|\le k^2 2^k/X$, $U_I>1/2$, and $|V_J-\alpha^s|\le 2k^2(k+1)^{k-1}/X$. The second and third bounds in the maximum then handle $r<s$ and $r\ge s+2$, using $W<kX/2$. For $r=s+1$, $|z/\lambda-(\alpha-1)\alpha^s|<D/X$ and each other factor of the resultant is bounded by $\lambda 4k^k$ once $X>D$. This gives the fourth bound. For $r=s$, the mean-value argument gives $R=\alpha^r$ under the fifth bound, as $a^r q^k\le B^{2k}$ for the reduced denominator $q$.

It remains to handle a proper equal-size cut with $R=p/q=\alpha^r$ rational. With $P_I(n)=\prod_{i\in I}(n+i)$, the cut and the full collision satisfy

$$qP_J(m)-pP_I(n)=0,\qquad aP_k(m)-bP_k(n)=0.$$

The full polynomial is irreducible over $\mathbb C$ by Rakaczki's Theorem 4, applied after shifting the variables to falling factorials. The degrees are equal, $k\ge5$, the product ratio is positive and different from one, and the additive constant is zero. The cut polynomial has total degree $r<k$ and is nonzero. Thus the two polynomials have no common factor, and their resultant eliminating $m$ is a nonzero integer polynomial in $n$. [Rakaczki, Acta Arithmetica 110 (2003), Theorem 4](https://www.impan.pl/shop/en/publication/transaction/download/product/83210)

Both $p,q$ are at most $B$, since $R>1$ and $R=y/(xW)$. Every entry of the Sylvester matrix, viewed as a polynomial in $n$, has coefficient sum in absolute value at most $2B(k+1)^k$. The determinant has size $k+r<2k$, so its coefficient sum is at most $(2k)![2B(k+1)^k]^{2k}$. An integer polynomial with this bound has every root of absolute value at most one plus that bound, by the Cauchy root bound. This bounds a common solution's $n$. Above the threshold every proper cut has at least two edges, and the common LCM contains at least $2k$ distinct primes whose maximal powers exceed $C$. Run `python supplementary/verify_677_owner_graph.py --bound K C` to calculate the stated threshold.

### Weight outside the principal shifts of an unbalanced cut

Fix $k\ge5$ and a cutoff $C\ge0$. Suppose a cut selects $r$ earlier entries and $s$ later entries, with $h=r-s>0$. Call an edge outgoing if it joins a selected earlier entry to an unselected later entry, and incoming for the reverse membership pattern. Choose any set of $h$ shifts, allowing unused shifts. If $L$ is the product of all retained outgoing weights on the other shifts, then every disjoint collision with sufficiently large $n$ satisfies

$$L\ge c_{k,C}(n+1)^{1/k}$$

for an effective $c_{k,C}>0$. For $s>r$ the analogous bound holds for the incoming weights outside any $s-r$ shifts. In particular the direction out of the more numerous selected side needs at least $|r-s|+1$ occupied shifts for sufficiently large $n$.

Write $Q$ for the product of incoming weights, $W$ for the outgoing product on the chosen shifts, and $D$ for the product of $d+\delta$ over those shifts. On each shift the retained weights are pairwise coprime and divide $d+\delta$, hence $W\mid D$. With the same residual products $x,y\le B$ as above, the ratio $R$ of the selected later product to the selected earlier product is $yQ/(xWL)$. Consequently $DR=yZ/(xL)$ with $Z=(D/W)Q\in\mathbb Z$. The exact centered product equation gives $Y/X=\alpha+O_k(X^{-2})$, with $\alpha=(b/a)^{1/k}$ and $X=2n+k+1$. Thus $R=(X/2)^{-h}(\alpha^s+O_k(X^{-1}))$ and $d+\delta=(X/2)(\alpha-1+O_k(X^{-1}))$. It follows that

$$\left|\frac{yZ}{xL}-(\alpha-1)^h\alpha^s\right|\ll_k X^{-1}.$$

The limiting value is irrational. All algebraic conjugates of $\alpha$ have absolute value $\alpha$, and every conjugate other than the positive real $\alpha$ has strictly greater distance from 1. Since $h>0$ and $\alpha$ is irrational, $(\alpha-1)^h\alpha^e$ is irrational for every integer $e$. Its degree is at most $k$. For a rational approximation of denominator $q\le BL$ in a fixed neighborhood, integer evaluation of its minimal polynomial followed by the mean-value theorem gives an error of at least $c/q^k$ for an effective $c>0$. Together the two estimates give the claimed bound. When $s>r$, use $D/R$ and the limit $(\alpha-1)^{s-r}\alpha^{-s}$ with the incoming weights. The constants can be computed using the finite lists of ratios, cuts, and shifts at each $k$.

The divisibility by $d+\delta$ comes from the published transport construction. Selecting the entire earlier block and no later entries gives the $k+1$ shift conclusion in this fixed-length, large-start regime. The proper-cut bound controls the weight off a chosen set of shifts and uses the exact product ratio of the two starts. For comparison, at $k=5$ take $n\equiv10$ and $m\equiv11\pmod{12}$, which give defects 6 and 24. For any $A$ coprime to 12, the fixed-modulus construction can impose $n+1\equiv m+1\equiv0\pmod A$ and route all prescribed powers at the single pair $(1,1)$. Within its residue class $m$ can grow with $n$ fixed, so these CRT witnesses need only satisfy $P_5(m)\equiv4P_5(n)\pmod A$. [Danesh–Bianchetti, Propositions 4 and 24](https://ijmttjournal.org/archive/IJMTT-V72I9P101)

## A common LCM needs at least k + 3 distinct primes

For $5\le k\le12$, a collision would need at least $k+1$ distinct shifts between the positions that carry each maximal prime power of the common LCM. At least three distinct prime bases are forced to use shift zero. Consequently the common LCM would need at least $k+3$ distinct prime factors. These exclusions apply at every starting position.

Run `python supplementary/verify_677_transport.py` to reproduce the constants. The computation uses the extended [centered search](../verification/search_677_centered.py) with `--max-start` set to the decimal integer $10^{370}$. The transport factorization is due to Danesh and Bianchetti. [Proposition 3 and Proposition 24](https://ijmttjournal.org/archive/IJMTT-V72I9P101)

### An integer quotient limits coverage by k shifts

Let $L$ be the common LCM. Assign the full prime power $p^{v_p(L)}$ to a shift $\delta=j-i$, where $n+i$ and $m+j$ are multiples of that prime power. The product $Q_\delta$ of the powers assigned to one shift divides $d+\delta$, where $d=m-n$. The $Q_\delta$ are pairwise coprime and have product $L$. Thus a set of at most $k$ occupied shifts would imply $L\mid\prod_{\delta\in S}(d+\delta)$ for some set $S$ of exactly $k$ shifts, padding with unused shifts as needed.

More generally, suppose $L\mid s\prod_{\delta\in S}(d+\delta)$ for a positive integer $s$. Write $E=D_k(n)$ and let $b/a=D_k(m)/E$ be reduced. Put $\alpha=(b/a)^{1/k}$, $u=\alpha-1$, and $\beta=E u^k$. The quotient divided by $s$ is a positive rational $x$ of denominator dividing $s$, and

$$x=\beta\prod_{i=1}^k\frac{d+\delta_i}{u(n+i)}.$$

Choose an integer $U\ge\max(1,u)$ and put $H=U(k-1)$. The fixed-gap bound gives $|u(n+i)-d|<H$, and $|\delta_i|\le H$. When $d\ge8kH$, each factor differs from $1$ by at most $3H/d$. The product differs from $1$ by at most $(1-3kH/d)^{-1}-1<5kH/d$, using $\binom{k}{j}\le k^j$. Hence $|x-\beta|<5kH E U^k/d$ and $0<x<2 E U^k$.

The resultant of $a z^k-b$ and $X-E(z-1)^k$ is an integer polynomial $J(X)$ with leading coefficient $a^k$ and roots $E(\alpha\xi-1)^k$ for $\xi^k=1$. All these roots are irrational. In fact, if $w^k=b/a$ and $(w-1)^k$ are both rational, the conjugates of $w$ lie at the intersection of two circles centered at $0$ and $1$. A real $w$ makes this intersection a single point and forces $w$ to be rational. A nonreal $w$ would have degree two and rational norm $w\bar w=\alpha^2$. But $\alpha^2$ is irrational because every nonzero prime exponent of $b/a$ has absolute value at most $\lfloor\log_2(k-1)\rfloor<k/2$ for $k\ge5$.

Thus $|J(x)|\ge s^{-k}$. The factor for the real root $\beta$ is bounded by $5kH E U^k/d$, and each other factor by $E(2U^k+(U+2)^k)$. Their product gives the bound

$$d<5kH(aE)^k U^k\bigl(2U^k+(U+2)^k\bigr)^{k-1}s^k.$$

Accounting also for $d<8kH$ and using $n+1<\theta d$ gives the bounds checked by the verifier. In particular $s=1$ is excluded for every tested length. The largest powers of ten certified for $s$ at lengths $5,6,\ldots,12$ are $10^{70},10^{56},10^{46},10^{38},10^{32},10^{26},10^{21},10^{17}$. If a collision uses precisely $k+1$ shifts, each packet must exceed the corresponding cutoff, since omitting any one packet would give a cover by $k$ shifts with $s$ equal to that packet.

### Three prime bases must use shift zero

Let $g=D_k(n)/a$, $d_0=d/\gcd(d,b-a)$, and $T=\operatorname{lcm}(1,\ldots,k-1)$. The product difference equals $(b-a)gL$ and is divisible by $d$. Thus $d_0\mid gL$. If a maximal prime power in $d_0/\gcd(d_0,g)$ is at least $k$, its prime divides $L$ and any choice of owners of the corresponding full power in $L$ has $i=j$. Indeed, $i-j$ is divisible by the power in the quotient and has absolute value at most $k-1$.

If this forces at most two prime bases onto shift zero, remove their full powers from $d_0$. The remaining factor $s_0$ divides $gT$, since for every prime left over the exponent in $d_0/\gcd(d_0,g)$ is at most its exponent in $T$. The two-term bound below, in its form for $s_0$, then puts $n$ inside the checked range for every possible pair of defects. The verifier checks this implication for all eight lengths. Thus shift zero carries at least three distinct primes, and the other $k$ or more shifts contribute at least one apiece.

### A transport bound for length nine and ratio eight

The [perfect-power argument](#product-ratios-that-are-perfect-powers) excludes this ratio. The earlier transport calculation below gives a separate restriction that can be used when seeking analogous norm bounds for other ratios. Suppose $k=9$ and $b/a=8$. The defect-period calculation gives $E\in\{144,720,1008,5040\}$. The preceding bound already forces at least ten shifts. If precisely ten are used, let $S$ be their set and put

$$Q=\frac{\prod_{\delta\in S}(d+\delta)}L\in\mathbb Z,\qquad
\sigma=\sum_{\delta\in S}\delta,\qquad
\tau=\sum_{\delta<\delta'\in S}\delta\delta'.$$

Write $\alpha=\sqrt[3]{2}$, $\theta=(\alpha-1)^{-1}$, $N=n+5$, $\beta=E(\alpha-1)^9$, $\eta=\tfrac{10}3(\alpha-\alpha^{-1})$, and $J=30(\alpha-1)^2/\alpha$. For $d\ge10^{20}$, the following estimates hold:

$$|N-\theta d-\eta/d|<10^{18}/d^3,\qquad
|Q-\beta(d+\sigma)-\beta(\tau-J)/d|<10^{35}/d^2.$$

To obtain the estimates, set $y=N/d$, $t=1/d$, and

$$P(z,t)=z^9-30z^7t^2+273z^5t^4-820z^3t^6+576zt^8.$$

Then $P(y+1,t)-8P(y,t)=0$. The centered bound with $X=2N$ and $H=120$ gives $0<y-\theta<80t^2$, using $3<\theta<4$ and $\alpha<2$. On $[3,6]$, the second derivative of the constant coefficient in $t$, the first derivative of the $t^2$ coefficient, and each higher coefficient of $P(y+1,t)-8P(y,t)$ have absolute value below $10^{14}$. At $y=\theta$ the constant coefficient vanishes, its derivative has absolute value above one, and the negative ratio of the $t^2$ coefficient to that derivative is $\eta$. Taylor's theorem gives $|y-\theta-\eta t^2|<10^{18}t^4$.

Substitution in $P(y,t)/\theta^9$ gives $1+Jt^2$ with error below $10^{27}t^4$. Indeed the linear term from $y^9$ is $9\eta t^2/\theta$, the term from $-30y^7t^2$ is $-30t^2/\theta^2$, and $9\theta^8\cdot10^{18}+36\cdot6^7\cdot80^2$ bounds the error coefficient from $y^9$ before dividing by $\theta^9$. The errors from the other terms together contribute less than $10^{14}t^4$. Inverting gives $1-Jt^2$ with error below $10^{28}t^4$, by $|J|<30$ and $(1+v)^{-1}=1-v+v^2/(1+v)$. Also $\prod_{\delta\in S}(1+\delta t)$ equals $1+\sigma t+\tau t^2$ with error below $10^{15}t^3$, since $|\delta|\le8$. Multiplying these estimates and using $\beta<10^6$, $|\sigma|\le80$, and $|\tau|\le2880$ gives the stated error for $Q$.

Let $\alpha_0=\alpha$, with $\alpha_1,\alpha_2$ its nonreal conjugates. Set $\beta_i=E(\alpha_i-1)^9$ and define

$$Z_{ij}= E(99+180\alpha_i)N+(1-\alpha_i)(Q-\sigma\beta_j)
         +Ed(62-341\alpha_i+279\alpha_i^2),\qquad i\ne j.$$

Their product is an integer norm. The splitting field of $x^3-2$ has degree six, because adjoining a nonreal cube root of unity to $\mathbb Q(\alpha)$ doubles its degree. Its automorphisms therefore permute the ordered pairs of distinct roots transitively. Each $Z_{ij}$ is an algebraic integer.

Use $\theta=1+\alpha+\alpha^2$ and $w=(\alpha-1)^9=-161-99\alpha+180\alpha^2$. The order-$d$ term of $Z_{ij}$ is $279 E d(\alpha^2+\alpha\alpha_i+\alpha_i^2)$, which vanishes for $i\ne0$. Normalize the six factors by dividing the two with $i=0$ by $d$, multiplying the two with $j=0$ by $d$, and keeping the two with $i,j\ne0$ as they are. Their product remains the integer norm. The respective limits of the normalized factors are

$$837 E\alpha^2,\qquad
E(99+180\alpha_i)\eta+(1-\alpha_i)\beta(\tau-J),\qquad
\sigma(\beta-\beta_j)(1-\alpha_i).$$

For $d\ge10^{60}$ each factor is within $10^{40}/d$ of its limit by the two estimates above and $|\beta_i|<10^8$, $|\alpha_i|<2$, and $|\eta|<10$. Each limit has absolute value below $10^{15}$. Telescoping the six factors bounds the distance from the integer norm to the product $K$ of their limits by $10^{121}/d$.

If $\sigma=0$, then $K=0$ and the norm is nonzero. Each $Z_{ij}$ is then a rational quadratic polynomial in $\alpha_i$ with nonzero leading coefficient $279Ed$. For $\sigma\ne0$, put $A=99(3\eta)+3w(\tau-J)$ and $B=180(3\eta)-3w(\tau-J)$. Multiplying the conjugate factors gives

$$K=\frac43\,837^2 E^6\sigma^2\theta
 (9801-17820\alpha+32400\alpha^2)(A^2-\alpha AB+\alpha^2 B^2).$$

This uses $(1-\alpha_1)(1-\alpha_2)=\theta$ and $(w-w_1)(w-w_2)=3\alpha^2(9801-17820\alpha+32400\alpha^2)$, where $w_i=(\alpha_i-1)^9$. The coefficient of $\alpha^2$ in the expression after the rational scalar $\tfrac43\,837^2 E^6\sigma^2$ is $6+5\tau^2$ modulo seven. The verifier checks this by multiplication in $\mathbb F_7[\alpha]/(\alpha^3-2)$. It is nonzero because three is a quadratic nonresidue modulo seven. Hence $K$ is an irrational algebraic integer. Its three conjugates have absolute value below $10^{70}$ by the displayed formula and $|\alpha_i|<2$. If an integer $z$ is within one of $K$, the nonzero integer norm of $K-z$ gives $|K-z|\ge(3\cdot10^{70})^{-2}>10^{-142}$.

For $d\ge10^{300}$ the error $10^{121}/d$ contradicts integrality in both cases. For smaller $d$, $n+1<\theta d<4d$ puts the start in the verified range. Thus ratio eight requires at least eleven shifts. The common LCM would have at least thirteen distinct prime factors after counting the primes forced to shift zero.

## Gaps supported on two prime powers and a bounded cofactor

For every block length from five through twelve, a collision is impossible at gaps of the form $d=s p^u q^v$ for the cofactors in the table. The exponents $u,v$ may be arbitrarily large, and either may be zero. The second column applies to arbitrary prime bases. The third applies when both bases are at least the block length.

| Block length | Largest certified $s$, all prime bases | Largest certified $s$, both bases at least $k$ |
| ---: | ---: | ---: |
| 5 | 32,902,182,727,463,065,545,236 | 161,187,118,212,197,259,263,927 |
| 6 | 1,937,963,390,508,946,070 | 12,256,756,672,061,218,340 |
| 7 | 197,707,398,885,154 | 2,372,488,786,621,849 |
| 8 | 667,321,697,641 | 8,007,860,371,693 |
| 9 | 1,654,078,732 | 56,141,293,842 |
| 10 | 24,718,029 | 2,516,873,225 |
| 11 | 132,626 | 19,098,163 |
| 12 | 16,388 | 2,359,888 |

Run `python supplementary/verify_677_two_prime.py` to reproduce the cutoffs from the certified earlier-start limit $10^{250}$. The argument uses the progression and two-site separation of Danesh and Bianchetti. Retaining a cofactor in the gap and bounding the separation by an integer polynomial gives a single formula for all cofactors in each range. [Danesh and Bianchetti, Proposition 11 and Theorem 14](https://ijmttjournal.org/archive/IJMTT-V72I9P101)

### Putting two prime powers into two terms

Suppose $k\ge3$ and a collision has reduced product ratio $b/a>1$. Put $D=b-a$, $h=\gcd(D,d)$, $D_0=D/h$, $d_0=d/h$, and $\mu_i=D_0(n+i)-a d_0$. The $\mu_i$ are positive because each factor $1+d/(n+i)$ is less than their product $b/a$. The identities $\mu_i+a d_0=D_0(n+i)$ and $\mu_i+b d_0=D_0(m+i)$ give

$$a\prod_i(\mu_i+b d_0)=b\prod_i(\mu_i+a d_0).$$

The constant term in $d_0$ is $-D\prod_i\mu_i$. The linear term cancels, and the coefficient at degree $j\ge2$ contains $abD$ because $a b^j-b a^j=ab(b^{j-1}-a^{j-1})$. Thus $ab d_0^2\mid\prod_i\mu_i$.

Let $r$ be the part of $d_0$ supported on the two chosen primes, and set $s_0=d_0/r$, which divides $s$. For each prime $\ell$ of $r$, choose a term $\mu_i$ with highest $\ell$-adic valuation. Since $\ell\nmid D_0$, any other term satisfies $v_\ell(\mu_j)\le v_\ell(j-i)$. The sum of the valuations outside the chosen term is at most $v_\ell((k-1)!)$. Taking $i,j$ to include the chosen terms and $C$ to be the part of $(k-1)!$ supported on the primes of $r$ gives $r^2\mid C\mu_i\mu_j$. In particular,

$$C s_0^2 w\in\mathbb Z,\qquad w=\frac{\mu_i\mu_j}{d_0^2}.$$

The charge $C$ is bounded by the product of the two largest prime-power factors of $(k-1)!$. It equals one when both chosen primes are at least $k$.

### Bounding the separation from an algebraic root

Set $\alpha=(b/a)^{1/k}$, $\theta=1/(\alpha-1)$, and $\zeta=D\theta-a$. The product-ratio bounds give $n+1<\theta d<n+k$, so $\zeta$ and $\sqrt w$ both lie in the interval spanned by the $\mu_i/d_0$. For disjoint blocks, $d\ge k$ and this gives

$$|\sqrt w-\zeta|<\frac{D(k-1)}d,\qquad 0<\zeta,\sqrt w<D(\theta+1)-a.$$

Write $F(x)=a(x+b)^k-b(x+a)^k$ and $G(x^2)=F(x)F(-x)$, where $G$ is an integer polynomial of degree $k$. The ratio $b/a$ has a nonzero prime exponent of absolute value less than $k$. Indeed, in the defect formula the number of multiples of each prime power in a block varies by at most one, and only powers below $k$ contribute. Thus $\alpha$ is irrational. The real roots of $F$ are $\zeta$ and, for even $k$, $-(b+a\alpha)/(1+\alpha)$. Neither is rational because $\alpha$ is recovered from the root by a rational fractional linear map, up to sign. The roots are also never opposites, since equality of their absolute values would give $b=a\alpha^2$, whereas $b=a\alpha^k$ and $k>2$. An irrational real number with rational square has its negative as its algebraic conjugate. Hence $F$ has no real root with rational square, and $G(w)\ne0$.

Take an integer $Z\ge D(\theta+1)-a$, and set

$$V=k\bigl[a(Z+b)^{k-1}+b(Z+a)^{k-1}\bigr],\qquad
W=a\max(Z,b)^k+b\max(Z,a)^k.$$

On $[0,Z]$, these bound $|F'(x)|$ and $|F(-x)|$, respectively. The mean-value theorem applied at $\zeta$ gives

$$(C s_0^2)^{-k}\le |G(w)|\le V W|\sqrt w-\zeta|<\frac{D(k-1)VW}{d}.$$

Combined with $n+1<\theta d$, this bounds the earlier start by $\theta D(k-1)VW(C s^2)^k$. The verifier uses rational upper bounds for $\theta$, takes the maximum coefficient over the complete ratio list for each length, and compares the resulting expression with $10^{250}$.

## Exact exclusions for lengths five and six

The search on 27 November 2026 checked all disjoint gaps through $10{,}000{,}000$, for every possible start. It also ruled out collisions at any gap $d=m-n$ with a divisor $q$ dividing some earlier entry and $d/q\le 50{,}000$. This second check excludes every prime-power gap at both lengths, and every gap $d=s p^e$ with $s\le 50{,}000$, $p\ge 13$ prime, and $e\ge 1$.

Run `python search_677.py --max-gap 10000000 --max-cofactor 50000` with Python 3.9 or later to reproduce both checks. The default run uses limits of $1{,}000{,}000$ and $10{,}000$, respectively. The computation uses exact integers and checks candidate LCMs directly.

### Bounding the starts at a fixed gap

Write $P_k(n)=\prod_{i=1}^k(n+i)$ and $D_k(n)=P_k(n)/M_k(n)$. For each prime power $p^j$, let $c_j$ count its multiples in the block. Its contribution to the exponent of $p$ in $D_k(n)$ is $\max(c_j-1,0)$. Only powers $p^j<k$ can have more than one multiple, and their counts depend only on $n\bmod p^j$. Thus $D_k(n)$ is periodic modulo $T=\operatorname{lcm}(1,\ldots,k-1)$, and the program computes it for one period by direct arithmetic.

At a collision the ratio $D_k(n+d)/D_k(n)=P_k(n+d)/P_k(n)$ is a reduced fraction $b/a>1$. The period table gives every possible ratio and its compatible residues. Define $\theta=((b/a)^{1/k}-1)^{-1}$. Because the factors $1+d/(n+i)$ are strictly decreasing in $i$, their geometric mean lies strictly between the first and last factors. This yields

$$d\theta-k<n<d\theta-1.$$

The program encloses $\theta$ between $t/S$ and $(t+1)/S$, using $S=10^{30}$ and integer comparisons of $a(t+S)^k$ with $bt^k$. The resulting interval contains every candidate start. The underlying product-ratio bounds are in §3 of Danesh and Bianchetti. [2026 paper](https://ijmttjournal.org/archive/IJMTT-V72I9P101)

### Turning a cofactor bound into a finite check

Suppose $d=rq$ and an earlier entry $n+i=hq$ is a multiple of $q$. The interval above gives $|hq-d\theta|<k-1$. Writing $\|x\|$ for the distance from $x$ to the nearest integer, this implies

$$q\|r\theta\|<k-1.$$

For each tested $r$ and each possible ratio, the enclosure for $\theta$ gives a positive rational lower bound for $\|r\theta\|$. The program uses it to bound $q$, enumerates the remaining gaps, and checks the compatible starts for both the multiple of $q$ and equal LCMs. The finite range of $r$ therefore gives an exclusion for arbitrarily large gaps in this class.

To see why this covers the stated prime-power families, use $aP_k(n+d)=bP_k(n)$ and $P_k(n+d)\equiv P_k(n)\pmod d$. This gives $d\mid (b-a)P_k(n)$, the divisibility behind §3, equation (38), in Danesh and Bianchetti. For $p^e\mid d$ put $C=(b-a)D_k(n)$ and $q=p^e/\gcd(p^e,C)$. Then $q\mid M_k(n)$, so some earlier entry is a multiple of $q$, since $q$ is a prime power or $1$. The period table gives $C\le 22$ at length five and $C\le 108$ at length six. If $d=p^e$, the cofactor $d/q$ is at most $C$. Every prime factor of $C$ is at most 11 in these tables, so for $p\ge13$ and $d=s p^e$, the cofactor is exactly $s$. [2026 paper](https://ijmttjournal.org/archive/IJMTT-V72I9P101)
