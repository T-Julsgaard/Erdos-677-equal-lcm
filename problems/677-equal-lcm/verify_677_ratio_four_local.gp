\\ Load after verify_677_genus2_ranks.gp and verify_677_genus2_collision_classes.gp.

read("verify_677_genus2_arithmetic.gp");

ratio_four_basis(f) = {
    my(root=Mod(y,subst(f,x,y)/9),[g,l]=jac_monic_model(f,root));
    my(base=[x,3*l^2],negative=jac_neg(base));
    my(scale=genus2_model(1,4)[1], entry=certificates[3]);
    require(entry[1..2]==[1,4] && #entry[5]==4,"wrong ratio-four rank certificate");
    my(gens=vector(4,i,
        my(t=entry[5][i]/scale,z);
        require(issquare(subst(f,x,t),&z),"invalid ratio-four generator");
        jac_add(g,jac_point_odd(t,abs(z),root,l),negative);
    ));
    [g,base,concat(gens,[jac_add(g,negative,negative)])];
};

ratio_four_parities() = apply(mask->vector(5,i,bittest(mask,i-1)),[2,4,13,18,20,29]);

ratio_four_half_bits() = vector(32,j,vector(5,i,bittest(j-1,i-1)));

ratio_four_parity_sum(g,base,gens,bits) = {
    my(D=base);
    for(i=1,5,if(bits[i],D=jac_add(g,D,gens[i])));
    D;
};

ratio_four_disks_3(f) = {
    my(P=List(), prec=90);
    my(outer=subst(f,x,1+3*x)/9, inner=subst(f,x,1+9*x)/81);
    my(other=subst(f,x,-1+3*x)/9);
    require(denominator(Vec(outer))==1 && Mod(1,3)*outer==Mod(1,3)*x^2,"wrong outer chart");
    require(denominator(Vec(inner))==1 && Mod(1,3)*inner==Mod(1,3)*(1+x^2),"wrong inner chart");
    require(denominator(Vec(other))==1 && Mod(1,3)*other==Mod(1,3)*(1-x^2),"wrong negative chart");
    for(u=1,2,
        my(t=1+3*u,v=sqrt(subst(outer,x,u)+O(3^prec)));
        forstep(sign=-1,1,2,
            \\ At t=7 mod 9 the integral root requires z/3=2 mod 3.
            if(u==1 || lift(sign*v+O(3))==2,listput(P,[t,3*sign*v]));
        );
    );
    require(subst(f,x,1)==81 && subst(f,x,-1)==225,"wrong rational representative");
    forstep(sign=-1,1,2,listput(P,[1,9*sign]);listput(P,[-1,15*sign]));
    my(special=select(u->valuation(u,3)==0,polrootspadic(other-9,3,prec)));
    require(Set(apply(u->lift(u+O(3)),special))==[1,2],"wrong lifts of the negative chart");
    for(i=1,#special,
        my(u=special[i]);
        require(lower_valuation_3(subst(other-9,x,u))>=prec,"uncertified disk lift");
        listput(P,[-1+3*u,9]);
    );
    require(#P==9,"expected nine disks");
    Vec(P);
};

four_class_bits_3(value, factor) = {
    my(w=remainder_3(value,factor));
    if(poldegree(factor)==1,
        my(c=polcoef(w,0),v=valuation(c,3));
        require(nonzero_3(c),"unknown linear component");
        return([v%2, lift(c/3^v+O(3))==2]);
    );
    my([a,b,d]=four_quad_coordinates_3(w,factor));
    my(v=min(lower_valuation_3(a),lower_valuation_3(b)));
    require(v<oo && ((nonzero_3(a)&&valuation(a,3)==v)||(nonzero_3(b)&&valuation(b,3)==v)),"unknown quadratic component");
    my(n=(a/3^v)^2-d*(b/3^v)^2);
    require(lift(n+O(3))!=0,"quadratic unit lost precision");
    [v%2, lift(n+O(3))==2];
};
four_quad_coordinates_3(w,factor) = {
    my(D=poldisc(factor), v=valuation(D,3));
    require(nonzero_3(D) && v%2==0 && lift(D/3^v+O(3))==2,"expected an unramified quadratic");
    my(b=polcoef(w,1)/2);
    [polcoef(w,0)-polcoef(factor,1)*b,b*3^(v/2),D/3^v];
};
four_square_root_3(value,factor) = {
    if(vecsum(four_class_bits_3(value,factor)),return([0,0]));
    my(w=remainder_3(value,factor));
    if(poldegree(factor)==1,return([1,sqrt(polcoef(w,0))]));
    my([a,b,d]=four_quad_coordinates_3(w,factor));
    my(v=min(lower_valuation_3(a),lower_valuation_3(b)));
    a/=3^v; b/=3^v;
    my(c,e,found=0);
    for(i=0,2,for(j=0,2,
        if(lift(i^2+d*j^2-a+O(3))==0 && lift(2*i*j-b+O(3))==0,
           c=i; e=j; found=1; break(2);
        );
    ));
    require(found,"missing quadratic square-root seed");
    for(k=1,8,
       my(n=c^2-d*e^2);
       [c,e]=[(c+(a*c-d*b*e)/n)/2,(e+(b*c-a*e)/n)/2];
    );
    my(prec=min(lower_valuation_3(c^2+d*e^2-a),lower_valuation_3(2*c*e-b)));
    require(prec>12,"square-root lift lost precision");
    c+=O(3^prec); e+=O(3^prec);
    [1,3^(v/2)*(c+e*(2*x+polcoef(factor,1))/3^(valuation(poldisc(factor),3)/2))];
};
four_class_vector_3(z,factors) = Mod(concat(apply(q->four_class_bits_3(z,q),factors))~,2);
four_localize_polynomial_3(A,r) = Polrev(vector(if(A==0,1,poldegree(A)+1),i,subst(lift(polcoef(A,i-1)),y,r)),x);
four_localize_divisor_3(D,r) = apply(A->four_localize_polynomial_3(A,r),D);
four_subtract_point_3(D,P,g) = {
    my([U,V]=D,[S,T]=P);
    if(poldegree(U)==0,return(jac_neg(P)));
    if(poldegree(S)==0,return(D));
    my(t=-polcoef(S,0),val=subst(U,x,t));
    require(nonzero_3(val),"shared abscissa in point subtraction");
    my(W=V+U*(-T-subst(V,x,t))/val,U0=U*S);
    if(poldegree(U0)==2,return([U0,W]));
    my(A=divrem(g-W^2,U0)[1]);
    A/=pollead(A);
    [A,divrem(-W,A)[2]];
};

ratio_four_classes_3(f) = {
    my(P=ratio_four_disks_3(f),[gK,base,gens]=ratio_four_basis(f));
    my(prec=90, near_zero=select(r->valuation(r,3)>0,polrootspadic(f,3,90)));
    require(#near_zero==1,"wrong root in the zero disk");
    my(r=near_zero[1],[g,l]=jac_monic_model(f,r));
    require(valuation(l,3)==0 && lower_valuation_3(subst(f,x,r))>=prec,"uncertified branch root");
    my(factors=certified_factors_3(g,[1,1,1,2]));
    four_quad_coordinates_3(1,factors[4]);
    my(crt=Mat(vector(5,i,split_coordinates_3(x^(i-1),factors)))^-1);
    my(torsion=Mat(apply(q->four_class_vector_3((-1)^poldegree(q)*(q-divrem(g,q)[1]),factors),factors)));
    my(proj=matker(torsion~)~);
    my(G=apply(D->four_localize_divisor_3(D,r),gens));
    my(image=proj*Mat(apply(D->four_class_vector_3((-1)^poldegree(D[1])*D[1],factors),G)));
    my(parities=ratio_four_parities(), higher=ratio_four_half_bits());
    my(classes=List(), doubles=0);
    for(j=1,#parities,
        my(c=parities[j]);
        my(D=four_localize_divisor_3(ratio_four_parity_sum(gK,base,gens,c),r));
        for(i=1,#P,
            my(point=jac_point_odd(P[i][1],P[i][2],r,l));
            my(Q=four_subtract_point_3(D,point,g), U=Q[1]);
            require(poldegree(U)==2,"unexpected Mumford degree in the 3-adic check");
            if(vecsum(lift(four_class_vector_3(U,factors))),next);
            my(H=half_polynomial_3(Q,g,factors,crt,four_square_root_3));
            require(H!=0,"failed to certify a 3-adic half");
            doubles++;
            my(target=proj*four_class_vector_3(H,factors));
            for(k=1,#higher,if(image*higher[k]~==target,listput(classes,c+2*higher[k])));
        );
    );
    my(result=Set(Vec(classes)));
    require(doubles==14 && #result==112,"unexpected 3-adic restriction");
    result;
};

{four_sextic=25*(x^3-4)^2-16*(x^5-4)*(x-4);
for(p=2,3,
    my(period=if(p==2,4,3));
    for(X=0,period-1,for(Y=0,period-1,
        if(!compatible_defects(1,4,p,X,Y),next);
        require(if(p==2,X%2 && Y==2,(X%3==0)==(Y%3==0)),"wrong defect residues");
    ));
);
four_classes_at_3=ratio_four_classes_3(four_sextic);
print("Ratio four at 3: 112 modulo-four coefficient classes remain.");}
