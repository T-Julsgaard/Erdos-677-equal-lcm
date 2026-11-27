# Erdős's two-colour divisor-sum problem

Colour the proper divisors of a positive integer $n$ red or blue. What is the smallest $n$ for which every colouring has distinct divisors of one colour summing to $n$? Erdős called this minimum $n_2$ and explicitly asked for its value in 1995. A proper divisor here is positive and strictly smaller than $n$, so $1$ is included for $n>1$. [Erdős, *Some of my favourite problems in number theory, combinatorics, and geometry*, Part I, item 8, p. 170](https://revistas.usp.br/resenhasimeusp/article/download/74798/78366/0)

Croot proved the existence of a finite interval of denominators in which every two-colouring forces a monochromatic reciprocal sum of one. Taking a common multiple $N$ of those denominators and mapping each $k$ to $N/k$ proves that $n_2$ exists. The catalogue records the existence question as solved. Its reciprocal formulation uses $1<k<N$, whereas Erdős's proper-divisor formulation permits $k=N$, corresponding to the divisor $1$. The computation here follows Erdős's original wording. A literature search on 27 November 2026 found no published determination of this minimum. Priority for the numerical bound below is unverified. [Croot's theorem](https://annals.math.princeton.edu/2003/157-2/p04) · [Erdős Problems #45](https://www.erdosproblems.com/45)

## Verified lower bound

**$n_2 \ge 332{,}640$.** Through $1{,}000{,}000$, the following twelve integers remain undecided by the computation. The minimum could also exceed one million.

```text
332640  360360  498960  554400  665280  720720
776160  786240  831600  942480  982800  997920
```

Run `python verify_divisors.py` with Python 3.9 or later. The verifier uses integer arithmetic and the standard library.

1. The script checks a fixed list of 22 denominators $R$. No subset has reciprocals summing to one. To verify this, it clears denominators, splits the list in half, and checks for complementary subset sums.
2. For each $n$, colour a proper divisor $d$ red when $n/d\in R$. A red sum of $n$ would give a reciprocal sum of one after division by $n$. A sieve adds up the blue divisors. Their total is less than $n$ in 999,753 cases, giving that many explicit avoiding colourings.
3. For the other 247 integers, visit the divisors from largest to smallest. Put a divisor in red whenever adding it preserves the absence of a red subset summing to $n$. In 235 cases the remaining blue divisors sum to less than $n$. The script independently rechecks each of these red sets by splitting it in half.

## Where to spend the next research effort

Start with **332,640**. It has 191 proper divisors. A proof that every colouring forces a sum here would determine $n_2$ exactly, because the computation already supplies an avoiding colouring for every smaller integer. An avoiding colouring at 332,640 would raise the lower bound immediately to 360,360.

A direct search can assign one Boolean variable to each divisor. For each set of divisors $E$ summing to 332,640, the colouring must give $E$ both colours to avoid a monochromatic sum. The search can test a proposed colouring by exact subset sum and add a constraint whenever it finds a monochromatic representation. A finite collection of such representations together with a checkable unsatisfiability proof would suffice. A short pilot generated constraints for this candidate. The cost of reaching a decision remains the main uncertainty.

For a project aimed at an entire open catalogue entry, **#677** is an alternative. Erdős asked whether two disjoint equal-length blocks of consecutive positive integers can have the same least common multiple. Two explicit blocks would settle the question in seconds of verification. A 2026 paper already excludes several configurations, and a fruitless bounded search leaves infinitely many possible locations and lengths. That makes it a weaker first investment than the divisor minimum. [Erdős Problems #677](https://www.erdosproblems.com/677) · [Danesh and Bianchetti's 2026 paper](https://ijmttjournal.org/archive/IJMTT-V72I9P101)
