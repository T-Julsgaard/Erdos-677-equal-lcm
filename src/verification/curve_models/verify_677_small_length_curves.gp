\\ Run with PARI/GP 2.17.4 or later from src/verification:
\\     gp -q curve_models/verify_677_small_length_curves.gp
\\ This replaces the earlier Magma script. Every step is checked here.
default(recover, 0); \\ A failed check stops gp with exit status 1.

\\ Fix the variable priorities: s is the main variable in the function field
\\ Q(tau)[s]/(s^2 - Delta(tau)).
s; tau; t; u; v;
require(ok, message) = if(!ok, error(message));
sextic(a, b) = 25*(a*x^3-b)^2 - 16*(a*x^5-b)*(a*x-b);
ratios = [[1,2], [1,3], [1,4], [1,6], [1,12], [2,3], [3,4]];

\\ ---------------------------------------------------------------------------
\\ Length five: Galois groups, rank lower bounds and Neron-Severi ranks.

{foreach(ratios, ab,
    my(f = sextic(ab[1], ab[2]), expected = if(ab == [3,4], 72, 720));
    require(polisirreducible(f) && polgalois(f)[1] == expected, "unexpected Galois group");
);}
print("VERIFIED THE GALOIS GROUPS OF THE SEVEN SEXTICS");

