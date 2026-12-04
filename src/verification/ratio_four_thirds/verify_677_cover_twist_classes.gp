\\ Run with PARI/GP 2.17.4 or later from src/verification:
\\     gp -q ratio_four_thirds/verify_677_cover_twist_classes.gp
\\ Lemma (covers): for every rational t = 6 mod 12 on y^2 = f(t), the square
\\ class of g4(t) in the sextic field K is that of g4(18/17). Here g4 is the
\\ product of the linear and cubic factors of f over K. The class lies in
\\ K(S,2) for the 15 primes S over 2, 3, 5, 7, 181. The script enumerates
\\ K(S,2) and keeps the classes that agree, at every prime of S, with the
\\ class of g4(t) for some admissible p-adic t that makes f(t) a square.
\\ The field K is totally complex, so there are no real conditions.
default(recover, 0); \\ A failed check stops gp with exit status 1.

require(ok, message) = if(!ok, error(message));

bad = [2, 3, 5, 7, 181];
sextic = 25*(3*x^3-4)^2-16*(3*x^5-4)*(3*x-4);
\\ m(z) = 27^6 sextic(z/27)/81 is monic and integral, with z = 27t.
m = 27^6*subst(sextic, x, z/27)/81;
require(denominator(content(m)) == 1 && pollead(m) == 1, "m is not monic integral");
\\ The factors of m over K are coprime outside the primes dividing disc(m).
require(Set(factor(abs(poldisc(m)))[,1]~) == Set(bad), "unexpected bad primes");
red = polredabs(subst(m, z, x), 1);
K = bnfinit(subst(red[1], x, y), 1);
require(bnfcertify(K) == 1, "class group not certified");
root = subst(lift(red[2]), x, y);
require(subst(m, z, Mod(root, K.pol)) == 0, "wrong root");

fac = nffactor(K, subst(m, z, x));
degrees = vecsort(apply(poldegree, fac[,1]~));
require(degrees == [1,2,3] && fac[,2] == [1,1,1]~, "unexpected factorisation of m over K");
g4 = prod(i = 1, 3, if(poldegree(fac[i,1]) != 2, fac[i,1], 1));
require(poldegree(g4) == 4, "g4 has wrong degree");

