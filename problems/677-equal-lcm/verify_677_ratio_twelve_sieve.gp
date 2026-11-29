\\ Load after verify_677_ratio_twelve_dyadic.gp.

ff_sieve_key(D,one,d) = { vector(5,i,
    my(c=one*if(i<=3,polcoef(D[1],i-1),polcoef(D[2],i-4)));
    vector(d,j,polcoef(c.pol,j-1));
); };
ff_sieve_group(g,gens,N,one,d) = {
    my(id=[1,0],members=[id], keys=[ff_sieve_key(id,one,d)]);
    for(i=1,#gens,
        my(P=gens[i]);
        if(setsearch(keys,ff_sieve_key(P,one,d)),next);
        require(jac_mul(g,P,N)==id,"projected generator order is incompatible with group order");
        my(H=List(members),Q=P);
        while(!setsearch(keys,ff_sieve_key(Q,one,d)),
            for(j=1,#members,listput(H,jac_add(g,Q,members[j])));
            Q=jac_add(g,Q,P);
            require(#H<=N,"subgroup order exceeded known order");
        );
        members=Vec(H);
        keys=Set(apply(D->ff_sieve_key(D,one,d),members));
        require(#keys==#members,"noncanonical group key");
        if(#members==N,break);
    );
    members;
};
ff_sieve_integral_images(f,g,p,r,l,one,b,odd) = {
    my(neg=[x,-3*l^2], L=List([[1,0],jac_mul(g,jac_add(g,neg,neg),odd)]));
    for(i=0,p-1,
        my(t=Mod(i,p),A=t^5-b,B=5*(t^3-b),C=4*(t-b),z);
        require(A||B,"exceptional good prime in the lifting equation");
        my(squares=if(A==0,[C/B],if(issquare(B^2-4*A*C,&z),[(B+z)/(2*A),(B-z)/(2*A)],[])));
        for(j=1,#squares,
            my(U=squares[j]);
            if(!issquare(U),next);
            my(D=jac_point_odd(one*i,one*lift(2*A*U-B),r,l));
            listput(L,jac_mul(g,jac_add(g,D,neg),odd));
        );
    );
    Vec(L);
};
ff_sieve_basis(f,g,p,r,l,one,ts,odd) = {
    my(neg=[x,-3*l^2]);
    my(G=apply(t->my(z,D);
        require(issquare(subst(f,x,t),&z),"basis point failed");
        z=abs(z);
        if(valuation(t,p)<0,
            D=[x,one*lift(Mod(z/t^3,p))*l^2],
            D=jac_point_odd(one*lift(Mod(t,p)),one*lift(Mod(z,p)),r,l)
        );
        jac_mul(g,jac_add(g,D,neg),odd),ts));
    concat(G,[jac_mul(g,jac_add(g,neg,neg),odd)]);
};
ff_sieve_sum(g,mults,C) = {
    my(D=[1,0]);
    for(i=1,#C,if(C[i],D=jac_add(g,D,mults[i][C[i]+1])));
    D;
};

ratio_twelve_count_points(f,p,d) = {
    my(field=ffgen(ffinit(p,d,'w)),count=2);
    \\ Every curve chart here has two rational points at infinity.
    for(i=0,p-1,for(j=0,if(d==1,0,p-1),
        my(value=subst(f,x,i+j*field));
        count+=if(value==0,1,2*issquare(value));
    ));
    count;
};

ratio_twelve_sieve_29(f,ts,classes,modulus) = {
    my(p=29,b=12);
    require(poldisc(f)%p && pollead(f)%p,"expected good reduction at 29");
    my(N=subst(hyperellcharpoly(Mod(1,p)*f),x,1));
    my(C1=ratio_twelve_count_points(f,p,1),C2=ratio_twelve_count_points(f,p,2));
    require(N==(C1^2+C2)/2-p,"inconsistent Jacobian order");
    my(S=2^valuation(N,2),odd=N/S);
    require(S==128,"unexpected 2-primary order at 29");
    my(d=vecmin(apply(poldegree,Vec(factormod(f,p)[,1]))));
    my(field=ffgen(ffinit(p,d,'w)),one=field^0,r=polrootsmod(f,field)[1]);
    my([g,l]=jac_monic_model(f,r));
    my(G=ff_sieve_basis(f,g,p,r,l,one,ts,odd));
    my(kernel=ff_sieve_group(g,apply(D->jac_mul(g,D,modulus),G),S,one,d));
    my(allow=ff_sieve_integral_images(f,g,p,r,l,one,b,odd));
    my(allowed=Set(concat(apply(D->apply(K->ff_sieve_key(jac_add(g,D,K),one,d),kernel),allow))));
    my(mults=apply(D->vector(modulus,j,jac_mul(g,D,j-1)),G));
    select(c->setsearch(allowed,ff_sieve_key(ff_sieve_sum(g,mults,c),one,d)),classes);
};

{twelve_slopes=certificates[5][5]/genus2_model(1,12)[1];
twelve_classes_4=ratio_twelve_sieve_29(twelve_sextic,twelve_slopes,twelve_classes,4);
require(#twelve_classes_4==24,"unexpected modulo-four count at 29");
twelve_binary_lifts=vector(64,j,jac_coefficient_bits(j-1,6));
twelve_lifts=concat(apply(c->apply(h->c+4*h,twelve_binary_lifts),twelve_classes_4));
twelve_classes_8=ratio_twelve_sieve_29(twelve_sextic,twelve_slopes,twelve_lifts,8);
require(#twelve_classes_8==1024 && #Set(apply(c->c%4,twelve_classes_8))==24,
    "unexpected modulo-eight count at 29");
print("Ratio twelve after reduction at 29: 24 classes modulo four and 1024 classes modulo eight.");}