\\ Over F_p a simple root r of f gives the monic quintic model of
\\ jac_monic_model. The class of a rational point P minus a fixed rational
\\ point P0 maps to J(F_p). If #J(F_p) is 2 mod 4, multiplying by #J/2 gives a
\\ homomorphism J(Q) -> Z/2Z. An odd #J(F_q) at another good prime shows that
\\ J(Q)[2] = 0, so the rank is at least the GF(2)-rank of these rows.
read("verify_677_genus2_arithmetic.gp");
good_prime(f, p) = p > 3 && pollead(f) % p && poldisc(f) % p;
jacobian_order(f, p) = subst(hyperellcharpoly(Mod(1, p)*f), x, 1);
reduce_point(P, p) = [Mod(P[1], p), Mod(P[2], p)];
point_class(g, l, r, P, P0) = jac_add(g, jac_point_odd(P[1], P[2], r, l), jac_neg(jac_point_odd(P0[1], P0[2], r, l)));
gf2_rank(rows) = if(#rows == 0, 0, matrank(Mod(Mat(apply(w -> w~, rows))~, 2)));
rank_lower(a, b) = {
    my(f = sextic(a, b), pts = select(P -> #P == 2, hyperellratpoints(f, 200)), P0, rows = [], torsion = 0);
    require(#pts >= 3, "too few rational points");
    P0 = pts[1]; pts = pts[2..#pts];
    forprime(p = 5, 600,
        if(!good_prime(f, p), next);
        my(order = jacobian_order(f, p));
        if(order % 2, torsion = p; next);
        if(order % 4 != 2, next);
        if(#select(P -> denominator(P[1]) % p == 0 || denominator(P[2]) % p == 0, concat([P0], pts)), next);
        my(roots = polrootsmod(f, p));
        if(#roots == 0, next);
        my(r = roots[1], fp = Mod(1, p)*f);
        if(subst(deriv(fp), x, r) == 0, next);
        if(#select(P -> Mod(P[1], p) == r, concat([P0], pts)), next);
        my(gl = jac_monic_model(fp, r), g = gl[1], l = gl[2], Q0 = reduce_point(P0, p));
        my(row = apply(P -> jac_mul(g, point_class(g, l, r, reduce_point(P, p), Q0), order/2) != [1,0], pts));
        rows = concat(rows, [row]);
        if(torsion && gf2_rank(rows) >= 2, break));
    require(torsion, "no prime with odd Jacobian order");
    gf2_rank(rows);
};
{foreach(ratios, ab,
    my(rank = rank_lower(ab[1], ab[2]));
    require(rank >= 2, "rank lower bound below two");
    print("FINITE-FIELD LOWER ", ab[1], " ", ab[2], " ", rank);
);}

\\ Two good primes whose Frobenius fields Q(sqrt(disc)) differ force the
\\ rational Rosati-symmetric endomorphisms to be scalars.
{picard_certificates = [[1,2,13,21,17,7], [1,3,11,53,17,13], [1,4,11,53,19,6],
    [1,6,13,21,17,13], [1,12,19,33,31,41], [2,3,11,53,19,33], [3,4,19,6,29,89]];}
check_frobenius(f, p, d) = {
    my(P = hyperellcharpoly(Mod(1, p)*f));
    require(good_prime(f, p) && poldegree(P) == 4 && polisirreducible(P), "Frobenius polynomial reducible");
    my(a1 = -polcoef(P, 3), a2 = polcoef(P, 2), disc = a1^2 - 4*(a2 - 2*p));
    require(disc > 0 && issquare(disc/d), "unexpected Frobenius discriminant");
};
{foreach(picard_certificates, c,
    my(f = sextic(c[1], c[2]));
    require(c[4] != c[6] && issquarefree(c[4]) && issquarefree(c[6]), "bad certificate");
    check_frobenius(f, c[3], c[4]);
    check_frobenius(f, c[5], c[6]);
);}
print("VERIFIED SEVEN RATIONAL NERON-SEVERI RANKS");

\\ ---------------------------------------------------------------------------
\\ Length six: the cubics a V(V+4)(V+6) = b U(U+4)(U+6), with O = (0,0).

\\ Lines V = tU through O meet the cubic again where
\\ (a t^3 - b) U^2 + 10 (a t^2 - b) U + 24 (a t - b) = 0, so
\\ s = 2 (a t^3 - b) U + 10 (a t^2 - b) satisfies s^2 = Delta(t). The tangent
\\ at O has slope t0 = b/a, and O goes to (t0, q) with q = 10 (a t0^2 - b).
\\ Connell's transformation sends (tau, s) = (0, q), tau = t - t0, to infinity
\\ [Connell, Elliptic curve handbook, Prop. 1.2.1].
connell(a, b) = {
    my(Delta = 100*(a*t^2-b)^2 - 96*(a*t^3-b)*(a*t-b), t0 = b/a, q = 10*(a*t0^2-b));
    my(Q = subst(Delta, t, t0 + tau));
    require(poldegree(Q, tau) == 4 && polcoef(Q, 0, tau) == q^2 && q != 0, "O does not lie over tau = 0");
    my(A = polcoef(Q, 4, tau), B = polcoef(Q, 3, tau), C = polcoef(Q, 2, tau), D = polcoef(Q, 1, tau));
    my(a1 = D/q, a2 = C - D^2/(4*q^2), a3 = 2*q*B, a4 = -4*q^2*A);
    [t0, Q, [a1, a2, a3, a4, a2*a4],
     (2*q*(s + q) + D*tau)/tau^2,
     (4*q^2*(s + q) + 2*q*(D*tau + C*tau^2) - D^2*tau^2/(2*q))/tau^3];
};
\\ Reduce a rational function of tau and s modulo s^2 - Q(tau).
fn_reduce(e, Q) = {
    my(m = s^2 - Q);
    lift(Mod(numerator(e), m)*Mod(denominator(e), m)^-1);
};

\\ Minimal models, bases and Q_infinity as polynomials in rho = (b/a)^(1/3).
{models = [
    [1, 2, [-1,-65,261], [[13,-38],[-4,21],[-1,-18]], [6,12,17], [-60,-60,-90]],
    [2, 5, [1,-1633,32963], [[-7,210],[23,-90],[839/25,16338/125]], [24,60,83], [-600,-600,-1050]],
    [1, 5, [-1,-408,6912], [[12,-60],[-18,-90],[-3,-90]], [6,30,42], [-150,-150,-450]],
    [1, 10, [1,-1633,97763], [[-13,342],[14,279],[-37,-330]], [6,60,83], [-300,-300,-1650]]
];}

bitlength(n) = #binary(n);
\\ Bezout identities of degree seven bound |h_x(2P) - 4 h_x(P)| by q log 2.
duplication_exponent(E) = {
    my(f = x^4 - E.b4*x^2 - 2*E.b6*x - E.b8, g = 4*x^3 + E.b2*x^2 + 2*E.b4*x + E.b6);
    my(basis = concat(vector(4, i, x^(i-1)*f), vector(4, i, x^(i-1)*g)));
    my(A = matrix(8, 8, i, j, polcoef(basis[i], j-1)), AI = A^-1);
    my(ends = [AI[1,], AI[8,]], d = lcm(concat(apply(e -> apply(denominator, e), ends))));
    my(bezout = vecmax(apply(e -> d*vecsum(apply(abs, e)), ends)));
    my(upper = vecmax(apply(h -> vecsum(apply(abs, Vec(h))), [f, g])));
    bitlength(max(bezout, upper));
};
scaled_height(E, P, j) = {
    my(X = ellmul(E, P, 2^j)[1]);
    (bitlength(max(abs(numerator(X)), denominator(X))) - 1)/4^j;
};
\\ With W = 1 and 0 < V < 4U each scaled term is at most its weight times U^2.
weighted_sum(P, d) = sum(i = 0, 2, sum(j = 0, 2 - i, abs(d*polcoef(polcoef(P, i, u), j, v))*4^j));

check_model(model) = {
    my(a = model[1], b = model[2], inv = model[3], pts = model[4], inf_x = model[5], inf_y = model[6]);
    my(cd = connell(a, b), t0 = cd[1], Q = cd[2], ainv = cd[3], xC = cd[4], yC = cd[5]);
    \\ Connell's map lands on the Weierstrass curve.
    my(W = yC^2 + ainv[1]*xC*yC + ainv[3]*yC - (xC^3 + ainv[2]*xC^2 + ainv[4]*xC + ainv[5]));
    require(fn_reduce(W, Q) == 0, "Connell's map does not land on the curve");
    my(ch, E = ellminimalmodel(ellinit(ainv), &ch));
    require(E[1..5] == [0, inv[1], 0, inv[2], inv[3]] && E.disc < 0, "unexpected minimal model");
    my(cu = ch[1], cr = ch[2], cs = ch[3], ct = ch[4]);
    my(Xts = (xC - cr)/cu^2, Yts = (yC - cs*(xC - cr) - ct)/cu^3);
    \\ U and V as functions on the quartic; the map is birational.
    my(T = t0 + tau, Ufn = (s - 10*(a*T^2 - b))/(2*(a*T^3 - b)), Vfn = T*Ufn);
    require(fn_reduce(a*Vfn*(Vfn+4)*(Vfn+6) - b*Ufn*(Ufn+4)*(Ufn+6), Q) == 0, "inverse map is not on the cubic");
    \\ x = N/den with den = U(bU - aV) and N quadratic. Solve for N by
    \\ sampling tau, then check the identity exactly in the function field.
    my(mons = [1, u, v, u^2, u*v, v^2], den = u*(b*u - a*v));
    my(red(e) = fn_reduce(e, Q), fn(m) = subst(subst(m, u, Ufn), v, Vfn));
    my(parts = apply(m -> red(fn(m)), mons), target = red(Xts*fn(den)));
    my(sample(e, tv) = [polcoef(e, 0, s), polcoef(e, 1, s)]);
    my(rows = [], rhs = []);
    for(k = 1, 6,
        my(tv = k/7 + 3/11);
        rows = concat(rows, [apply(e -> subst(polcoef(e, 0, s), tau, tv), parts), apply(e -> subst(polcoef(e, 1, s), tau, tv), parts)]);
        rhs = concat(rhs, [subst(polcoef(target, 0, s), tau, tv), subst(polcoef(target, 1, s), tau, tv)]));
    my(M = Mat(apply(r -> r~, rows))~, c = matinverseimage(M, rhs~));
    require(#c == 6, "no quadratic form for x");
    my(N = sum(j = 1, 6, c[j]*mons[j]));
    require(red(fn(N) - Xts*fn(den)) == 0, "x is not N/den on the cubic");
    \\ Q_infinity: the branch V/U -> rho goes to (t, s) = (rho, 10(b - a rho^2)).
    my(K = nfinit(y^3 - b*a^2), rho = Mod(y, K.pol)/a, at_inf(e) = subst(subst(e, s, 10*(b - a*rho^2)), tau, rho - t0));
    my(ix = at_inf(Xts), iy = at_inf(Yts));
    require(ix == inf_x[1]*rho^2 + inf_x[2]*rho + inf_x[3], "unexpected x(Q_infinity)");
    my(target_y = inf_y[1]*rho^2 + inf_y[2]*rho + inf_y[3], sign_y = if(iy == target_y, 1, if(iy == -target_y, -1, 0)));
    require(sign_y, "unexpected y(Q_infinity)");
    \\ The invariant differential dx/(2y) equals 2 dU/(a G'(V)) at (-4,-6).
    my(sU = 2*(a*(v/u)^3 - b)*u + 10*(a*(v/u)^2 - b), Xuv = subst(subst(Xts, s, sU), tau, v/u - t0));
    my(Yuv = sign_y*subst(subst(Yts, s, sU), tau, v/u - t0), slope = -2*b/(3*a));
    my(at_pt(e) = subst(subst(e, u, -4), v, -6));
    require(12*a*at_pt(deriv(Xuv, u) + slope*deriv(Xuv, v))/(2*at_pt(Yuv)) == 2, "unexpected differential constant");
    \\ The constant H for the quadratic forms N and den.
    my(d = lcm(concat(apply(denominator, Vec(c)), [1])), H = max(weighted_sum(N, d), weighted_sum(den, d)));
    require(H <= 90618, "H exceeds the bound used in the paper");
    printf("MAP %d %d H=%d\n", a, b, H);

    \\ The listed points generate the Mordell-Weil group.
    foreach(pts, P, require(ellisoncurve(E, P), "basis point not on the curve"));
    require(elltors(E)[1] == 1, "nontrivial torsion");
    my(rk = ellrank(E, 0, pts));
    require(rk[1] == 3 && rk[2] == 3, "rank is not certified to be three");
    my(qd = duplication_exponent(E));
    require(qd <= 60, "q exceeds the bound used in the paper");
    \\ PARI's height is lim 4^-n h_x(2^n P), as a check at the first point shows.
    \\ scaled_height uses base-two logarithms.
    require(abs(ellheight(E, pts[1])/log(2) - scaled_height(E, pts[1], 8)) < (1 + qd/3)/4^8, "height normalisation");
    \\ A nontorsion point of height below 1 has h_x < 1 + (q/3) log 2.
    my(bound = ceil(exp(1 + qd/3*log(2))), found = select(P -> #P == 2, ellratpoints(E, bound)));
    my(lambda = vecmin(concat([1], apply(P -> ellheight(E, P), found))));
    my(detG = matdet(ellheightmatrix(E, pts)));
    require(detG > 0, "basis points are dependent");
    \\ Hermite: the index I satisfies I^2 <= det(G) gamma_3^3 / lambda^3, gamma_3^3 = 2.
    my(index_bound = floor(sqrt(detG*2/lambda^3)) + 1, Wsat = ellsaturation(E, pts, index_bound + 1));
    require(abs(matdet(ellheightmatrix(E, Wsat)) - detG) < 1e-20*detG, "the basis is not saturated");
    printf("MORDELL-WEIL %d %d: search to %d, lambda > %.4f, index < %d, saturated\n", a, b, bound, lambda, index_bound);

    \\ The height pairing on the basis exceeds 1/100 in units of log 2.
    my(j = 5, vals = apply(P -> scaled_height(E, P, j), pts));
    my(h = matrix(3, 3, i, k, if(i == k, vals[i], (scaled_height(E, elladd(E, pts[i], pts[k]), j) - vals[i] - vals[k])/2)));
    my(corrected = h - (4*(1 + qd/3)/4^j + 1/100)*matid(3));
    require(vecmin(vector(3, i, matdet(corrected[1..i, 1..i]))) > 0, "height pairing bound failed");
    printf("EXACT HEIGHT %d %d q=%d\n", a, b, qd);
};
foreach(models, model, check_model(model));
print("VERIFIED SEVEN GENUS-TWO RANK LOWER BOUNDS AND FOUR CUBIC GROUPS");
