\\ Load after verify_677_ratio_three_local.gp. All local scalars carry a
\\ center, an absolute precision, and a lower bound on their valuation.

dy_v(a) = if(a == 0,oo,idealval(dy_field,a,dy_place));

dy_mod_coordinate(c,k) = {
    if(c == 0, return(0));
    my(d = max(0,-valuation(c,2)));
    if(k+d <= 0, return(0));
    my(q = c*2^d, m = 2^(k+d));
    lift(Mod(numerator(q),m)/denominator(q))/2^d;
};

dy_mod(a,k) = {
    if(a == 0, return(0));
    nfbasistoalg(dy_field,apply(c -> dy_mod_coordinate(c,k),nfalgtobasis(dy_field,a)));
};

dy_ball(a, precision=oo) = {
    if(precision != oo, a = dy_mod(a,ceil(precision/2)));
    [a,precision,min(dy_v(a),precision)];
};

dy_nonzero(a) = a[3] < a[2];
dy_neg(a) = [-a[1],a[2],a[3]];
dy_add(a,b) = dy_ball(a[1]+b[1],min(a[2],b[2]));
dy_sub(a,b) = dy_add(a,dy_neg(b));
dy_bound_add(a,b) = if(a==oo || b==oo,oo,a+b);
dy_mul(a,b) = dy_ball(a[1]*b[1],min(dy_bound_add(a[2],b[3]),dy_bound_add(b[2],a[3])));
dy_inv(a) = {
    require(dy_nonzero(a),"division by a locally uncertified value");
    dy_ball(1/a[1],dy_bound_add(a[2],-2*a[3]));
};
dy_div(a,b) = dy_mul(a,dy_inv(b));
dy_pow(a,n) = {
    my(result = dy_ball(1));
    for(i=1,n, result = dy_mul(result,a));
    result;
};

dy_bits(a) = {
    require(dy_nonzero(a) && a[2]>a[3]+4,"insufficient square-class precision");
    my(c = ideallog(dy_field,a[1]/dy_pi^a[3],dy_units));
    concat([a[3]%2],Vec(c%2));
};