\\ The support and K(S,2). The S-class group has odd order, so K(S,2) is
\\ spanned by the S-units.
SK = concat(apply(p -> idealprimedec(K, p), bad));
require(#SK == 15, "unexpected number of primes in S");
sunit = bnfsunit(K, SK);
require(prod(i = 1, #sunit[5].cyc, sunit[5].cyc[i]) % 2 == 1, "S-class group has even order");
B = concat([K.tu[2]], concat(K.fu, sunit[1]));
B = apply(b -> lift(b), B);
B = apply(b -> if(type(b) == "t_POL", b, b + 0*y), B);
require(#B == 18, "unexpected dimension of K(S,2)");

\\ Local square classes through the Hilbert pairing with a spanning set.
local_dim(P) = if(P.p == 2, 2 + P.e*P.f, 2);
\\ The Hilbert pairing is nondegenerate on K_P^*/K_P^*2. If the pairing
\\ matrix of a candidate set has rank equal to the local dimension, the set
\\ spans, and rows of a maximal independent set give a basis.
spanning(P) = {
    my(cands = concat(B, vector(60, i, y^(i%6) + floor(i/6) - 5)));
    cands = select(c -> c != 0, cands);
    my(gram = matrix(#cands, #cands, a, b, (1 - nfhilbert(K, cands[a], cands[b], P))/2));
    my(rows = matindexrank(Mod(gram, 2))[1]);
    require(#rows == local_dim(P), "candidates do not span the local square classes");
    vecextract(cands, rows);
};
spans = apply(spanning, SK);
local_vector(a, idx) = vector(#spans[idx], j, (1 - nfhilbert(K, a, spans[idx][j], SK[idx]))/2);
primes_over(p) = select(i -> SK[i].p == p, [1..#SK]);
block_vector(a, p) = concat(apply(i -> local_vector(a, i), primes_over(p)));

\\ Q_p squares for rational numbers.
qp_square(b, p) = {
    if(b == 0, return(0));
    my(v = valuation(b, p), u = b/p^v);
    if(v % 2, return(0));
    if(p == 2, return(Mod(numerator(u)*denominator(u), 8) == 1));
    kronecker(numerator(u)*denominator(u), p) == 1;
};

\\ On a disk u in Z_p, the square class of sum a_j u^j is constant when
\\ v(a_j) > v(a_0) + 2 v(2) for every j > 0.
stable_q(Ms, p, two) = {
    my(b0 = polcoef(Ms, 0));
    if(b0 == 0, return(0));
    for(j = 1, poldegree(Ms),
        my(b = polcoef(Ms, j));
        if(b != 0 && valuation(b, p) <= valuation(b0, p) + 2*two, return(0)));
    1;
};
stable_K(Gs, P, two) = {
    my(a0 = polcoef(Gs, 0), v0);
    if(a0 == 0, return(0));
    v0 = nfeltval(K, a0, P);
    for(j = 1, poldegree(Gs),
        my(a = polcoef(Gs, j));
        if(a != 0 && nfeltval(K, a, P) <= v0 + 2*P.e*two, return(0)));
    1;
};

\\ Explore residue disks c + p^k Z_p for polynomials G (over K) and M (over Q)
\\ in the variable u. Returns the set of block vectors of G at solvable points.
explore(p, G, M, c, k) = {
    my(Gs = subst(G, x, c + p^k*x), Ms = subst(M, x, c + p^k*x));
    my(primes = primes_over(p), two = if(p == 2, 1, 0));
    my(b0 = polcoef(Ms, 0), a0 = polcoef(Gs, 0));
    my(stable_m = stable_q(Ms, p, two));
    if(stable_m && !qp_square(b0, p), return([]));
    my(stable_g = 1);
    for(i = 1, #primes, if(!stable_K(Gs, SK[primes[i]], two), stable_g = 0; break));
    if(stable_m && stable_g, return([block_vector(a0, p)]));
    \\ A disk around a simple p-adic root of M, deep enough that every other
    \\ root is farther than the disk radius times 4.
    my(d0 = subst(M', x, c), vm = if(b0 == 0, oo, valuation(b0, p)), vd = valuation(d0, p));
    if(d0 != 0 && vm > 2*vd && k <= vm - vd && k > vd + 2*two,
        require(M == mx, "root disks only occur for the integral model");
        my(found = [], inner = 0);
        for(r = 0, p - 1,
            my(cc = c + r*p^k, Mc = subst(M, x, cc), Dc = subst(M', x, cc));
            if(Mc != 0 && valuation(Mc, p) > 2*valuation(Dc, p) && k + 1 <= valuation(Mc, p) - valuation(Dc, p),
                inner = cc; next);
            found = setunion(found, explore(p, G, M, cc, k + 1)));
        if(#found == 0, found = explore(p, G, M, inner, k + 1));
        require(#found == 1, Str("root disk did not give one class at p=", p));
        return(found));
    require(k < 60, Str("disk did not stabilise at p=", p, " c=", c));
    my(found = []);
    for(r = 0, p - 1, found = setunion(found, explore(p, G, M, c + r*p^k, k + 1)));
    found;
};

g4x = g4;
mx = subst(m, z, x);
g4rev = polrecip(g4x);
mrev = polrecip(mx);
images = vector(#bad);
{for(i = 1, #bad,
    my(p = bad[i], found);
    if(p == 2,
        found = explore(2, g4x, mx, 2, 2),
    p == 3,
        found = explore(3, g4x, mx, 0, 4),
        found = explore(p, g4x, mx, 0, 0);
        found = setunion(found, explore(p, g4rev, mrev, 0, 1)));
    images[i] = found;
    require(#found > 0, "empty local image");
);}

\\ Enumerate K(S,2) and keep classes meeting every local image.
blocks = vector(#bad, i, Mat(apply(b -> block_vector(b, bad[i])~, B)));
survivors = [];
{forvec(e = vector(#B, i, [0,1]),
    my(ok = 1);
    for(i = 1, #bad,
        my(w = lift(Mod(blocks[i]*e~, 2))~);
        if(!setsearch(images[i], w), ok = 0; break));
    if(ok, survivors = concat(survivors, [e])));}
require(#survivors == 1, "more than one square class survives");

\\ The surviving class is that of g4 at t = 18/17, that is z = 486/17.
gamma0 = subst(g4x, x, 486/17);
e = survivors[1];
d = gamma0*prod(j = 1, #B, Mod(B[j], K.pol)^e[j]);
require(#nfroots(K, x^2 - lift(d)) > 0, "the surviving class is not that of g4(18/17)");
print("VERIFIED ONE LENGTH-FIVE COVER: g4(t) HAS THE SQUARE CLASS OF g4(18/17)");
