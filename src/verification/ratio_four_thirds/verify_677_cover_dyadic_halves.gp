\\ Run after verify_677_cover_local_descent.gp in the same PARI/GP session.
\\ Certify the finite halving calculations for the two rational-coordinate disks.
default(recover, 0); \\ A failed check stops gp with exit status 1.

pr = dyadic_place;
qs = dyadic_above;
{require(pr.e == 6 && pr.f == 1 && #qs == 2 && Set(apply(w -> [w.e,w.f], qs)) == [[6,1],[6,2]],
    "unexpected dyadic extensions");}
base_valuation(a) = idealval(K, a, pr);
local_change = elllocalred(E, pr)[3];
local_model = ellchangecurve(E, local_change);
require(vecmin(apply(base_valuation, local_model[1..5])) >= 0, "nonintegral local model");
require(base_valuation(local_model.a1) >= 3, "quadratic term of doubling is too large");

check_disk(c, center) = {
    my(cover_y = center[2]*(c-r)^2/x_scale, vr = base_valuation(c-r));
    require(base_valuation(-local_change[1]/(2*cover_y)) == -8, "unexpected differential valuation");
    for(i = 1, #qs,
        require(idealval(L, embed(c-r), qs[i]) < 6 && idealval(L, c-other_root, qs[i]) < 6,
            "a branch point is too close to the disk");
    );
    my(leading = 2*(base_valuation(center[2])+6-base_valuation(x_scale)+2*vr)-36);
    require(leading == 8 && base_valuation(local_change[1]) == 14, "unexpected abscissa valuation");
    require(vecmin(apply(base_valuation, [E.a2,center[1],local_change[2]])) > leading,
        "slope term does not dominate in the disk");
};
check_disk(t0, P);
check_disk(6, Q);

