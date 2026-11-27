# Erdős Problem #677 · Equal least common multiples

Let $M_k(n)=\operatorname{lcm}(n+1,\ldots,n+k)$ for $n\ge 0$ and $k\ge 1$. The question is whether $M_k(n)=M_k(m)$ is possible for $m\ge n+k$. Lengths one and two have strictly increasing LCMs. Danesh and Bianchetti rule out adjacent blocks and lengths three and four. They reduce length five to seven genus-two curves, with a bounded rational-point search, and exclude configurations with at most two active sites at lengths five and six. The proof below rules out all collisions at length six. The general question remains open. [Erdős’s 1979 article, item 2](https://www.renyi.hu/~p_erdos/1979-22.pdf) · [Erdős Problems #677](https://www.erdosproblems.com/677) · [Danesh and Bianchetti, §§5–6 and 9](https://ijmttjournal.org/archive/IJMTT-V72I9P101)

## Arithmetic of the curves at lengths five and six

### Length five

Use centers $X=n+3$ and $Y=m+3$. The block product is $F(X)=X(X^2-1)(X^2-4)$. For an LCM collision the ratio $F(Y)/F(X)=b/a$ is the reduced ratio of the later defect to the earlier defect. With $t=Y/X$ and $U=X^2$, the product equation becomes

$$(at^5-b)U^2-5(at^3-b)U+4(at-b)=0.$$

Consequently the seven ratios give genus-two models

$$z^2=25(at^3-b)^2-16(at^5-b)(at-b).$$

At a rational affine point, set $U=(5(at^3-b)+z)/(2(at^5-b))$. The denominator is nonzero for rational $t$ because none of these ratios is a rational fifth power. A collision requires $U=X^2$ for an integer $X\ge3$, $Y=tX$ integral with $Y\ge X+5$, and equality of the LCMs at starts $X-3,Y-3$. For weighted projective coordinates $(T:Z:W)$ with $W\ne0$, take $t=T/W$ and $z=Z/W^3$.

Magma 2.29-10 returned a height bound of $20{,}000$ and a false completeness flag for each call to `PointsGenus2` with `Fast := true`. Lifting the returned points gave six pairs of nonnegative integer starts with $Y>X$. All six overlapped. [Magma handbook, rational points on genus-two curves](https://magma.maths.usyd.edu.au/magma/handbook/text/1613)

The [Magma verifier](verify_677_small_length_curves.m) certifies that each Jacobian has rational rank at least two. For each ratio, $P_\infty=(1:3a:0)$ gives a base point and a bounded search supplies rational classes $P-P_\infty$. At a good odd prime where the Jacobian has odd order, injectivity of reduction on rational 2-primary torsion rules out that torsion. At each good prime where the order is $2\bmod 4$, multiplying reduced classes by half the order projects onto a group of order two. Record one row over $\mathbb F_2$ by assigning 0 to the identity and 1 to the other element. These homomorphisms factor through $J(\mathbb Q)/2J(\mathbb Q)$. In all seven cases the matrix has rank at least two, so the classical Chabauty condition $\operatorname{rank}J(\mathbb Q)<2$ fails. The rank certificate only needs the rational points used as columns. [Magma handbook, Chabauty](https://docs.magma-maths.org/ArithmeticGeometry/HyperellipticCurves/chabauty-method.html)

| $b/a$ | Good prime with odd Jacobian order | Good primes used for the matrix |
| ---: | ---: | --- |
| $2$ | 67 | 29, 71 |
| $3$ | 67 | 23, 31, 71 |
| $4$ | 11 | 19, 23 |
| $6$ | 41 | 23, 43 |
| $12$ | 59 | 53, 61 |
| $3/2$ | 73 | 59, 83 |
| $4/3$ | 23 | 19, 31 |

### Length six

**Theorem.** Two disjoint blocks of six consecutive positive integers have different least common multiples.

Run `magma verify_677_small_length_curves.m` to certify the four curve models, Mordell–Weil bases, and height estimates. Then run `python verify_677_length_six.py` to certify the lattice inequalities and search the remaining range. The latter uses Python 3.9 or later and the included [lattice certificate](length_six_dual_vectors.json).

Pair the outer, middle, and inner factors in each block. With $U=(n+1)(n+6)$ and $V=(m+1)(m+6)$, the three paired factors are $U,U+4,U+6$ and $V,V+4,V+6$. A collision therefore gives an integral point on

$$aV(V+4)(V+6)=bU(U+4)(U+6).$$

The four projective cubics are smooth and each has the rational point $[0:0:1]$. Taking it as the origin, the verifier computes a minimal Weierstrass equation, certifies the full Mordell–Weil group as $\mathbb Z^3$, and prints both directions of the map. It checks that each basis below differs from the returned basis by an integer matrix of determinant $\pm1$. The invariants are listed in the order $[a_1,a_2,a_3,a_4,a_6]$. [Magma documentation, Mordell–Weil certification flags](https://magma.maths.usyd.edu.au/magma/releasenotes/2/21/)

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

The real period $\omega$ is $\int_e^\infty dx/\sqrt{f(x)}$, where $e$ is the unique real root of $f(x)=x^3+a_2x^2+a_4x+a_6$. Write the other roots as $r\pm is$, with $s>0$. The [Python verifier](verify_677_length_six.py) certifies $e<100$, $|e-r|<200$, and $s>1$. Substituting $x=e+t^2$ gives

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

## Continued-fraction search for lengths five through twelve

An exact search found no collision for $5\le k\le12$ with earlier block $n+1,\ldots,n+k$ and $n\le10^{250}$. The later start is unrestricted. This also excludes every gap $d\le10^{247}$ at these lengths. The period tables give $kb/(b-a)\le396$ for every admissible product ratio $b/a$. With $\alpha=(b/a)^{1/k}$, the inequality $1-\alpha^{-k}<k(\alpha-1)$ and the fixed-gap bound below give $n+1<396d$.

Run [the centered search](search_677_centered.py) with Python 3.9 or later. The default checks through $10^{100}$. For the full run, pass `--max-start` followed by the decimal integer $10^{250}$. A separate direct LCM enumeration with $n\le50{,}000$ reproduced the check and matched all 96 overlapping equal-LCM pairs when overlaps were allowed as controls.

### Bounding the difference between the centers

Write $X=2n+k+1$, $Y=2m+k+1$, and let $J=\{k-1,k-3,\ldots\}\cap\mathbb Z_{>0}$. The centered block product satisfies

$$2^k P_k(n)=X^kG(X),\qquad G(X)=\prod_{j\in J}(1-j^2/X^2).$$

Here $P_k(n)=\prod_{i=1}^k(n+i)$. At a collision with reduced product ratio $b/a$, set $u=Y/(\alpha X)$. The function $G$ increases and stays below $1$ on $X\ge k+1$. Thus $u^k=G(X)/G(Y)<1$ and $u^k\ge G(X)\ge 1-H/X^2$, where $H=\sum_{j\in J}j^2$. Since $1-u\le1-u^k$, we have $0<\alpha X-Y\le\alpha H/X$. For $X^2\ge 2H$ the bound improves to $2\alpha H/(kX)$ because $1+u+\cdots+u^{k-1}\ge k/2$.

### Enumerating all candidates in each interval

The program obtains rational bounds $t/S\le\alpha<(t+1)/S$ by comparing integer powers. For each dyadic interval $L\le X\le U$, it chooses a continued-fraction convergent $p/q$ to $t/S$ with $q\le L$. If $C$ is an integer with $\alpha X-Y<C/X$ throughout the interval, then the integer $z=pX-qY$ satisfies

$$\left(p-q\frac{t+1}{S}\right)X<z<\left(p-q\frac{t}{S}\right)X+\frac{qC}{X}.$$

The left bound is linear in $X$ and the right bound is convex. Evaluating both at the endpoints bounds every possible $z$. Since $p,q$ are coprime, $pX\equiv z\pmod q$ gives a single residue class to enumerate for each $z$. The program reconstructs $Y$, checks that the centers give disjoint blocks with the required defect ratio, and compares their LCMs directly. The endpoint inequalities certify coverage using exact rational arithmetic even when a convergent gives poor bounds.

For each fixed $k\ge5$, Rakaczki’s Theorem 2 gives finiteness even for rational solutions of each reduced block-product equation. The theorem gives no explicit height bound that would make this search exhaustive beyond its stated range. [Rakaczki, Acta Arithmetica 110 (2003)](https://www.impan.pl/shop/en/publication/transaction/download/product/83210)

## Every defect class survives a fixed-modulus test

Fix a length $k\ge2$, a modulus $A$, and any two start residues $n_0,m_0$ modulo the defect period $T=\operatorname{lcm}(1,\ldots,k-1)$. There are disjoint blocks in these classes whose LCMs are both multiples of $A$.

For each prime power $p^e$ in $A$, write $v=v_p(T)$. Choose indices $i,j\in\{1,\ldots,k\}$ with $n_0+i\equiv m_0+j\equiv0\pmod{p^{\min(e,v)}}$. They exist because $p^{\min(e,v)}\le k$. Impose the congruences $n\equiv-i$ and $m\equiv-j$ modulo $p^e$. These are compatible with the two prescribed classes modulo $T$. The Chinese remainder theorem combines the constraints, and translating within the resulting classes makes both starts nonnegative and the blocks disjoint. For every $p^e$ in $A$, each block then contains a multiple of $p^e$.

Consequently, each compatible defect ratio and pair of start residues has witnesses to $M_k(n)\equiv M_k(m)\pmod A$ for every fixed $A$. These witnesses also solve the reduced product equation modulo $A$, since $P_k(n)=D_k(n)M_k(n)$. A sieve based on such congruences can reject individual candidates, while ruling out a whole defect class requires an additional restriction.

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

On either side there can be at most one entry of degree at most two, three of degree at most three, and six of degree at most four. Together with the minimum degree two proved below, these caps give the table by summing the degrees on one side and filling lower degrees first. For instance at length twelve the minimum is $2+2\cdot3+3\cdot4+6\cdot5=50$. The exact constants are reproduced by `python verify_677_degree_bounds.py`. The finite start check uses [the centered search](search_677_centered.py) with `--max-start` equal to the decimal integer $10^{700}$.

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

For every fixed $k\ge5$ and cutoff $C$, the same argument is effective beyond a computable earlier start for all $2\le h<k$. One can use $1<\alpha<k$, $|u|$ and all conjugates of $u_0$ bounded by $k$, and $|u-u_0|\le k^6/d^2$ in the expansion. For example, with $L=2S(k-1)^{h-1}(k+1)^h$, the tail is bounded by $2^{h+2}S(k-1)^h k^{h+1}/d$ for $d\ge2k(k-1)$. For $d\ge h k^6$ the difference between the two constant terms again contributes at most $L/d$. The norm and elimination then apply with these modified constants. If $\binom h2\ge k$, the degree cap already holds by counting vertices. Run `python verify_677_degree_bounds.py --bound K C` to obtain a common threshold for all degree caps, including the earlier graph bound which gives minimum degree two.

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

More precisely, assign each retained full prime power to a pair of entries that it divides, one in each block. For every such assignment, the bipartite graph on the $2k$ entries is connected and has no bridge, meaning that deleting a single edge keeps the graph connected. In particular, every entry has at least two distinct neighbors. The edge construction uses the transport matrix of Danesh and Bianchetti. The calculations below are reproduced by `python verify_677_owner_graph.py` and use the earlier-start certificate through $10^{370}$. [Transport matrix and residual budget, Proposition 4](https://ijmttjournal.org/archive/IJMTT-V72I9P101)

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

Both $p,q$ are at most $B$, since $R>1$ and $R=y/(xW)$. Every entry of the Sylvester matrix, viewed as a polynomial in $n$, has coefficient sum in absolute value at most $2B(k+1)^k$. The determinant has size $k+r<2k$, so its coefficient sum is at most $(2k)![2B(k+1)^k]^{2k}$. An integer polynomial with this bound has every root of absolute value at most one plus that bound, by the Cauchy root bound. This bounds a common solution's $n$. Above the threshold every proper cut has at least two edges, and the common LCM contains at least $2k$ distinct primes whose maximal powers exceed $C$. Run `python verify_677_owner_graph.py --bound K C` to calculate the stated threshold.

## A common LCM needs at least k + 3 distinct primes

For $5\le k\le12$, a collision would need at least $k+1$ distinct shifts between the positions that carry each maximal prime power of the common LCM. At least three distinct prime bases are forced to use shift zero. Consequently the common LCM would need at least $k+3$ distinct prime factors. These exclusions apply at every starting position.

Run `python verify_677_transport.py` to reproduce the constants. The computation uses the extended [centered search](search_677_centered.py) with `--max-start` set to the decimal integer $10^{370}$. The transport factorization is due to Danesh and Bianchetti. [Proposition 3 and Proposition 24](https://ijmttjournal.org/archive/IJMTT-V72I9P101)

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

### Length nine and product ratio eight require eleven shifts

Suppose $k=9$ and $b/a=8$. The defect-period calculation gives $E\in\{144,720,1008,5040\}$. The preceding bound already forces at least ten shifts. If precisely ten are used, let $S$ be their set and put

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

Run `python verify_677_two_prime.py` to reproduce the cutoffs from the certified earlier-start limit $10^{250}$. The argument uses the progression and two-site separation of Danesh and Bianchetti. Retaining a cofactor in the gap and bounding the separation by an integer polynomial gives a single formula for all cofactors in each range. [Danesh and Bianchetti, Proposition 11 and Theorem 14](https://ijmttjournal.org/archive/IJMTT-V72I9P101)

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
