# Erdős's two-colour divisor-sum problem

Colour the proper divisors of a positive integer $n$ red or blue. What is the smallest $n$ for which every colouring has distinct divisors of one colour summing to $n$? Erdős called this minimum $n_2$ and explicitly asked for its value in 1995. A proper divisor here is positive and strictly smaller than $n$, so $1$ is included for $n>1$. [Erdős, *Some of my favourite problems in number theory, combinatorics, and geometry*, Part I, item 8, p. 170](https://revistas.usp.br/resenhasimeusp/article/download/74798/78366/0)

Croot proved the existence of a finite interval of denominators in which every two-colouring forces a monochromatic reciprocal sum of one. Taking a common multiple $N$ of those denominators and mapping each $k$ to $N/k$ proves that $n_2$ exists. The catalogue records the existence question as solved. Its reciprocal formulation uses $1<k<N$, whereas Erdős's proper-divisor formulation permits $k=N$, corresponding to the divisor $1$. The computation here follows Erdős's original wording. A literature search on 27 November 2026 found no published determination of this minimum. Priority for the exact value remains unverified. [Croot's theorem](https://annals.math.princeton.edu/2003/157-2/p04) · [Erdős Problems #45](https://www.erdosproblems.com/45)

## Verified exact value

**$n_2 = 332{,}640$.** Every smaller positive integer admits an avoiding colouring. At 332,640, a decision tree covers all red-blue colourings and proves that each contains a monochromatic sum even if divisor 1 is omitted.

Run `python verify_minimum.py` with Python 3.9 or later to check the full proof locally. The program verifies the colourings for all smaller integers and checks every branch of the [arithmetic certificate](332640-proof.tree.gz). [Proof and research notes](RESEARCH.md)

## Earlier lower-bound scan

The following twelve integers through $1{,}000{,}000$ were left by the lower-bound constructions alone. The first is now known to be the minimum.

```text
332640  360360  498960  554400  665280  720720
776160  786240  831600  942480  982800  997920
```

Run `python verify_divisors.py` with Python 3.9 or later. The verifier uses integer arithmetic and the standard library.

1. The script checks a fixed list of 22 denominators $R$. No subset has reciprocals summing to one. To verify this, it clears denominators, splits the list in half, and checks for complementary subset sums.
2. For each $n$, colour a proper divisor $d$ red when $n/d\in R$. A red sum of $n$ would give a reciprocal sum of one after division by $n$. A sieve adds up the blue divisors. Their total is less than $n$ in 999,753 cases, giving that many explicit avoiding colourings.
3. For the other 247 integers, visit the divisors from largest to smallest. Put a divisor in red whenever adding it preserves the absence of a red subset summing to $n$. In 235 cases the remaining blue divisors sum to less than $n$. The script independently rechecks each of these red sets by splitting it in half.

For a project aimed at an entire open catalogue entry, **#677** is an alternative. Erdős asked whether two disjoint equal-length blocks of consecutive positive integers can have the same least common multiple. Two explicit blocks would settle the question in seconds of verification. A 2026 paper already excludes several configurations, and a fruitless bounded search leaves infinitely many possible locations and lengths. That makes it a weaker first investment than the divisor minimum. [Erdős Problems #677](https://www.erdosproblems.com/677) · [Danesh and Bianchetti's 2026 paper](https://ijmttjournal.org/archive/IJMTT-V72I9P101)