round_local(nf, place, a, depth) = {
    nfbasistoalg(nf, idealchinese(nf, Mat([place,depth]), [a]));
};
root_data(nf, place) = {
    my(e = place.e);
    [local_data(nf, place), idealstar(nf, Mat([place,2*e+1]), 2)];
};
root_approximation(nf, data, a, depth) = {
    my(place = data[1][1], uniformizer = data[1][2], group = data[2]);
    my(v = idealval(nf, a, place), e = place.e);
    require(v % 2 == 0, "odd valuation in local square root");
    my(unit = nfbasistoalg(nf, nfeltdiv(nf, a, nfeltpow(nf, uniformizer, v))));
    my(logs = ideallog(nf, unit, group), w = Mod(1,nf.pol), coordinate, order);
    for(i = 1, #logs,
        order = group.cyc[i];
        coordinate = logs[i] % order;
        if(coordinate % 2,
            require(order % 2, "unit is not a square");
            coordinate += order;
        );
        if(coordinate,
            w = round_local(nf, place, nfeltmul(nf,w,nfeltpow(nf,group.gen[i],coordinate/2)), 2*e+1);
        );
    );
    require(idealval(nf, w*w-unit, place) > 2*e, "unit square root failed Hensel's condition");
    while(idealval(nf, w*w-unit, place) < depth+2*e,
        w = round_local(nf, place, (w+unit/w)/2, depth+2*e);
    );
    w*nfbasistoalg(nf, nfeltpow(nf, uniformizer, v/2));
};
base_root_data = root_data(K, pr);
extension_root_data = apply(w -> root_data(L, w), qs);
root_depth = 180;
crt_modulus = Mat([qs~,vector(#qs,i,root_depth)~]);

difference_ball(t, center) = {
    my(a = x_scale/(t-r), denominator_x = a-center[1], f = subst(original_polynomial,x,a));
    my(b = root_approximation(K, base_root_data, f, root_depth));
    if(base_valuation(b-center[2]) < base_valuation(b+center[2]), b = -b);
    my(error_bound = base_valuation(b*b-f)-base_valuation(2*b));
    require(error_bound > base_valuation(2*b), "ordinate root did not lift");
    require(min(error_bound,base_valuation(b-center[2])) > base_valuation(center[2])+6,
        "approximation is on the wrong analytic branch");
    my(abscissa = (b+center[2])^2/denominator_x^2-E.a2-a-center[1]);
    [abscissa, error_bound+min(base_valuation(2*(b+center[2])),error_bound)-2*base_valuation(denominator_x)];
};
relative_trace(a) = {
    my(M = Mat(vector(3,i,relative_coordinates(a*absolute_generator^(i-1)))));
    sum(i = 1, 3, M[i,i]);
};
half_approximations(a) = {
    my(class_element = embed(a)-division_root);
    my(roots = vector(#qs,i,root_approximation(L,extension_root_data[i],class_element,root_depth)));
    my(u = nfbasistoalg(L,idealchinese(L,crt_modulus,roots)));
    my(v = nfbasistoalg(L,idealchinese(L,crt_modulus,[-roots[1],roots[2]])));
    apply(w -> a+(relative_trace(w)^2-relative_trace(w^2))/2, [u,v]);
};

squareclass_of_ball(ball) = {
    for(i = 1, #qs,
        require(ball[2] > idealval(L,embed(ball[1])-division_root,qs[i])+12,
            "Kummer class is not constant in the certified ball");
    );
    local_vector(dyadic_data,embed(ball[1])-division_root);
};
precision_bound(n, b) = if(b == 0, +oo, n+base_valuation(b));
root_ball(a, n, q) = {
    my(shifted = apply(pol -> subst(pol,x,x+q), duplication));
    my(f = shifted[1]-a*shifted[2], b = shifted[2], d = base_valuation(polcoef(f,1)));
    require(d != +oo && precision_bound(n,polcoef(b,1)) > d, "first derivative is not certified");
    my(h = min(140, min(base_valuation(polcoef(f,0)),precision_bound(n,polcoef(b,0)))-d));
    require(h > 0, "halving ball too wide");
    for(i = 2, 4,
        my(bound = min(base_valuation(polcoef(f,i)),precision_bound(n,polcoef(b,i))));
        require(bound == +oo || bound+(i-1)*h > d, "shifted polynomial does not satisfy Hensel's criterion");
    );
    squareclass_of_ball([q,h]);
    require(nfislocalpower(K,pr,subst(original_polynomial,x,q),2), "half ordinate is not locally square");
    [q,h];
};
half_balls(point) = {
    my(halves = apply(q -> root_ball(point[1],point[2],q),half_approximations(point[1])));
    require(base_valuation(halves[1][1]-halves[2][1]) < min(halves[1][2],halves[2][2]),
        "certified halves are not separated");
    halves;
};

coordinates_in_selmer(a) = lift(matinverseimage(dyadic_restriction,a));
known_coordinates = Mat(apply(coordinates_in_selmer,[point_class,half_class]));
terminal_class = [];
{for(i = 1, 2,
    my(c = [t0,6][i], center = [P,Q][i]);
    for(j = 3, 4,
        my(start = difference_ball(c+2^j,center));
        require(vecsum(lift(squareclass_of_ball(start))) == 0, "initial difference is not a double");
        my(halves = half_balls(start), classes = apply(squareclass_of_ball,halves));
        if(j == 4,
            my(zero = select(k -> vecsum(lift(classes[k])) == 0, [1,2]));
            require(#zero == 1 && #coordinates_in_selmer(classes[3-zero[1]]) == 0,
                "first halves should have classes zero and outside the Selmer image");
            halves = half_balls(halves[zero[1]]);
        );
        my(coords = select(v -> #v == 4, apply(a -> coordinates_in_selmer(squareclass_of_ball(a)), halves)));
        require(#coords == 1 && matrank(Mod(matconcat([known_coordinates,coords[1]]),2)) == 3,
            "terminal class does not lie outside the known subgroup");
        if(#terminal_class == 0, terminal_class = coords[1]);
        require(coords[1] == terminal_class, "terminal class varies between the four representatives");
    );
);}
print("Verified dyadic halving criterion. Any additional rational coordinate with t = 2 mod 4 requires rank at least three.");
