\\ Load after the genus-two rank and collision class verifiers.

read("verify_677_genus2_arithmetic.gp");

ratio_twelve_basis(f) = {
    my(entry=certificates[5]);
    require(entry[1..2]==[1,12] && #entry[5]==5,"wrong ratio-twelve rank certificate");
    jac_collision_basis(f,entry);
};

ratio_twelve_parities() = jac_parities([8,17],6);

ratio_twelve_disks_3(f,prec) = {
    my(chart=81*x^6*subst(f,x,1/(3*x)));
    require(denominator(Vec(chart))==1 && Mod(1,3)*chart==Mod(1,3)*(1+x),
        "wrong reciprocal chart");
    my(v=sqrt(subst(chart,x,3)+O(3^prec)));
    my(lifted=select(w->lift(w+O(3))==2,polrootspadic(chart-9,3,prec)));
    require(#lifted==1 && lower_valuation_3(subst(chart-9,x,lifted[1]))>=prec,
        "uncertified lift of the third 3-adic disk");
    \\ w=3 gives finite representatives of the two disks with w=0 mod 3.
    apply(P->my(t=1/(3*P[1]));[t,3*t^3*P[2]],[[3,v],[3,-v],[lifted[1],3]]);
};

ratio_twelve_kummer_3(q,factors) = Mod(concat(apply(f->ratio_twelve_bits_3(q,f),factors))~,2);
ratio_twelve_bits_3(value, f) = {
    my(w=remainder_3(value,f));
    if(poldegree(f)==1,
        my(c=polcoef(w,0),v=valuation(c,3));
        require(nonzero_3(c),"uncertain component");
        return([v%2,lift(c/3^v+O(3))==2]);
    );
    my(alpha=polcoef(f,1),D=poldisc(f),d=valuation(D,3));
    require(nonzero_3(D) && d%2==1,"expected ramified quadratic");
    my(b=polcoef(w,1)/2,a=polcoef(w,0)-alpha*b);
    my(v=lower_valuation_3(a),j=lower_valuation_3(b),uniformizer_square=D/3^(d-1));
    if(nonzero_3(b) && 2*j+d<2*v,
        my(k=2*j+d); return([1,lift(b*3^((d-1)/2)/uniformizer_square^((k-1)/2)+O(3))==2]));
    require(nonzero_3(a) && 2*v<2*j+d,"ambiguous component");
    [0,lift(a/uniformizer_square^v+O(3))==2];
};

ratio_twelve_classes_3(f) = {
    my(prec=100,[gK,base,gens]=ratio_twelve_basis(f));
    my(points=ratio_twelve_disks_3(f,prec));
    my(near_zero=select(r->valuation(r,3)>0,polrootspadic(f/3,3,prec)));
    require(#near_zero==1,"wrong root in the zero disk");
    my(r=near_zero[1],[g,l]=jac_monic_model(f,r));
    require(valuation(l,3)==1 && lower_valuation_3(subst(f/3,x,r))>=prec,
        "uncertified 3-adic branch root");
    my(factors=certified_factors_3(g,[1,2,2]));
    my(crt=Mat(vector(5,i,split_coordinates_3(x^(i-1),factors)))^-1);
    my(torsion=Mat(apply(q->ratio_twelve_kummer_3((-1)^poldegree(q)*(q-divrem(g,q)[1]),factors),factors)));
    my(proj=matker(torsion~)~);
    my(G=apply(D->jac_localize_divisor_3(D,r),gens));
    my(image=proj*Mat(apply(D->ratio_twelve_kummer_3((-1)^poldegree(D[1])*D[1],factors),G)));
    my(parities=ratio_twelve_parities(), higher=vector(64,j,jac_coefficient_bits(j-1,6)));
    my(classes=List());
    for(j=1,#parities,
        my(c=parities[j],D=jac_localize_divisor_3(jac_parity_sum(gK,base,gens,c),r));
        for(i=1,#points,
            my(P=jac_point_odd(points[i][1],points[i][2],r,l));
            my(Q=jac_subtract_point_3(D,P,g));
            require(poldegree(Q[1])==2,"unexpected Mumford degree in the 3-adic check");
            if(vecsum(lift(ratio_twelve_kummer_3(Q[1],factors))),next);
            my(H=half_polynomial_3(Q,g,factors,crt,factor_square_root_3));
            require(H!=0,"failed to certify a 3-adic half");
            my(target=proj*ratio_twelve_kummer_3(H,factors));
            for(k=1,#higher,if(image*higher[k]~==target,listput(classes,c+2*higher[k])));
        );
    );
    Set(Vec(classes));
};

{twelve_sextic=25*(x^3-12)^2-16*(x^5-12)*(x-12);
for(p=2,3,
    my(period=if(p==2,4,3));
    for(X=0,period-1,for(Y=0,period-1,
        if(!compatible_defects(1,12,p,X,Y),next);
        require(if(p==2,X%2 && Y==2,X==0 && Y),"wrong ratio-twelve defect residues");
    ));
);
twelve_classes_at_3=ratio_twelve_classes_3(twelve_sextic);
require(#twelve_classes_at_3==64,"unexpected 3-adic restriction");
print("Ratio twelve at 3: 64 modulo-four coefficient classes remain.");}
