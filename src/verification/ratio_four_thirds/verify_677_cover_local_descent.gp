\\ Run with PARI/GP 2.17.4 or later.
\\ The 42-dimensional ambient space is proved in verify_677_cover_class_group.gp.
default(recover, 0); \\ A failed check stops gp with exit status 1.

require(ok, message) = if(!ok, error(message));

bad = [2, 3, 5, 7, 181];
division_polynomial = z^18+136*z^16+6256*z^14+156256*z^12+1879216*z^10 \
    +2567680*z^8-100887740*z^6+214984000*z^4+13398400*z^2+72000;
L = bnfinit(division_polynomial, 1);
SL = concat(apply(p -> idealprimedec(L, p), bad));
units = bnfunits(L, SL)[1];
require(#SL == 33 && #units == 42, "unexpected ambient dimension");

\\ Reduce the compact exponents modulo squares before expanding the generators.
squareclass_representative(factorization) = {
    my(exponents = lift(Mod(factorization[,2], 2)));
    nfbasistoalg(L, nffactorback(L, factorization[,1], exponents));
};
B = apply(squareclass_representative, units);
{for(i = 1, #B,
    my(factors = idealfactor(L, B[i]));
    for(j = 1, matsize(factors)[1],
        require(setsearch(bad, factors[j,1].p) || factors[j,2] % 2 == 0,
            "square-class representative has odd valuation outside the support");
    );
);}

\\ The S-units come from a computation that assumes GRH. Their square classes
\\ are independent by valuation parities on SL and quadratic characters at
\\ primes over 11 to 29, so they span the 42-dimensional L(S,2) unconditionally.
independence_rows = apply(P -> apply(b -> idealval(L, b, P) % 2, B), SL);
{foreach([11, 13, 17, 19, 23, 29], p,
    foreach(idealprimedec(L, p), P,
        independence_rows = concat(independence_rows, [apply(b -> !nfislocalpower(L, P, b, 2), B)])));}
require(matrank(Mod(Mat(apply(v -> v~, independence_rows))~, 2)) == 42, "generators are dependent");
print("Verified 42 independent square classes spanning L(S,2).");

sextic = 25*(3*x^3-4)^2-16*(3*x^5-4)*(3*x-4);
reduced = polredabs(9^6*subst(sextic, x, y/9)/81, 1);
K = nfinit(reduced[1]);
r = reduced[2]/9;
s = (27*r^3+32*r^2-56*r-4)/(20*r^2-8*r-16);
require(s^2 == -5 && subst(sextic, x, r) == 0, "wrong sextic embedding");
h = x^3+(32+20*s)/27*x^2+(-56-8*s)/27*x+(-4-16*s)/27;
t0 = 18/17;
twist = (t0-r)*subst(h, x, t0);
hr = subst(h, x, r);
x_scale = twist*hr;
{E = ellinit([0, twist*subst(deriv(h,x),x,r), 0,
    twist^2*hr*subst(deriv(deriv(h,x),x),x,r)/2, twist^3*hr^2], K);}
require(Set(apply(pr -> pr.p, ellglobalred(E)[4][,1])) == bad, "wrong bad primes");

\\ Two points give independent classes modulo 3 at the degree-one primes over 29.
P = [x_scale/(t0-r), twist*x_scale/(t0-r)^2];
qx = x_scale/(6-r);
require(nfeltissquare(K, qx^3+E.a2*qx^2+E.a4*qx+E.a6, &qy), "no point at t=6");
Q = [qx, nfbasistoalg(K, qy)];
require(ellisoncurve(E, P) && ellisoncurve(E, Q), "wrong global points");
reduce_element(a, pr, residue_map) = {
    nfmodpr(K, idealchinese(K, Mat([pr,1]), [a]), residue_map);
};
reduced_curve(pr, residue_map) = {
    ellinit(apply(a -> reduce_element(a, pr, residue_map), E[1..5]));
};
reduced_point(point, pr, residue_map) = {
    if(idealval(K, point[1], pr) < 0, [0], apply(a -> reduce_element(a, pr, residue_map), point));
};
third_row(pr) = {
    my(residue_map = nfmodprinit(K, pr));
    my(curve = reduced_curve(pr, residue_map), order = ellcard(curve));
    require(order == 24 || order == 30, "unexpected size of the reduction at 29");
    my(p = ellmul(curve, reduced_point(P, pr, residue_map), order/3));
    my(q = ellmul(curve, reduced_point(Q, pr, residue_map), order/3));
    require(p != [0], "known point has trivial 3-primary reduction");
    for(i = 0, 2, if(ellmul(curve, p, i) == q, return([1,i])));
    error("wrong 3-primary reduction");
};
prime43 = select(pr -> pr.f == 1, idealprimedec(K, 43))[1];
require(ellcard(reduced_curve(prime43, nfmodprinit(K, prime43))) == 55, "3-torsion test failed");
rows29 = apply(third_row, select(pr -> pr.f == 1, idealprimedec(K, 29)));
require(matrank(Mod(Mat(apply(row -> row~, rows29)), 3)) == 2, "points are dependent modulo 3");
print("Verified rank at least two.");

base_embedding = nfisincl(K.pol, L.pol, 1);
require(base_embedding != 0, "division field does not contain the base field");
embed(a) = subst(lift(a), y, Mod(base_embedding, L.pol));
other_roots = nfroots(L, Polrev(apply(embed, Vecrev(h)), x));
require(#other_roots == 1, "unexpected roots of the division polynomial");
other_root = other_roots[1];
division_root = embed(x_scale)/(other_root-embed(r));
{require(division_root^3+embed(E.a2)*division_root^2+embed(E.a4)*division_root
    +embed(E.a6) == 0, "wrong image of the division root");}

\\ Relative norms via multiplication in the K-basis 1,z,z^2 of L.
coordinates(a) = Vec(lift(a), -18)~;
absolute_generator = Mod(z, L.pol);
embedded_generator = embed(Mod(y, K.pol));
{change_basis = Mat(concat(vector(3, i, vector(6, j,
    coordinates(absolute_generator^(i-1)*embedded_generator^(j-1))))));}
inverse_basis = change_basis^-1;
relative_coordinates(a) = {
    my(v = inverse_basis*coordinates(a));
    vector(3, i, Mod(Polrev(vector(6, j, v[6*(i-1)+j]), y), K.pol))~;
};
relative_norm(a) = matdet(Mat(vector(3, i, relative_coordinates(a*absolute_generator^(i-1)))));
require(relative_norm(embedded_generator) == Mod(y, K.pol)^3, "wrong base norm");
require(relative_norm(division_root) == -E.a6, "wrong division-root norm");
norms = apply(relative_norm, B);

valuation_rows(nf, elements, places) = {
    matrix(#places, #elements, i, j, idealval(nf, elements[j], places[i]) % 2);
};
unramified_rows(nf, elements, p) = {
    my(places = idealprimedec(nf, p));
    matrix(#places, #elements, i, j, 1-nfislocalpower(nf, places[i], elements[j], 2));
};
SK = concat(apply(p -> idealprimedec(K, p), bad));
require(#SK == 15, "wrong number of base-field places in the support");
norm_rows = Mod(valuation_rows(K, norms, SK), 2);
basis_rows = Mod(valuation_rows(L, B, SL), 2);
{forprime(p = 11, 103,
    if(setsearch(bad, p), next);
    norm_rows = matconcat([norm_rows; Mod(unramified_rows(K, norms, p), 2)]);
    basis_rows = matconcat([basis_rows; Mod(unramified_rows(L, B, p), 2)]);
    if(matrank(norm_rows) == 18 && matrank(basis_rows) == 42, break);
);}
require(matrank(basis_rows) == 42 && matrank(norm_rows) == 18, "incomplete basis or norm test");

\\ Square classes consist of valuation parity and unit-group logarithms
\\ modulo the prime at odd places and modulo its (2e+1)-st power at 2.
local_data(nf, pr) = {
    my(e = pr.e, depth = if(pr.p == 2, 2*e+1, 1));
    my(uniformizer = nfbasistoalg(nf, idealappr(nf, Mat([pr,1]))));
    my(unit_group = idealstar(nf, Mat([pr,depth]), 1));
    require(idealval(nf, uniformizer, pr) == 1, "not a uniformizer");
    [pr, uniformizer, unit_group, select(i -> unit_group.cyc[i] % 2 == 0, [1..#unit_group.cyc])];
};
local_squareclass(nf, data, a) = {
    my(v = idealval(nf, a, data[1]));
    my(unit = nfeltdiv(nf, a, nfeltpow(nf, data[2], v)));
    my(c = ideallog(nf, unit, data[3]));
    concat([v % 2], apply(i -> c[i] % 2, data[4]));
};
places_above(pr) = {
    my(generator = embed(nfbasistoalg(K, pr[2])));
    select(w -> w.p == pr.p && idealval(L, generator, w) > 0, SL);
};
local_vector(data, a) = Mod(concat(apply(d -> local_squareclass(L, d, a), data))~, 2);
rel_degree_check(pr, above) = sum(i = 1, #above, above[i][3]*above[i][4]) == 3*pr[3]*pr[4];
completed_square(model) = {
    x^3+(model.a2+model.a1^2/4)*x^2+(model.a4+model.a1*model.a3/2)*x+model.a6+model.a3^2/4;
};
integral_scale(pol, pr) = {
    my(bounds = vector(3, i,
        if(polcoef(pol, i-1) == 0, 0, idealval(K, polcoef(pol, i-1), pr)\(8-2*i))));
    min(0, vecmin(bounds));
};
reduce_polynomial(pol, pr, residue_map) = {
    Polrev(apply(a -> reduce_element(a, pr, residue_map), Vecrev(pol)), x);
};

original_polynomial = completed_square(E);
known_x = [x_scale/(t0-r), x_scale/(6-r)];
integer_basis = vector(poldegree(K.pol), i, Mod(K.zk[i], K.pol));
local_constraints(pr) = {
    my(above = places_above(pr), data = apply(w -> local_data(L,w), above));
    require(rel_degree_check(pr, above), "missing local factors of the division field");
    my(target = #above-1+if(pr.p == 2, pr.e*pr.f, 0));
    my(base_data = local_data(K, pr), uniformizer = base_data[2]);
    my(change = elllocalred(E, pr)[3]);
    if(pr.p != 2,
        my(local_pol = completed_square(ellchangecurve(E, change)));
        change[1] *= uniformizer^integral_scale(local_pol, pr);
    );
    my(residue_map = nfmodprinit(K, pr), centers = [0]);
    if(pr.p != 2,
        my(local_pol = completed_square(ellchangecurve(E, change)));
        my(roots = polrootsmod(reduce_polynomial(local_pol, pr, residue_map)));
        centers = concat(centers, apply(u -> nfmodprlift(K, u, residue_map), roots));
    );
    my(image = [], abscissa, jitter, offset, candidate, value, column);
    for(j = 1, if(pr.p == 2, 5000, 2000),
        if(#image == target, break);
        if(j <= #known_x,
            abscissa = known_x[j],
            jitter = sum(k = 1, #integer_basis, random(pr.p)*integer_basis[k]);
            offset = (j % 12)\2-1;
            candidate = if(j % 4 == 0, ((1+uniformizer*jitter)*uniformizer^(1+j%8))^-2,
                centers[1+random(#centers)]+jitter*uniformizer^offset);
            abscissa = change[2]+change[1]^2*candidate;
        );
        value = subst(original_polynomial, x, abscissa);
        if(value == 0 || vecsum(local_squareclass(K, base_data, value)) != 0, next);
        column = local_vector(data, embed(abscissa)-division_root);
        if(matrank(Mat(concat(image,[column]))) > #image, image = concat(image,[column]));
    );
    require(#image == target, "local search did not produce a basis of the required dimension");
    my(restriction = Mat(apply(a -> local_vector(data,a), B)));
    if(#image == 0, restriction, matker(Mat(image)~)~*restriction);
};

setrand(677);
conditions = norm_rows;
{for(i = 1, #bad,
    my(places = idealprimedec(K, bad[i]));
    for(j = 1, #places, conditions = matconcat([conditions;local_constraints(places[j])]));
    print("Rank upper bound through ", bad[i], " is ", #B-matrank(conditions));
);}
selmer_space = matker(conditions);
require(matsize(selmer_space) == [42,4], "unexpected Selmer dimension");

\\ The two allowed rational t classes modulo 8 have a common local image.
dyadic_place = idealprimedec(K, 2)[1];
dyadic_above = places_above(dyadic_place);
dyadic_data = apply(w -> local_data(L, w), dyadic_above);
dyadic_restriction = Mat(apply(a -> local_vector(dyadic_data, a), B))*selmer_space;
require(matrank(dyadic_restriction) == 4, "dyadic restriction is not injective");

kummer_value(t) = embed(x_scale/(t-r))-division_root;
point_class = local_vector(dyadic_data, kummer_value(t0));
require(vecsum(lift(point_class)) > 0, "known point has trivial dyadic class");
{forstep(t = 2, 6, 4,
    for(j = 1, #dyadic_above,
        my(w = dyadic_above[j], e = w.e);
        require(idealval(L, embed(t-r), w) < e && idealval(L, t-other_root, w) < e,
            "dyadic Kummer class is not certified constant on the disk");
    );
    require(local_vector(dyadic_data, kummer_value(t)) == point_class, "dyadic class differs from known point");
);}

\\ Halve P-Q by solving the duplication equation on abscissae.
difference = ellsub(E, P, Q);
duplication = ellxn(E, 2, x);
half_abscissae = nfroots(K, duplication[1]-difference[1]*duplication[2]);
require(#half_abscissae == 1, "unexpected number of halves of the known point difference");
half_x = half_abscissae[1];
require(nfeltissquare(K, subst(original_polynomial, x, half_x), &half_y), "no ordinate for the half point");
R = [half_x, nfbasistoalg(K, half_y)];
if(ellmul(E, R, 2) != difference, R = ellneg(E, R));
require(ellmul(E, R, 2) == difference, "wrong half point");
half_class = local_vector(dyadic_data, embed(half_x)-division_root);
require(matrank(Mat([point_class, half_class])) == 2, "known subgroup is not 2-saturated");

print("Verified rank between two and four and one possible doubling coset at ratio 4/3.");
print("Verified a 2-saturated subgroup generated by two independent points.");
