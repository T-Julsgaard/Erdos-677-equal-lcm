# Erdős Problem #677 · Equal least common multiples

Let $M_k(n)=\operatorname{lcm}(n+1,\ldots,n+k)$ for $n\ge 0$ and $k\ge 1$. The question is whether $M_k(n)=M_k(m)$ is possible for $m\ge n+k$. Lengths one and two have strictly increasing LCMs. Danesh and Bianchetti rule out adjacent blocks and lengths three and four. They reduce length five to seven genus-two curves, with a bounded rational-point search, and exclude configurations with at most two active sites at lengths five and six. The catalogue lists the general question as open. [Erdős’s 1979 article, item 2](https://www.renyi.hu/~p_erdos/1979-22.pdf) · [Erdős Problems #677](https://www.erdosproblems.com/677) · [Danesh and Bianchetti, §§5–6 and 9](https://ijmttjournal.org/archive/IJMTT-V72I9P101)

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

Run `python search_677.py --max-gap 10000000 --max-cofactor 50000` with Python 3.9 or later to reproduce both checks. The default run uses limits of $1{,}000{,}000$ and $10{,}000$, respectively. The computation uses exact integers and checks candidate LCMs directly. The general problem and the unrestricted cases $k=5,6$ remain open.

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