dy_sqrt(a) = {
    require(vecsum(dy_bits(a)) == 0,"expected a dyadic square");
    my(v = a[3], unit = dy_mod(a[1]/dy_pi^v,100));
    my(log = ideallog(dy_field,unit,dy_units));
    my(root = prod(i=1,#log,nfbasistoalg(dy_field,dy_units.gen[i])^(log[i]/2)));
    require(dy_v(root^2-unit)>4,"invalid square-root seed");
    while(dy_v(root^2-unit)<200,
        root = dy_mod((root+unit/root)/2,100);
    );
    root *= dy_pi^(v/2);
    my(error = min(a[2],dy_v(root^2-a[1])), derivative = dy_v(2*root));
    require(error>2*derivative,"insufficient Hensel precision for a square root");
    dy_ball(root,dy_bound_add(error,-derivative));
};

dy_coeff(a,i) = if(i<=#a,a[i],dy_ball(0));

dy_poly_add(a,b) = vector(max(#a,#b),i,dy_add(dy_coeff(a,i),dy_coeff(b,i)));
dy_poly_sub(a,b) = dy_poly_add(a,apply(dy_neg,b));
dy_poly_scale(a,b) = apply(c -> dy_mul(c,b),a);

dy_poly_mul(a,b) = {
    my(result = vector(#a+#b-1,i,dy_ball(0)));
    for(i=1,#a,for(j=1,#b,
        result[i+j-1] = dy_add(result[i+j-1],dy_mul(a[i],b[j]));
    ));
    result;
};

dy_eval(a,t) = {
    my(result = dy_ball(0));
    forstep(i=#a,1,-1, result = dy_add(dy_mul(result,t),a[i]));
    result;
};

dy_divrem(a,b) = {
    my(result = vector(max(0,#a-#b+1),i,dy_ball(0)), inverse = dy_inv(b[#b]));
    forstep(i=#result,1,-1,
        result[i] = dy_mul(a[i+#b-1],inverse);
        for(j=1,#b-1, a[i+j-1] = dy_sub(a[i+j-1],dy_mul(result[i],b[j])));
    );
    [result,vector(#b-1,i,dy_coeff(a,i))];
};

dy_rem(a,b) = dy_divrem(a,b)[2];
dy_from_poly(a) = vector(max(1,poldegree(a)+1),i,dy_ball(polcoef(a,i-1)));

dy_root(seed, f) = {
    my(r = seed, derivative = deriv(f,y));
    while(dy_v(subst(f,y,r))<210,
        r = dy_mod(r-subst(f,y,r)/subst(derivative,y,r),105);
    );
    my(v = dy_v(subst(f,y,r)), d = dy_v(subst(derivative,y,r)));
    require(v>2*d && v-d>=50 && dy_v(seed-r)>=50,"root left its certified Hensel disk");
    dy_ball(r,v-d);
};

dy_lagrange(roots,i) = {
    my(numerator = [dy_ball(1)], denominator = dy_ball(1));
    for(j=1,#roots,
        if(j==i,next);
        numerator = dy_poly_mul(numerator,[dy_neg(roots[j]),dy_ball(1)]);
        denominator = dy_mul(denominator,dy_sub(roots[i],roots[j]));
    );
    dy_poly_scale(numerator,dy_inv(denominator));
};

dy_quadratic_norm(U,T) = {
    my([a,b] = dy_rem(T,U));
    dy_add(dy_sub(dy_pow(a,2),dy_mul(dy_mul(a,b),U[2])),dy_mul(dy_pow(b,2),U[1]));
};

dy_half(U,V,model,roots,lagrange) = {
    require(#U==3 && dy_nonzero(dy_sub(dy_pow(U[2],2),dy_mul(dy_ball(4),U[1]))),
        "expected two distinct abscissae");
    my(pieces = apply(t -> dy_sqrt(dy_eval(U,t)),roots));
    for(mask=0,15,
        my(w = [dy_ball(0)]);
        for(i=1,5,
            my(c = if(bittest(mask,i-1),dy_neg(pieces[i]),pieces[i]));
            w = dy_poly_add(w,dy_poly_scale(lagrange[i],c));
        );
        my(cols = vector(3,i,dy_rem(concat(vector(i-1,j,dy_ball(0)),w),model)));
        my(a = cols[1][5], b = cols[2][5], c = cols[1][4], d = cols[2][4]);
        my(v = dy_neg(cols[3][5]), u = dy_sub(dy_ball(1),cols[3][4]));
        my(det = dy_sub(dy_mul(a,d),dy_mul(b,c)));
        if(!dy_nonzero(det),next);
        my(A = [dy_div(dy_sub(dy_mul(v,d),dy_mul(b,u)),det),
            dy_div(dy_sub(dy_mul(a,u),dy_mul(v,c)),det),dy_ball(1)]);
        my(B = concat(dy_rem(dy_poly_mul(w,A),model)[1..3],[dy_ball(1)]));
        my(scale = dy_poly_sub(dy_poly_mul(B,B),dy_poly_mul(dy_poly_mul(A,A),U))[6]);
        if(!dy_nonzero(scale) || vecsum(dy_bits(scale)),next);
        my(T = dy_poly_scale(B,dy_sqrt(dy_inv(scale))));
        my(sign = dy_div(dy_quadratic_norm(U,T),dy_quadratic_norm(U,V)));
        if(dy_sub(sign,dy_ball(1))[3]>2,return(A));
        require(dy_add(sign,dy_ball(1))[3]>2,"insufficient tangent-sign precision");
    );
    error("could not certify a half on the dyadic model");
};

dy_subtract_point(D,P,model) = {
    my([U,V] = D, [t,y0] = P);
    my(slope = dy_div(dy_sub(dy_neg(y0),dy_eval(V,t)),dy_eval(U,t)));
    my(T = dy_poly_add(V,dy_poly_scale(U,slope)));
    my(composed = dy_poly_mul(U,[dy_neg(t),dy_ball(1)]));
    if(#composed==3,return([composed,T]));
    require(#composed==4,"unexpected Mumford degree");
    my(quotient = dy_divrem(dy_poly_sub(model,dy_poly_mul(T,T)),composed)[1]);
    [quotient,apply(dy_neg,dy_rem(T,quotient))];
};

\\ Exact Cantor arithmetic on an odd model over the global root field.
three_jadd(g,P,Q) = {
    my([U,V]=P,[S,T]=Q);
    if(poldegree(U)==0,return(Q));
    if(poldegree(S)==0,return(P));
    my([a,b,d]=gcdext(U,S),[s,t,e]=gcdext(d,V+T));
    my(lead=pollead(e));
    e/=lead; s/=lead; t/=lead;
    my(A=U*S/e^2, B=lift(Mod((s*a*U*T+s*b*S*V+t*(V*T+g))/e,A)));
    while(poldegree(A)>2,
        A=(g-B^2)/A; A/=pollead(A);
        B=lift(Mod(-B,A));
    );
    if(poldegree(A)==0,[1,0],[A,B]);
};

three_small_multiple(g,P,n) = {
    my(result=[1,0]);
    for(i=1,n,result=three_jadd(g,result,P));
    result;
};

dy_embed_polynomial(A,root) = {
    vector(max(1,poldegree(A)+1),i,
        my(c=polcoef(A,i-1));
        dy_eval(vector(max(1,poldegree(lift(c),y)+1),j,dy_ball(polcoef(lift(c),j-1,y))),root);
    );
};

{[dy_field,dy_place,seeds] = ratio_three_dyadic_seeds();
dy_pi = nfbasistoalg(dy_field,idealappr(dy_field,Mat([dy_place,1])));
require(dy_v(dy_pi)==1,"wrong uniformizer");
dy_units = idealstar(dy_field,Mat([dy_place,5]),2);
require(#select(n->n%2,dy_units.cyc)==0,"unexpected odd unit-group factor");
scaled = genus2_model(1,3)[2];
scaled_roots = apply(seed -> dy_root(seed,scaled),seeds);
t_roots = apply(r -> dy_div(r,dy_ball(3)),scaled_roots);
f = 25*(x^3-3)^2-16*(x^5-3)*(x-3);
root = t_roots[1];
leading_ball = dy_eval(dy_from_poly(deriv(f,x)),root);
model = concat(vector(5,i,
    my(j=7-i); dy_mul(dy_eval(dy_from_poly(derivn(f,j,x)/j!),root),dy_pow(leading_ball,j-2));
),[dy_ball(1)]);
roots = vector(5,i,dy_div(leading_ball,dy_sub(t_roots[i+1],root)));
lagrange = vector(5,i,dy_lagrange(roots,i));
derivative_model = vector(5,i,dy_mul(dy_ball(i),model[i+1]));
torsion = Mod(Mat(vector(4,i,concat(vector(5,j,
    dy_bits(if(i==j,dy_eval(derivative_model,roots[i]),dy_sub(roots[i],roots[j])))
))~)),2);
annihilator = matker(torsion~)~;

root_K = Mod(y,scaled)/3;
leading_K = subst(deriv(f,x),x,root_K);
curve_K = x^5+Polrev(vector(5,i,
    my(j=7-i); subst(derivn(f,j,x)/j!,x,root_K)*leading_K^(j-2);
),x);
base_K = [x,3*leading_K^2];
negative_K = [x,-3*leading_K^2];
infinity_K = three_jadd(curve_K,negative_K,negative_K);
t3 = certificates[2][5][3]/3;
require(issquare(subst(f,x,t3),&z3),"wrong rational point");
point_K = [x-leading_K/(t3-root_K),leading_K^2*z3/(t3-root_K)^3];
generator_K = three_jadd(curve_K,point_K,negative_K);

checked = 0;
for(c=0,3,forstep(b=1,3,2,
    my(D = three_jadd(curve_K,three_small_multiple(curve_K,generator_K,b),
        three_small_multiple(curve_K,infinity_K,c)));
    my(shifted = three_jadd(curve_K,D,base_K));
    my(coordinates = apply(A -> dy_embed_polynomial(A,scaled_roots[1]),shifted));
    for(u=0,15,
        if(u%2==0 && u!=0 && u%8!=4,next);
        my(t = 3+32*u, z = sqrt(subst(f,x,t)+O(2^100)));
        if(lift(z+O(2^5))!=120%32,z=-z);
        require(lift(z+O(2^5))==120%32,"wrong sign branch");
        my(difference = dy_sub(dy_ball(t),root));
        my(P = [dy_div(leading_ball,difference),
            dy_div(dy_mul(dy_pow(leading_ball,2),dy_ball(lift(z),2*padicprec(z,2))),
                dy_pow(difference,3))]);
        my([U,V] = dy_subtract_point(coordinates,P,model));
        my(A = dy_half(U,V,model,roots,lagrange));
        my(image = Mod(concat(apply(t -> dy_bits(dy_eval(A,t)),roots))~,2));
        require(annihilator*image != 0*(annihilator*image),"a dyadic difference is four-divisible");
        checked++;
    );
));
require(checked==88,"incomplete disk and coefficient enumeration");
print("Verified 88 dyadic exclusions. Length-five disjoint collisions cannot have product ratio 3.");}
