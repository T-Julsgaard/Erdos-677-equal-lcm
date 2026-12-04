\\ Run after the local descent, dyadic halving, and rank verifiers.
\\ Exclude all new rational cover coordinates congruent to 2 modulo 4.
default(recover, 0); \\ A failed check stops gp with exit status 1.

log_digits = 12;
log_modulus = 2^log_digits;
formal_logarithm = truncate(ellformallog(local_model,25,x)) + O(x^25);
formal_logarithm = truncate(formal_logarithm);

reduced_point_logarithm(pt) = {
    my(cur = ellchangepoint(pt,local_change), depth = 0, parameter);
    for(i = 0,8,
        require(cur != [0],"torsion point among the rank generators");
        if(base_valuation(cur[1]) < 0,
            parameter = -cur[1]/cur[2];
            depth = base_valuation(parameter);
            if(depth >= 10,break);
        );
        cur = ellmul(local_model,cur,2);
    );
    require(depth >= 10,"point did not enter the deep formal group");
    my(scale = 2^(depth\6), precision = depth+6*log_digits+6);
    my(approx = round_local(K,dyadic_place,parameter,precision));
    require(base_valuation(approx-parameter) >= precision,"formal parameter was not truncated correctly");
    Mod(nfalgtobasis(K,subst(formal_logarithm,x,approx)/scale),log_modulus);
};
log_matrix = Mat(apply(reduced_point_logarithm,odd_index_points));
cofactor(i,j) = {
    if(i == j,return(0));
    my(rows = select(k -> k!=i && k!=j,[1..6]), position = j-if(j>i,1,0));
    (-1)^(position+5)*matdet(lift(vecextract(log_matrix,rows,[1..4])));
};
annihilator = Mod(matrix(6,6,i,j,cofactor(i,j)),log_modulus);
require(annihilator*log_matrix == 0*log_matrix,"wrong annihilator");

log_coordinates(a) = {
    require(base_valuation(a)>=0,"nonintegral logarithm coefficient");
    Mod(nfalgtobasis(K,a),log_modulus);
};
cover_polynomial = twist*(x-r)*h;
series_order = 128;
inverse_square_root(f) = {
    my(v = vector(series_order+1), d = Vecrev(f,5));
    require(d[1] == 1,"wrong inverse square-root normalization");
    v[1] = 1;
    for(n = 1,series_order,
        v[n+1] = -sum(k=1,min(4,n),(2*n-k)*d[k+1]*v[n-k+1])/(2*n);
    );
    v;
};
surviving_residues(polynomials) = {
    my(residues = [1], modulus);
    for(m = 1,log_digits,
        modulus = 2^m;
        if(m>1,residues = concat(residues,apply(s -> s+2^(m-1),residues)));
        residues = select(s -> vecsum(apply(f -> if(lift(subst(f,x,s))%modulus!=0,1,0),polynomials))==0,residues);
        if(#residues==0,break);
    );
    residues;
};
{for(i = 1,2,
    my(center = [t0,6][i], pt = [P,Q][i]);
    my(cover_y = pt[2]*(center-r)^2/x_scale, tangent = -4*local_change[1]/cover_y);
    require(base_valuation(tangent)==10,"unexpected tangent valuation");
    my(tangent_image = lift(annihilator*log_coordinates(tangent)));
    my(d = vecmin(apply(a -> valuation(a,2),Vec(tangent_image))));
    require(d==2,"unexpected tangent determinant valuation");
    my(coefficients = inverse_square_root(subst(cover_polynomial,x,x+center)/subst(cover_polynomial,x,center)));
    for(j = 3,4,
        my(images = vector(#coefficients,k,
            annihilator*log_coordinates(tangent*coefficients[k]*2^(j*(k-1))/k)));
        my(polynomials = vector(6,k,Polrev(vector(#images,s,images[s][k]),x)));
        require(#surviving_residues(polynomials)==0,"a finite shell survived the logarithm test");
    );
    print("Verified the rational-coordinate disk centered at ",center);
);}

lift_polynomial(t) = (3*t^5-4)*x^2-5*(3*t^3-4)*x+4*(3*t-4);
require(lift_polynomial(t0)==(3*t0^5-4)*(x-289)*(x-578/383),"wrong lift at 18/17");
require(lift_polynomial(6)==(3*6^5-4)*(x-2/17)*(x-1/49),"wrong lift at 6");
require(t0*17==18 && 18-17<5,"wrong disjointness check for the integral lift");
print("Verified that length-five disjoint collisions cannot have product ratio 4/3.");
