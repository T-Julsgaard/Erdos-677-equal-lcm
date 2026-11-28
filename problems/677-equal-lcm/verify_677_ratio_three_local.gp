\\ Load after the genus-two rank and collision class verifiers.

polynomial_part_3(f, degree) = Polrev(vector(degree+1,i,polcoef(f,i-1)),x);
remainder_3(f, g) = divrem(f,g)[2];
coefficients_3(f, count) = vector(count,i,polcoef(f,i-1))~;

q3_square(value) = {
    my(v = valuation(value,3));
    require(nonzero_3(value), "need a nonzero 3-adic leading term");
    v%2 == 0 && lift(value/3^v+O(3)) == 1;
};

lower_valuation_3(value) = min(valuation(value,3),padicprec(value,3));
nonzero_3(value) = valuation(value,3) < padicprec(value,3);

factor_square_root_3(value, factor) = {
    my(w = remainder_3(value,factor));
    if(poldegree(factor) == 1,
        my(c = polcoef(w,0));
        return(if(q3_square(c),[1,sqrt(c)],[0,0]));
    );
    my(alpha = polcoef(factor,1), D = poldisc(factor));
    my(b = polcoef(w,1)/2, a = polcoef(w,0)-alpha*b);
    my(d = valuation(D,3), v = valuation(a,3), m = valuation(b,3));
    require(nonzero_3(D) && d%2 == 1, "expected a ramified quadratic factor");
    if(nonzero_3(b) && 2*m+d < 2*lower_valuation_3(a), return([0,0]));
    require(nonzero_3(a) && 2*v < 2*lower_valuation_3(b)+d, "ambiguous dominant term");
    \\ The normalized uniformizer has square D/3^(d-1).
    if(lift(a/(D/3^(d-1))^v+O(3)) != 1, return([0,0]));
    my(R = sqrt(a^2-D*b^2));
    if(lift(R/a+O(3)) != 1, R = -R);
    my(A, B);
    if(q3_square(a),
        A = sqrt((a+R)/2); B = b/(2*A);
    ,
        B = sqrt((a+R)/(2*D)); A = b/(2*B);
    );
    [1,A+B*(2*x+alpha)];
};

split_coordinates_3(f, factors) = {
    concat(apply(q -> Vec(coefficients_3(remainder_3(f,q),poldegree(q))), factors))~;
};

certified_factors_3(f) = {
    my(data = factorpadic(f,3,90), factors = Vec(data[,1]));
    require(apply(poldegree,factors) == [1,2,2] && Vec(data[,2]) == [1,1,1],
        "unexpected factor degrees");
    factors = apply(q -> x^poldegree(q)+polynomial_part_3(q/pollead(q),poldegree(q)-1), factors);
    my(error = f-prod(i=1,#factors,factors[i]), precision = 80);
    require(vecmin(apply(c -> lower_valuation_3(c), Vec(error,-6))) >= precision,
        "factorization precision failed");
    my(loss = 0);
    for(i=1,#factors,
        require(vecmin(apply(c -> lower_valuation_3(c),Vec(factors[i]))) >= 0,
            "factor coefficients must be integral");
        for(j=i+1,#factors,
            my(resultant = polresultant(factors[i],factors[j]));
            require(nonzero_3(resultant), "uncertain factor resultant");
            loss += valuation(resultant,3);
        );
    );
    require(2*loss < precision, "Hensel factorization condition failed");
    factors = apply(q -> x^poldegree(q)+Polrev(vector(poldegree(q),i,
        lift(polcoef(q,i-1))+O(3^(precision-loss))),x), factors);
    require(valuation(poldisc(factors[2]),3)%2 == 1 && valuation(poldisc(factors[3]),3)%2 == 1,
        "quadratic factors must remain irreducible");
    factors;
};

point_difference_3(P, Q) = {
    my(U = (x-P[1])*(x-Q[1]));
    my(V = (P[2]+Q[2])/(P[1]-Q[1])*(x-Q[1])-Q[2]);
    [U,V];
};

model_point_3(t, z, r, leading) = [leading/(t-r),leading^2*z/(t-r)^3];

half_polynomial_3(D, f, factors, crt_inverse) = {
    my([U,V] = D, roots = apply(q -> factor_square_root_3(U,q), factors));
    if(#select(c -> c[1] == 0, roots), return(0));
    for(mask = 0, 2^(#factors-1)-1,
        my(pieces = vector(#factors,j, (-1)^bittest(mask,j-1)*roots[j][2]));
        my(parts = concat(vector(#factors,j,Vec(coefficients_3(pieces[j],poldegree(factors[j])))))~);
        my(w = Polrev(Vec(crt_inverse*parts),x));
        my(columns = vector(3,k,remainder_3(w*x^(k-1),f)));
        my(M = matrix(2,2,i,j,polcoef(columns[j],5-i)));
        if(!nonzero_3(matdet(M)), next);
        my(b = [-polcoef(columns[3],4),1-polcoef(columns[3],3)]~);
        my(A = x^2+Polrev(Vec(M^-1*b),x));
        my(B = x^3+polynomial_part_3(remainder_3(w*A,f),2));
        my(c = polcoef(B^2-A^2*U,5));
        if(!nonzero_3(c) || !q3_square(1/c), next);
        my(tangent = sqrt(1/c)*B);
        my(sign_test = polresultant(U,tangent)/polresultant(U,V));
        require(nonzero_3(sign_test) && valuation(sign_test,3) == 0, "lost precision in the sign test");
        if(lift(sign_test+O(3)) != 1, next);
        if(!nonzero_3(polresultant(A,f)), next);
        return(A);
    );
    0;
};

is_local_double_3(value, factors) = {
    #select(q -> factor_square_root_3(value,q)[1] == 0, factors) == 0;
};

verify_ratio_three_dyadic_depth() = {
    my([scale,f] = genus2_model(1,3), reduced = polredabs(f,1));
    my(L = nfinit(reduced[1]), theta = reduced[2]);
    my(basis = apply(t -> t-theta,certificates[2][5]));
    my(primes = idealprimedec(L,2));
    require(Set(apply(pr -> [pr.e,pr.f],primes)) == [[2,1],[2,2]],"unexpected dyadic factor degrees");
    require(#select(pr -> nfislocalpower(L,pr,-1,2),primes) == 2,"missing dyadic quadratic subfield");
    my(places = apply(pr -> local_data(L,pr),primes));
    my(cache = Map(), allowed = vector(2^#basis), precision = 9);
    for(d = 0,1,
        my(disks = modular_slope_disks(1,3,2,d,precision));
        for(i = 1,#disks,
            my(value = if(disks[i][1] == 0,scale*disks[i][2]-theta,scale-theta*disks[i][2]));
            [cache,allowed] = match_disk(L,2,places,basis,[4],cache,allowed,value,precision);
        );
    );
    require(!allowed[5],"a shallow dyadic disk survived");
};

ratio_three_dyadic_seeds() = {
    my(field = nfinit(z^4-z^2+1), primes = idealprimedec(field,2));
    require(#primes == 1 && primes[1].e == 2 && primes[1].f == 2,"wrong dyadic splitting field");
    my(place = primes[1], scaled = genus2_model(1,3)[2]);
    my(data = [
        [13978592,0,0,28914545],[53130272,0,0,28914545],
        [20226080,-37433287,22535332,37813799],[46882784,-37433287,44573532,37813799],
        [42761412,-29675577,44573532,67489376],[24347452,-29675577,22535332,67489376]
    ]);
    my(seeds = apply(row -> Mod(Pol(row,z),field.pol),data));
    for(i=1,#seeds,
        my(v = idealval(field,subst(scaled,y,seeds[i]),place));
        my(d = idealval(field,subst(deriv(scaled,y),y,seeds[i]),place));
        require(v > 2*d && v-d >= 50,"invalid Hensel seed");
        for(j=i+1,#seeds,
            require(idealval(field,seeds[i]-seeds[j],place)<50,"overlapping root disks");
        );
    );
    [field,place,seeds];
};

{original = 25*(x^3-3)^2-16*(x^5-3)*(x-3);
reciprocal = 1+16*x-450*x^3+1296*x^5+6561*x^6;
require(x^6*subst(original,x,1/(3*x))*81 == reciprocal,
    "wrong reciprocal chart");
require(Mod(1,3)*reciprocal == Mod(1,3)*(1+x), "chart is not smooth as expected");
for(X=0,2,for(Y=0,2,
    if(compatible_defects(1,3,3,X,Y),
        require(X == 0 && Y != 0,"wrong 3-adic collision residue"));
));
precision_3 = 100;
local_root = select(r -> valuation(r,3)>0, polrootspadic(original/3,3,precision_3))[1];
require(valuation(local_root,3)>0 && subst(original/3,x,local_root)+O(3^precision_3)==0,
    "wrong root in the disk at zero");
branch_lift = select(r -> valuation(r,3)==0 && lift(r+O(3))==2,
    polrootspadic(reciprocal-9,3,precision_3))[1];
require(lift(branch_lift+O(3)) == 2 && subst(reciprocal-9,x,branch_lift)+O(3^precision_3)==0,
    "wrong lift of the third disk");
twisted = polynomial_part_3(x^6*subst(original,x,local_root+1/x),5);
leading = pollead(twisted);
monic = x^5+polynomial_part_3(leading^4*subst(twisted,x,x/leading),4);
factors = certified_factors_3(monic);
crt_inverse = Mat(vector(5,i,split_coordinates_3(x^(i-1),factors)))^-1;
point_at_infinity = [0,3*leading^2];
t = 1/(3*branch_lift);
targets = [point_at_infinity,[0,-3*leading^2],model_point_3(t,9*t^3,local_root,leading)];
points = vector(3,i,
    my(t=certificates[2][5][i]/3,z);
    require(issquare(subst(original,x,t),&z), "not a rational point");
    model_point_3(t,z,local_root,leading);
);
for(i=1,3,
    half = half_polynomial_3(point_difference_3(points[3],targets[i]),monic,factors,crt_inverse);
    require(half != 0 && is_local_double_3(half,factors),
        "could not certify a disk as four-divisible");
);
for(i=1,#factors,
    q = factors[i];
    torsion_class = (-1)^poldegree(q)*(q-divrem(monic,q)[1]);
    require(is_local_double_3(torsion_class,factors),
        "a local 2-torsion class is not a double");
);
U1 = point_difference_3(points[1],point_at_infinity)[1];
U2 = point_difference_3(points[2],point_at_infinity)[1];
for(i=1,3,
    require(!is_local_double_3([U1,U2,U1*U2][i],factors),
        "local classes are dependent");
);
origin = model_point_3(3,-120,local_root,leading);
half = half_polynomial_3(point_difference_3(origin,point_at_infinity),monic,factors,crt_inverse);
require(half != 0 && !is_local_double_3(half,factors), "the origin was not excluded modulo four");
print("Verified ratio-three coefficient residues mod 4: [0, 0, odd, arbitrary].");
verify_ratio_three_dyadic_depth();
dyadic_rhs = (subst(original,x,3+32*x)-subst(original,x,3))/512;
require(denominator(dyadic_rhs) == 1 && Mod(1,2)*dyadic_rhs == Mod(1,2)*x,
    "wrong dyadic chart");
print("Verified that the ratio-three dyadic slopes lie in eleven disks modulo 512.");
ratio_three_dyadic_seeds();
print("Verified six distinct dyadic branch-root disks.");}
